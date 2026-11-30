import 'dart:convert';
import 'dart:typed_data';

import 'package:api_client/api_client.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storage/storage.dart';

class _FakeApi implements OtpAuthApi {
  int refreshCalls = 0;
  Failure? refreshError;
  int logoutCalls = 0;

  @override
  Future<AuthTokens> login(LoginCredentials c) async => switch (c) {
    PasswordCredentials(password: 'ok') => AuthTokens(
      accessToken: 'a1',
      refreshToken: 'r1',
      expiresAt: DateTime.now().toUtc().add(const Duration(hours: 1)),
    ),
    _ => throw const UnauthorizedFailure(),
  };

  @override
  Future<AuthTokens> refresh(String refreshToken) async {
    refreshCalls++;
    await Future<void>.delayed(const Duration(milliseconds: 10));
    if (refreshError case final e?) throw e;
    return AuthTokens(
      accessToken: 'a${refreshCalls + 1}',
      expiresAt: DateTime.now().toUtc().add(const Duration(hours: 1)),
    );
  }

  @override
  Future<void> logout({String? refreshToken}) async => logoutCalls++;

  @override
  Future<OtpChallenge> requestOtp(String phone) async =>
      const OtpChallenge(requestId: 'req');
}

void main() {
  nestedEnvelopeTests();

  late _FakeApi api;
  late SecureTokenStorage storage;
  late AuthManager auth;

  setUp(() {
    api = _FakeApi();
    FlutterSecureStorage.setMockInitialValues({});
    storage = SecureTokenStorage(SecureStorageService());
    auth = AuthManager(api: api, storage: storage);
  });

  tearDown(() => auth.dispose());

  test('restore without tokens → Unauthenticated(initial)', () async {
    expect(await auth.restoreSession(), const Unauthenticated());
    expect(await auth.accessToken, isNull);
  });

  test('login persists tokens and emits Authenticated', () async {
    await auth.restoreSession();
    final emitted = <AuthStatus>[];
    final sub = auth.status.listen(emitted.add);
    final result = await auth.login(
      const PasswordCredentials(username: 'u', password: 'ok'),
    );
    expect(result.isRight(), isTrue);
    expect(await auth.accessToken, 'a1');
    expect((await storage.read())!.refreshToken, 'r1');
    await Future<void>.delayed(Duration.zero);
    expect(emitted, [const Unauthenticated(), const Authenticated()]);
    await sub.cancel();
  });

  test('wrong credentials → Failure, still signed out', () async {
    await auth.restoreSession();
    final r = await auth.login(
      const PasswordCredentials(username: 'u', password: 'no'),
    );
    expect(r.getLeft().toNullable(), isA<UnauthorizedFailure>());
    expect(auth.isAuthenticated, isFalse);
  });

  test('refresh is single-flight and keeps refresh token', () async {
    await auth.login(const PasswordCredentials(username: 'u', password: 'ok'));
    final results = await Future.wait([
      auth.refreshToken(),
      auth.refreshToken(),
      auth.refreshToken(),
    ]);
    expect(results, [true, true, true]);
    expect(api.refreshCalls, 1);
    expect((await storage.read())!.refreshToken, 'r1');
    expect(await auth.accessToken, 'a2');
  });

  test('expired token is refreshed proactively on read', () async {
    await storage.save(
      AuthTokens(
        accessToken: 'stale',
        refreshToken: 'r',
        expiresAt: DateTime.now().toUtc().subtract(const Duration(minutes: 1)),
      ),
    );
    expect(await auth.restoreSession(), const Authenticated());
    expect(await auth.accessToken, 'a2');
  });

  test('rejected refresh returns false; network error rethrows', () async {
    await auth.login(const PasswordCredentials(username: 'u', password: 'ok'));
    api.refreshError = const UnauthorizedFailure();
    expect(await auth.refreshToken(), isFalse);

    api.refreshError = const NetworkFailure();
    await expectLater(auth.refreshToken(), throwsA(isA<NetworkFailure>()));
    expect(auth.isAuthenticated, isTrue); // not logged out by flaky network
  });

  test('onSessionExpired clears session', () async {
    await auth.login(const PasswordCredentials(username: 'u', password: 'ok'));
    await auth.onSessionExpired();
    expect(
      auth.currentStatus,
      const Unauthenticated(SignedOutReason.sessionExpired),
    );
    expect(await storage.read(), isNull);
  });

  test('logout calls server and clears', () async {
    await auth.login(const PasswordCredentials(username: 'u', password: 'ok'));
    await auth.logout();
    expect(api.logoutCalls, 1);
    expect(
      auth.currentStatus,
      const Unauthenticated(SignedOutReason.userInitiated),
    );
    expect(await auth.accessToken, isNull);
  });

  test('a bug during login is reported, a Failure is not', () async {
    final reported = <Object>[];
    UnexpectedErrors.handler = (e, _) => reported.add(e);
    addTearDown(() => UnexpectedErrors.handler = null);

    final buggy = AuthManager(api: _BuggyApi(), storage: storage);
    final r = await buggy.login(
      const PasswordCredentials(username: 'u', password: 'p'),
    );
    expect(r.getLeft().toNullable(), isA<UnknownFailure>());
    expect(reported, [isA<TypeError>()]);
    await buggy.dispose();

    await auth.login(const PasswordCredentials(username: 'u', password: 'no'));
    expect(reported, hasLength(1)); // UnauthorizedFailure: expected, silent
  });

  test('storage failure on login: Left and nothing changes', () async {
    final broken = AuthManager(api: api, storage: _BrokenStorage());
    await broken.restoreSession();
    final r = await broken.login(
      const PasswordCredentials(username: 'u', password: 'ok'),
    );
    expect(r.isLeft(), isTrue);
    expect(broken.isAuthenticated, isFalse);
    expect(await broken.accessToken, isNull);
    await broken.dispose();
  });

  test('refresh finishing during logout does not revive the session', () async {
    await auth.login(const PasswordCredentials(username: 'u', password: 'ok'));
    final emitted = <AuthStatus>[];
    final sub = auth.status.skip(1).listen(emitted.add);
    final refresh = auth.refreshToken();
    await auth.logout();
    expect(await refresh, isFalse);
    expect(await auth.accessToken, isNull);
    expect(emitted, [const Unauthenticated(SignedOutReason.userInitiated)]);
    await sub.cancel();
  });

  test('expired refresh token at restore → session expired at once', () async {
    final past = DateTime.now().toUtc().subtract(const Duration(minutes: 1));
    await storage.save(
      AuthTokens(
        accessToken: 'stale',
        refreshToken: 'r',
        expiresAt: past,
        refreshExpiresAt: past,
      ),
    );
    expect(
      await auth.restoreSession(),
      const Unauthenticated(SignedOutReason.sessionExpired),
    );
    expect(api.refreshCalls, 0);
  });

  test('onSessionExpired twice signs out once', () async {
    await auth.login(const PasswordCredentials(username: 'u', password: 'ok'));
    final emitted = <AuthStatus>[];
    final sub = auth.status.skip(1).listen(emitted.add);
    await Future.wait([auth.onSessionExpired(), auth.onSessionExpired()]);
    await Future<void>.delayed(Duration.zero);
    expect(emitted, [const Unauthenticated(SignedOutReason.sessionExpired)]);
    await sub.cancel();
  });

  test('requestOtp without OTP support → BusinessFailure', () async {
    final noOtp = AuthManager(api: _PasswordOnlyApi(), storage: storage);
    final r = await noOtp.requestOtp('0912345678');
    expect(r.getLeft().toNullable(), isA<BusinessFailure>());
    await noOtp.dispose();
  });

  test('AuthTokens: refresh expiry, expiresIn wins, Keycloak offline 0', () {
    final now = DateTime.utc(2026);
    final t = AuthTokens.fromJson({
      'access_token': 'a',
      'refresh_token': 'r',
      'expires_in': 60,
      'expires_at': '2000-01-01T00:00:00Z', // wrong server clock: ignored
      'refresh_expires_in': 1800,
    }, now: now);
    expect(t.expiresAt, now.add(const Duration(seconds: 60)));
    expect(t.refreshExpiresAt, now.add(const Duration(minutes: 30)));
    expect(t.canRefreshAt(now), isTrue);
    expect(t.canRefreshAt(now.add(const Duration(hours: 1))), isFalse);
    expect(
      AuthTokens.fromJson(t.toJson()).refreshExpiresAt,
      t.refreshExpiresAt,
    );

    final offline = AuthTokens.fromJson({
      'access_token': 'a',
      'refresh_token': 'r',
      'refresh_expires_in': 0,
    }, now: now);
    expect(offline.refreshExpiresAt, isNull);
    expect(offline.canRefreshAt(now.add(const Duration(days: 365))), isTrue);

    // Access-only rotation keeps the old refresh expiry.
    final merged = t.mergeWith(const AuthTokens(accessToken: 'b'));
    expect(merged.refreshExpiresAt, t.refreshExpiresAt);
  });

  test('AuthTokens.fromJson supports snake_case + expires_in', () {
    final now = DateTime.utc(2026);
    final t = AuthTokens.fromJson({
      'access_token': 'a',
      'refresh_token': 'r',
      'expires_in': 60,
    }, now: now);
    expect(t.expiresAt, now.add(const Duration(seconds: 60)));
    expect(t.isExpired(now: now), isFalse);
    expect(t.isExpired(now: now.add(const Duration(seconds: 45))), isTrue);
    expect(t.toString(), isNot(contains('accessToken')));
  });
}

