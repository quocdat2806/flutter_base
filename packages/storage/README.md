# storage

Local persistence for every app: settings, secrets, a relational database
and the JSON cache. The contracts (`StorageService`, `SecureStorage`,
`CacheStore`) live in `core`; this package implements them on the platform
plugins. Code depends on the interfaces and gets the implementation from DI.

| Purpose | Interface | Implementation | Backend |
|---|---|---|---|
| Settings, flags | `StorageService` | `SharedPreferencesStorageService` | shared_preferences |
| Tokens, PINs, PII | `SecureStorage` | `SecureStorageService` | flutter_secure_storage (Keychain / Keystore) |
| Relational data | `DatabaseService` | `SqfliteDatabaseService` | sqflite |
| JSON cache backend | `CacheStore` | `MemoryCacheStore` | RAM only |
| JSON cache logic | — | `JsonCache` + `CachePolicy` | any `CacheStore` |

Every backend error becomes a `CacheFailure` (or `UniqueConstraintFailure`)
with the original stack trace; `Failure`s and `ArgumentError`s pass through.

## Layout

```
lib/src/
  shared_preferences_storage_service.dart
  secure_storage_service.dart
  database_service.dart            DatabaseService, DatabaseBatch, ConflictStrategy
  sqflite_database_service.dart
  memory_cache_store.dart
  cache/json_cache.dart            JsonCache, CacheEntry
  cache/cache_policy.dart
  storage_helpers.dart             internal (not exported)
```

## With AppBootstrap (normal case)

`app_core`'s `StorageModule` registers, per app `namespace`:

- `StorageService` → `SharedPreferencesStorageService(namespace:)`
- `SecureStorage` → `SecureStorageService(namespace:)`, after
  `clearIfFreshInstall` (iOS keeps Keychain items after uninstall)
- `CacheStore` → `AppBootstrap.createCacheStore()` (default `MemoryCacheStore`)
- `JsonCache` on top of it

```dart
final prefs = getIt<StorageService>();
await prefs.set('last_tab', 2);
final tab = await prefs.get<int>('last_tab');
```

## Key-value

```dart
await store.set('flag', true);            // String, bool, int, double, List<String>
final v = await store.get<bool>('flag');  // null if missing or another type
await store.setJson('draft', {'a': 1});   // objects as JSON
final draft = await store.getJson('draft');
await store.remove('flag');
await store.clear();                      // only this namespace's keys
```

- `get<T>` widens `int` to `double` and reads `List<String>` back correctly.
- An unsupported type in `set` throws `ArgumentError`.
- Corrupted JSON in `getJson` is removed and reported as `CacheFailure`.
- A `namespace` prefixes every key (`patient.flag`) and limits `clear()`.

Secrets: depend on `SecureStorage`, not `StorageService`, so a plain store
cannot be passed by mistake. iOS items use
`first_unlock_this_device` (readable for background refresh, never moved to
another device by backup).

## Relational database

```dart
final db = await SqfliteDatabaseService.open(
  name: 'patient.db',
  version: 2,
  onCreate: (db, v) async {
    await db.execute('CREATE TABLE notes(id INTEGER PRIMARY KEY, body TEXT)');
  },
  onUpgrade: (db, from, to) async {
    if (from < 2) await db.execute('ALTER TABLE notes ADD COLUMN pinned INTEGER');
  },
);

await db.insert('notes', {'id': 1, 'body': 'x'}, conflict: ConflictStrategy.replace);
final rows = await db.query('notes', where: 'pinned = ?', whereArgs: [1]);
await db.transaction((txn) async {
  await txn.update('notes', {'pinned': 1}, where: 'id = ?', whereArgs: [1]);
});
await db.batch((b) { for (final n in notes) b.insert('notes', n); });
await SqfliteDatabaseService.deleteDatabase('patient.db'); // sign-out
```

Opens with `foreign_keys = ON` and WAL. A duplicate key throws
`UniqueConstraintFailure`. Rows are `Map`s: map them to models in the
repository.

SQLite files are **not encrypted**. Uninstalling the app deletes them, but
while it is installed the file can leave the device through OS backups
(Android Auto Backup, iCloud / iTunes) or be read on a rooted / jailbroken
device. Do not put health data in a plain database: use an encrypted backend
behind `DatabaseService` (e.g. SQLCipher), or exclude the file from backup.

## JSON cache

`JsonCache` stores JSON values in a `CacheStore` with a freshness `ttl` and
a hard `maxAge`:

```dart
final doctors = await cache.fetch<List<DoctorModel>>(
  key: CacheKeys.public('doctor.list'),
  policy: CachePolicy.cacheFirst,
  ttl: CacheTtl.publicList,
  maxAge: CacheTtl.publicMaxAge,
  fetch: () => _api.list(),
  encode: (list) => [for (final d in list) d.toJson()],
  decode: (json) => [
    for (final e in json! as List) DoctorModel.fromJson(e as JsonMap),
  ],
);
```

| Policy | Behaviour |
|---|---|
| `cacheFirst` | fresh cache → return; else fetch; offline → stale cache |
| `networkFirst` (default) | fetch; offline / timeout / 5xx → stale cache |
| `networkOnly` | fetch, write cache, never read it |
| `cacheOnly` | cache or `CacheFailure` |

- Stale data is served only for connectivity problems (network, timeout,
  5xx), never to hide auth or validation errors.
- `maxAge` is enforced by the store: past it the value is gone, even offline.
  Health data: `CacheTtl.sensitive` / `sensitiveMaxAge`.
- Keys: `<domain>.<name>[.<id>]`; `CacheKeys.public(...)` survives logout,
  everything else is wiped by `SessionCacheGuard` (app_core).
- Logout race: `fetch` captures `session` before the call; a response that
  lands after `resetSession()` is not written.
- A value that no longer decodes (schema change) reads as a miss and is
  removed.
- Best effort: a failing cache read or write is logged and treated as a
  miss; it never turns a successful network call into an error.
- Concurrent `fetch`es of the same key share one network call.

The backend is `MemoryCacheStore`: the cache lives in RAM only, nothing is
written to disk, and it is gone when the app is killed. Cached health data
therefore never reaches backups or the file system.

## Testing

Use the real implementations with the plugins' in-memory mocks:

```dart
SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
FlutterSecureStorage.setMockInitialValues({});
final db = await SqfliteDatabaseService.open(
  name: inMemoryDatabasePath,
  version: 1,
  factory: databaseFactoryFfi,   // sqflite_common_ffi
  onCreate: (db, v) => db.execute('CREATE TABLE t(id INTEGER PRIMARY KEY)'),
);
final cache = JsonCache(MemoryCacheStore(clock: () => now), clock: () => now);
```

```bash
cd packages/storage && fvm flutter test
```
