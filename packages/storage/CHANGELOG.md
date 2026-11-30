## 0.2.0

* `JsonCache.resetSession()` drops running fetches: a call after logout
  never joins a request made for the previous user.
* Removed `SqfliteCacheStore` and `openAppDatabase`: the JSON cache lives in
  RAM only (`MemoryCacheStore`), nothing cached reaches the disk.
  `SqfliteDatabaseService` stays for app data.
* `JsonCache` is best effort: a failing cache read / write is logged and
  treated as a miss instead of failing a successful network call.
* `JsonCache.fetch` shares one network call between concurrent fetches of
  the same key.
* `JsonCache` tests moved here from `repositories` (+ offline, logout race,
  cache failure, de-duplication cases).
* Library doc: secrets use `SecureStorage`.

## 0.1.0

* `SharedPreferencesStorageService` (`StorageService`) and
  `SecureStorageService` (`SecureStorage`, Keychain / Keystore) with
  namespaces and `clearIfFreshInstall`.
* `SqfliteDatabaseService` (`DatabaseService`): WAL, foreign keys,
  transactions, batches, `UniqueConstraintFailure`.
* JSON cache: `CacheStore` implementations (`MemoryCacheStore`,
  `SqfliteCacheStore`), `JsonCache` with `CachePolicy`, logout-safe sessions.
* Every backend error surfaces as `CacheFailure` with the original stack.
