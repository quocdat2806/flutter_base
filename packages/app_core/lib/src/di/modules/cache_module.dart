import 'package:api_client/api_client.dart';
import 'package:core/core.dart';
import 'package:storage/storage.dart';

import '../../cache/file_cache_service.dart';
import '../../cache/session_cache_guard.dart';
import '../di.dart';
import 'di_module.dart';

/// [FileCacheService] (images, PDF) and [SessionCacheGuard] (wipes user
/// data on sign-out). Needs [StorageModule] and [NetworkModule] first.
/// Both are lazy: nothing touches the disk until first use / bootstrap start.
final class CacheModule implements DIModule {
  const CacheModule();

  @override
  Future<void> register(AppConfig config) async {
    getIt
      ..registerLazySingleton<FileCacheService>(
        () => FileCacheService(
          dio: getIt<ApiClient>().dio,
          apiBaseUri: Uri.parse(config.apiBaseUrl),
        ),
      )
      ..registerLazySingleton<SessionCacheGuard>(
        () => SessionCacheGuard(
          jsonCache: getIt<JsonCache>(),
          store: getIt<CacheStore>(),
          clearPrivateFiles: () => getIt<FileCacheService>().clearPrivate(),
          prefs: getIt<StorageService>(),
        ),
        dispose: (g) => g.dispose(),
      );
  }
}
