import 'package:core/core.dart';
import 'package:storage/storage.dart';

import '../di.dart';
import 'di_module.dart';

/// Prefs, secure storage and the JSON cache.
///
/// The cache backend is chosen by the app ([createCacheStore]). Default is
/// [MemoryCacheStore]: sensitive data never hits the disk and is lost when
/// the app is killed. An app that must work offline passes its own
/// (encrypted) store.
final class StorageModule implements DIModule {
  const StorageModule(this.namespace, {this.createCacheStore});

  /// Prefix for every storage key of this app, e.g. `'patient'`.
  final String namespace;

  /// Builds the cache backend; `null` ⇒ [MemoryCacheStore].
  final CacheStore Function()? createCacheStore;

  @override
  Future<void> register(AppConfig config) async {
    final prefs = SharedPreferencesStorageService(namespace: namespace);
    final secure = SecureStorageService(namespace: namespace);
    // iOS keeps Keychain items after uninstall: wipe them on a fresh install.
    await secure.clearIfFreshInstall(prefs);

    getIt
      ..registerSingleton<StorageService>(prefs)
      ..registerSingleton<SecureStorage>(secure)
      ..registerSingleton<CacheStore>(
        createCacheStore?.call() ?? MemoryCacheStore(),
      )
      ..registerLazySingleton<JsonCache>(() => JsonCache(getIt<CacheStore>()));
  }
}
