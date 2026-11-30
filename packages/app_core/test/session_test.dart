import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storage/storage.dart';

class _Api implements OtpAuthApi {
  _Api(this.user);
  JsonMap? user;

  @override
  Future<AuthTokens> login(LoginCredentials c) async =>
      AuthTokens(accessToken: 'a', refreshToken: 'r', user: user);

  @override
  Future<AuthTokens> refresh(String refreshToken) async =>
      throw const UnauthorizedFailure();

  @override
  Future<void> logout({String? refreshToken}) async {}

  @override
  Future<OtpChallenge> requestOtp(String phone) async => const OtpChallenge();
}

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  Future<(AuthManager, SessionBloc<String>)> setUpSession(
    JsonMap? user, {
    bool Function(String role)? accepts,
  }) async {
    final auth = AuthManager(
      api: _Api(user),
      storage: SecureTokenStorage(SecureStorageService()),
    );
    // Same order as AppBootstrap: session restored before the bloc exists.
    await auth.restoreSession();
    // The user type here is just the role; apps use their own model.
    final bloc = SessionBloc<String>(
      auth,
      parseUser: (json) => json['role'] as String? ?? 'NONE',
      accepts: accepts,
    );
    await pumpEventQueue();
    addTearDown(() async {
      await bloc.close();
      await auth.dispose();
    });
    return (auth, bloc);
  }

  const creds = PasswordCredentials(username: 'u', password: 'p');

  test('login exposes the user with its role', () async {
    final (auth, bloc) = await setUpSession({'id': 1, 'role': 'CSKH'});
    expect(bloc.state, isA<SessionUnauthenticated<String>>());
    await auth.login(creds);
    await pumpEventQueue();
    expect(bloc.user, 'CSKH');
  });

  test('account of the wrong role is refused and signed out', () async {
    final (auth, bloc) = await setUpSession({
      'id': 1,
      'role': 'PATIENT',
    }, accepts: (role) => role == 'CSKH');
    await auth.login(creds);
    await pumpEventQueue();
    expect(
      bloc.state,
      const SessionState<String>.unauthenticated(rejected: true),
    );
    expect(auth.isAuthenticated, isFalse);
  });

  test('session expiry is reported as SessionExpired', () async {
    final (auth, bloc) = await setUpSession({'id': 1});
    await auth.login(creds);
    await pumpEventQueue();
    await auth.onSessionExpired();
    await pumpEventQueue();
    expect(bloc.state, isA<SessionExpired<String>>());
  });
}
