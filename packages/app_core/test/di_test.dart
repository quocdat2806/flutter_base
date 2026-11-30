import 'package:api_client/api_client.dart';
import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:storage/storage.dart';

class _Api implements OtpAuthApi {
  @override
  Future<AuthTokens> login(LoginCredentials c) async =>
      const AuthTokens(accessToken: 'custom');

  @override
  Future<AuthTokens> refresh(String refreshToken) async =>
      throw const UnauthorizedFailure();

  @override
  Future<void> logout({String? refreshToken}) async {}

  @override
  Future<OtpChallenge> requestOtp(String phone) async => const OtpChallenge();
}

ParsedErrorBody _parser(Object? body) => const ParsedErrorBody(code: 'X');

final class _Bootstrap extends AppBootstrap {
  @override
  String get namespace => 't';

  @override
  ErrorBodyParser get errorBodyParser => _parser;

  @override
  Widget get app => const SizedBox();
}

void main() {
  final config = AppConfig(flavor: Flavor.dev, apiBaseUrl: 'https://x/');

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });
  tearDown(Injection.reset);

  test('app picks the cache store and the auth backend', () async {
    final store = MemoryCacheStore();
    await Injection.init(config, [
      StorageModule('t', createCacheStore: () => store),
      const NetworkModule(),
      AuthModule(createApi: (_) => _Api()),
    ]);
    expect(getIt<CacheStore>(), same(store));

    final auth = getIt<AuthManager>();
    await auth.restoreSession();
    await auth.login(const PasswordCredentials(username: 'u', password: 'p'));
    expect(await auth.accessToken, 'custom');
    expect(getIt<ApiClient>(), isNotNull);
  });

  test('defaults: memory cache, REST auth', () async {
    await Injection.init(config, [
      const StorageModule('t'),
      const NetworkModule(),
      const AuthModule(),
    ]);
    expect(getIt<CacheStore>(), isA<MemoryCacheStore>());
    expect(getIt<AuthManager>(), isNotNull);
  });

  test('bootstrap core modules wire the hooks and the caches', () async {
    final bootstrap = _Bootstrap();
    await Injection.init(config, bootstrap.coreModules);
    expect(getIt<ApiClient>().errorMapper.parseBody, same(_parser));
    expect(getIt.isRegistered<FileCacheService>(), isTrue);
    expect(getIt.isRegistered<SessionCacheGuard>(), isTrue);
    expect(getIt.isRegistered<NetworkInfo>(), isTrue);
    expect(bootstrap.cacheOwnerId({'id': 7}), '7');
    expect(bootstrap.cacheOwnerId({}), isNull);
  });
}
