/// Local persistence, one library per purpose:
///
/// | Purpose               | Interface         | Implementation                     |
/// |-----------------------|-------------------|------------------------------------|
/// | Key-value settings    | [StorageService]  | [SharedPreferencesStorageService]  |
/// | Secrets (tokens, PII) | [SecureStorage]   | [SecureStorageService]             |
/// | Relational local DB   | [DatabaseService] | [SqfliteDatabaseService]           |
/// | JSON cache            | [CacheStore]      | [MemoryCacheStore] + [JsonCache]   |
///
/// Depend on the interfaces; pick implementations at the composition root.
/// In tests, use the real implementations with the plugins' mocks
/// (`InMemorySharedPreferencesAsync`, `FlutterSecureStorage.setMockInitialValues`).
library;

// The key-value contract lives in core so pure-Dart code can depend on it.
export 'package:core/core.dart'
    show
        StorageService,
        SecureStorage,
        StorageServiceJson,
        CacheFailure,
        UniqueConstraintFailure,
        CacheStore,
        CacheRecord;

export 'src/cache/cache_policy.dart';
export 'src/cache/json_cache.dart';
export 'src/database_service.dart';
export 'src/memory_cache_store.dart';
export 'src/secure_storage_service.dart';
export 'src/shared_preferences_storage_service.dart';
export 'src/sqflite_database_service.dart';
