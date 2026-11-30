import 'dart:async';

import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_bloc.freezed.dart';
part 'session_event.dart';
part 'session_state.dart';

/// Signed-in user as the UI and router see it: [AuthManager] status plus the
/// profile returned with the tokens, parsed into the app's user type [U].
///
/// [accepts] (optional) lets an app refuse accounts it does not serve when
/// the backend cannot do it. A refused account is signed out and the state
/// becomes `SessionState.unauthenticated(rejected: true)`. Prefer letting the
/// backend reject sign-in per app.
///
/// Create it after `AuthManager.restoreSession()` (as `AppBootstrap` does),
/// so the first status it sees is already resolved.
final class SessionBloc<U> extends Bloc<SessionEvent, SessionState<U>> {
  SessionBloc(
    this._auth, {
    required U Function(JsonMap json) parseUser,
    bool Function(U user)? accepts,
  }) : _parseUser = parseUser,
       _accepts = accepts,
       super(SessionState<U>.unknown()) {
    on<SessionStarted>(_onStarted);
    on<SessionLogoutRequested>((_, _) => _auth.logout());
    add(const SessionEvent.started());
  }

  final AuthManager _auth;
  final U Function(JsonMap json) _parseUser;
  final bool Function(U user)? _accepts;

  /// Set while signing out an account refused by [_accepts].
  bool _rejecting = false;

  U? get user => switch (state) {
    SessionAuthenticated<U>(:final user) => user,
    _ => null,
  };

  Future<void> _onStarted(
    SessionStarted event,
    Emitter<SessionState<U>> emit,
  ) => emit.onEach(_auth.status, onData: (status) => _onStatus(status, emit));

  Future<void> _onStatus(
    AuthStatus status,
    Emitter<SessionState<U>> emit,
  ) async {
    switch (status) {
      case AuthUnknown():
        emit(SessionState<U>.unknown());
      case Authenticated():
        final user = _parse(_auth.user);
        if (user == null || !(_accepts?.call(user) ?? true)) {
          // No usable profile or an account this app does not serve.
          _rejecting = true;
          await _auth.logout();
          return;
        }
        emit(SessionState<U>.authenticated(user));
      case Unauthenticated(:final reason):
        final rejected = _rejecting;
        _rejecting = false;
        emit(
          reason == SignedOutReason.sessionExpired && !rejected
              ? SessionState<U>.expired()
              : SessionState<U>.unauthenticated(rejected: rejected),
        );
    }
  }

  U? _parse(JsonMap? json) {
    if (json == null) return null;
    try {
      return _parseUser(json);
    } catch (e, st) {
      log.e('[session] cannot parse user', error: e, stackTrace: st);
      return null;
    }
  }
}
