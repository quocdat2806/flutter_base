import 'dart:async';

import 'package:api_client/api_client.dart';
import 'package:core/core.dart';
import 'package:fpdart/fpdart.dart';

import 'data/auth_api.dart';
import 'data/token_storage.dart';
import 'models/auth_status.dart';
import 'models/auth_tokens.dart';
import 'models/credentials.dart';

/// Owns the user session: restores it at startup, signs in/out, keeps the
/// access token fresh and broadcasts [AuthStatus] changes.
///
/// Implements [AuthTokenProvider] so it plugs straight into [ApiClient]:
///
/// ```dart
/// final api = ApiClient(config: ...);
/// final auth = AuthManager(
///   api: RestAuthApi(api),
///   storage: SecureTokenStorage(SecureStorageService()),
/// );
/// api.setTokenProvider(auth);
/// await auth.restoreSession();
/// ```
///
/// Use [status] to drive `go_router`'s `refreshListenable` / redirect or an
/// `SessionBloc`.
final class AuthManager implements AuthTokenProvider {
  AuthManager({
    required AuthApi api,
    required TokenStorage storage,
    AppLogger? logger,
    this.refreshLeeway = const Duration(seconds: 30),
    this.logoutTimeout = const Duration(seconds: 5),
  }) : _api = api,
       _storage = storage,
       _logger = logger ?? log;

  final AuthApi _api;
  final TokenStorage _storage;
  final AppLogger _logger;

  /// Refresh proactively when the access token expires within this window.
  final Duration refreshLeeway;

  /// Upper bound for the best-effort server-side logout.
  final Duration logoutTimeout;

  final _controller = StreamController<AuthStatus>.broadcast();
  AuthStatus _status = const AuthUnknown();
  AuthTokens? _tokens;
  Completer<bool>? _refreshing;
  bool _loggingOut = false;

  // ----------------------------------------------------------------- state --

  AuthStatus get currentStatus => _status;

  /// Profile JSON returned with the last login / refresh (see
  /// [AuthTokens.user]); `null` when signed out or not provided.
  JsonMap? get user => _tokens?.user;
  bool get isAuthenticated => _status is Authenticated;

  /// Emits the current status immediately, then every change. Subscribes
  /// synchronously, so no change between `listen` and the first event is
  /// lost.
  Stream<AuthStatus> get status => Stream.multi((out) {
    out.add(_status);
    final sub = _controller.stream.listen(
      out.add,
      onError: out.addError,
      onDone: out.close,
    );
    out.onCancel = sub.cancel;
  });

  void _emit(AuthStatus next) {
    if (next == _status) return;
    _status = next;
    _logger.i('[auth] status → $next');
    if (!_controller.isClosed) _controller.add(next);
  }

  // ------------------------------------------------------------- lifecycle --

  /// Loads persisted tokens. Call once during app startup (splash).
  Future<AuthStatus> restoreSession() async {
    try {
      _tokens = await _storage.read();
    } on Failure catch (e) {
      _logger.w('[auth] restore failed: $e');
      _tokens = null;
    }
    final tokens = _tokens;
    if (tokens == null) {
      _emit(const Unauthenticated());
    } else if (tokens.isExpired(leeway: Duration.zero) && !tokens.canRefresh) {
      // Access token dead and refresh token missing or past its expiry:
      // sign out now instead of opening the app and failing on first call.
      await _clear(SignedOutReason.sessionExpired);
    } else {
      // Expired-but-refreshable tokens are refreshed lazily on first request
      // so startup never blocks on the network.
      _emit(const Authenticated());
    }
    return _status;
  }

  /// Sends a one-time password. `Left(BusinessFailure)` when the [AuthApi]
  /// has no OTP support (not an [OtpAuthApi]).
  AsyncResult<OtpChallenge> requestOtp(String phone) => switch (_api) {
    final OtpAuthApi api => _guard(() => api.requestOtp(phone)),
    _ => Future.value(
      const Left(BusinessFailure('OTP sign-in is not supported')),
    ),
  };

  /// Signs in. The tokens are persisted **before** the session starts: if
  /// secure storage fails, this returns `Left` and nothing changes.
  AsyncResult<void> login(LoginCredentials credentials) => _guard(() async {
    await _startSession(await _api.login(credentials));
  });