class _JsonAdapter implements HttpClientAdapter {
  _JsonAdapter(this.body);
  final Object body;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _BuggyApi implements AuthApi {
  @override
  Future<AuthTokens> login(LoginCredentials c) async {
    final Object notAString = 1;
    return AuthTokens(accessToken: notAString as String);
  }

  @override
  Future<AuthTokens> refresh(String refreshToken) async =>
      throw const UnauthorizedFailure();
  @override
  Future<void> logout({String? refreshToken}) async {}
}

class _BrokenStorage implements TokenStorage {
  @override
  Future<AuthTokens?> read() async => null;
  @override
  Future<void> save(AuthTokens tokens) async =>
      throw const CacheFailure('keychain unavailable');
  @override
  Future<void> clear() async {}
}

class _PasswordOnlyApi implements AuthApi {
  @override
  Future<AuthTokens> login(LoginCredentials c) async =>
      const AuthTokens(accessToken: 'a');
  @override
  Future<AuthTokens> refresh(String refreshToken) async =>
      throw const UnauthorizedFailure();
  @override
  Future<void> logout({String? refreshToken}) async {}
}

void nestedEnvelopeTests() {
  group('real backend payload (data.auth)', () {
    Future<AuthTokens> loginWith(JsonMap auth) => RestAuthApi(
      ApiClient(
        config: const ApiClientConfig(baseUrl: 'https://x/v1/'),
        httpClientAdapter: _JsonAdapter({
          'data': {
            'auth': auth,
            'user': {'id': 1},
          },
        }),
      ),
      endpoints: const AuthEndpoints(
        envelopeKey: 'data',
        tokensKey: 'auth',
        userKey: 'user',
      ),
    ).login(const PasswordCredentials(username: 'u', password: 'p'));

    test('today: expiresIn only → refresh token never expires', () async {
      final before = DateTime.now().toUtc();
      final t = await loginWith({
        'accessToken': 'zzz',
        'refreshToken': 'xxx',
        'tokenType': 'Bearer',
        'expiresIn': 300,
      });
      expect(t.accessToken, 'zzz');
      expect(t.tokenType, 'Bearer');
      expect(
        t.expiresAt!.difference(before).inSeconds,
        inInclusiveRange(299, 301),
      );
      expect(t.refreshExpiresAt, isNull);
      expect(t.canRefresh, isTrue);
    });

    test(
      'later: refresh_expires_in / refreshExpiresIn are picked up',
      () async {
        for (final key in ['refresh_expires_in', 'refreshExpiresIn']) {
          final before = DateTime.now().toUtc();
          final t = await loginWith({
            'accessToken': 'zzz',
            'refreshToken': 'xxx',
            'expiresIn': 300,
            key: 1800,
          });
          expect(
            t.refreshExpiresAt!.difference(before).inSeconds,
            inInclusiveRange(1799, 1801),
            reason: key,
          );
        }
      },
    );
  });

  test('RestAuthApi builds the OTP body from configured keys', () async {
    final adapter = _JsonAdapter({'accessToken': 'a'});
    final api = RestAuthApi(
      ApiClient(
        config: const ApiClientConfig(baseUrl: 'https://x/v1/'),
        httpClientAdapter: adapter,
      ),
      endpoints: const AuthEndpoints().copyWith(
        loginOtp: 'auth/otp/verify',
        otpKey: 'code',
        requestIdKey: 'challengeId',
      ),
    );
    await api.login(
      const OtpCredentials(phone: '0912', otp: '123456', requestId: 'c1'),
    );
    expect(adapter.requests.single.path, 'auth/otp/verify');
    expect(adapter.requests.single.data, {
      'phone': '0912',
      'code': '123456',
      'challengeId': 'c1',
    });
  });

  test('RestAuthApi reads nested tokens + user, custom username key', () async {
    final adapter = _JsonAdapter({
      'success': true,
      'data': {
        'auth': {'accessToken': 'a', 'refreshToken': 'r', 'expiresIn': 300},
        'user': {'id': 1, 'role': 'CSKH'},
      },
    });
    final api = RestAuthApi(
      ApiClient(
        config: const ApiClientConfig(baseUrl: 'https://x/v1/'),
        httpClientAdapter: adapter,
      ),
      endpoints: const AuthEndpoints(
        envelopeKey: 'data',
        tokensKey: 'auth',
        userKey: 'user',
        usernameKey: 'phone',
        loginExtras: {'type': 'STAFF'},
      ),
    );
    final tokens = await api.login(
      const PasswordCredentials(username: '0912345678', password: 'p'),
    );
    expect(tokens.accessToken, 'a');
    expect(tokens.user, {'id': 1, 'role': 'CSKH'});
    expect(adapter.requests.single.data, {
      'type': 'STAFF',
      'phone': '0912345678',
      'password': 'p',
    });
    // user survives persistence and a refresh that omits it.
    final restored = AuthTokens.fromJson(tokens.toJson());
    expect(restored.user, tokens.user);
    expect(
      restored.mergeWith(const AuthTokens(accessToken: 'b')).user,
      tokens.user,
    );
  });
}
