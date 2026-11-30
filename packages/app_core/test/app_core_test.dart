import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:storage/storage.dart';

class _FakeAuthApi implements OtpAuthApi {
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
  Future<AuthTokens> refresh(String refreshToken) async =>
      throw const UnauthorizedFailure();

  @override
  Future<void> logout({String? refreshToken}) async {}

  @override
  Future<OtpChallenge> requestOtp(String phone) async =>
      const OtpChallenge(requestId: 'req');
}

void main() {
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('LoginBloc', () {
    late AuthManager auth;
    late LoginBloc bloc;

    setUp(() async {
      auth = AuthManager(
        api: _FakeAuthApi(),
        storage: SecureTokenStorage(SecureStorageService()),
      );
      await auth.restoreSession();
      bloc = LoginBloc(auth);
    });

    tearDown(() async {
      await bloc.close();
      await auth.dispose();
    });

    test('success → signed in, no error', () async {
      bloc.add(
        const LoginEvent.submitted(
          PasswordCredentials(username: 'u', password: 'ok'),
        ),
      );
      await expectLater(
        bloc.stream,
        emitsInOrder([
          const LoginState(isSubmitting: true),
          const LoginState(),
        ]),
      );
      expect(auth.isAuthenticated, isTrue);
    });

    test('failure exposes the error and stays signed out', () async {
      bloc.add(
        const LoginEvent.submitted(
          PasswordCredentials(username: 'u', password: 'bad'),
        ),
      );
      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<LoginState>()
              .having((s) => s.isSubmitting, 'isSubmitting', isFalse)
              .having((s) => s.error, 'error', isA<UnauthorizedFailure>()),
        ),
      );
      expect(auth.isAuthenticated, isFalse);
    });
  });

  group('ThemeModeBloc', () {
    test('defaults to system, persists and restores the choice', () async {
      final prefs = SharedPreferencesStorageService(namespace: 't');
      final bloc = ThemeModeBloc(prefs);
      await pumpEventQueue();
      expect(bloc.state, ThemeMode.system);

      bloc.add(const ThemeModeEvent.changed(ThemeMode.dark));
      await pumpEventQueue();
      expect(bloc.state, ThemeMode.dark);
      await bloc.close();

      final restored = ThemeModeBloc(prefs);
      await pumpEventQueue();
      expect(restored.state, ThemeMode.dark);
      await restored.close();
    });

    test('unknown saved value falls back to system', () async {
      final prefs = SharedPreferencesStorageService();
      await prefs.set('app.theme_mode', 'neon');
      final bloc = ThemeModeBloc(prefs);
      await pumpEventQueue();
      expect(bloc.state, ThemeMode.system);
      await bloc.close();
    });
  });
}