  /// For flows that obtain tokens elsewhere (social login, sign-up, deep
  /// link magic link…).
  AsyncResult<void> signInWithTokens(AuthTokens tokens) =>
      _guard(() => _startSession(tokens));

  /// Revokes server-side (best effort, bounded by [logoutTimeout]) and
  /// always clears the local session.
  ///
  /// The server call carries the access token, so an almost-expired token
  /// is refreshed first; acceptable for a rare action.
  Future<void> logout() async {
    if (_loggingOut) return;
    _loggingOut = true;
    try {
      final refresh = _tokens?.refreshToken;
      if (_tokens != null) {
        await _api.logout(refreshToken: refresh).timeout(logoutTimeout);
      }
    } catch (e) {
      _logger.w('[auth] server logout failed (ignored): $e');
    } finally {
      await _clear(SignedOutReason.userInitiated);
      _loggingOut = false;
    }
  }

  Future<void> dispose() => _controller.close();

  // --------------------------------------------------- AuthTokenProvider --

  @override
  Future<String?> get accessToken async {
    if (_refreshing case final inFlight?) await inFlight.future;
    final tokens = _tokens;
    if (tokens == null) return null;

    if (tokens.isExpired(leeway: refreshLeeway) && tokens.canRefresh) {
      try {
        await refreshToken();
      } on Failure catch (e) {
        // Transient failure: send the old token; the 401 path will retry.
        _logger.w('[auth] proactive refresh failed: $e');
      }
    }
    return _tokens?.accessToken;
  }

  /// Single-flight refresh.
  ///
  /// Returns `false` when the server rejected the refresh token (session is
  /// dead). Throws the [Failure] on transient errors (offline,
  /// timeout, 5xx) so the user is **not** logged out by a flaky network.
  @override
  Future<bool> refreshToken() {
    if (_refreshing case final inFlight?) return inFlight.future;

    final completer = _refreshing = Completer<bool>();
    // Avoid "unhandled error" when nobody awaits a failed refresh.
    completer.future.ignore();
    _doRefresh()
        .then(completer.complete, onError: completer.completeError)
        .whenComplete(() => _refreshing = null);
    return completer.future;
  }

  Future<bool> _doRefresh() async {
    final refresh = _tokens?.refreshToken;
    if (refresh == null || refresh.isEmpty) return false;
    try {
      final fresh = await _api.refresh(refresh);
      final current = _tokens;
      // User logged out (or is logging out) while the refresh was in flight.
      if (current == null || _loggingOut) return false;
      _tokens = current.mergeWith(fresh);
      // The server already rotated the tokens: keep them in memory even if
      // saving fails (the next launch then asks to sign in again).
      try {
        await _storage.save(_tokens!);
      } catch (e, st) {
        _logger.e(
          '[auth] cannot persist refreshed tokens',
          error: e,
          stackTrace: st,
        );
      }
      _logger.d('[auth] token refreshed');
      return true;
    } on UnauthorizedFailure {
      return false;
    } on ValidationFailure {
      return false;
    } on ServerFailure catch (e) {
      if (e.statusCode == 400 || e.statusCode == 403) return false;
      rethrow;
    }
  }

  @override
  Future<void> onSessionExpired() async {
    if (_loggingOut || _status is Unauthenticated) return;
    await _clear(SignedOutReason.sessionExpired);
  }

  // --------------------------------------------------------------- private --

  Future<void> _startSession(AuthTokens tokens) async {
    await _storage.save(tokens);
    _tokens = tokens;
    _emit(const Authenticated());
  }

  Future<void> _clear(SignedOutReason reason) async {
    _tokens = null;
    try {
      await _storage.clear();
    } on Failure catch (e) {
      _logger.e('[auth] failed to clear tokens', error: e);
    }
    _emit(Unauthenticated(reason));
  }

  /// Runs [body], returning thrown errors as `Left` instead of throwing.
  /// A non-[Failure] error is a bug: it is reported to [UnexpectedErrors]
  /// with its stack trace (failures created elsewhere, e.g. a
  /// `ParseFailure` from `ApiClient`, were reported where they were made).
  AsyncResult<T> _guard<T>(Future<T> Function() body) =>
      TaskEither<Failure, T>.tryCatch(body, (e, st) {
        if (e is Failure) return e;
        UnexpectedErrors.report(e, st);
        return UnknownFailure('$e');
      }).run();
}
