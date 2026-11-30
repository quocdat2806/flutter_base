## 0.2.2

* Fix `Paginated.merge`: `hasMore` now follows the newest page. Before, the
  merged item count was compared with `pageSize`, so infinite scroll never
  stopped (even after an empty page).

## 0.2.1

* `UnexpectedErrors`: hook for bugs that code turns into a `Failure`.

## 0.2.0

* `UnknownFailure.displayMessage` is always the generic text (no technical
  detail shown to users).
* `AppConfig.apiBaseUrl` always ends with `/` (Dio string-joins base URL and
  path). `AppConfig` is no longer `const`.
* Removed unused API: `appName`, `enableAnalytics` (analytics is consent,
  not config), `isProd` / `isDev`, `Failure.shouldLogout` /
  `ErrorCodes.logoutCodes` (sign-out belongs to `auth`), `EventBus` /
  `AppEvent`, `SecureKeys`, unused `PrefKeys`, `JsonList`.
* Removed unexported duplicates of `utils` (`extensions/`, `validators/`,
  `RegexPatterns`).
* Storage implementation helpers moved to `storage` (no longer exported).
* `Failure` value equality; `CacheFailure` takes an `errorCode`.
* `ErrorMessages.resetForTesting()` / `ErrorCodes.resetForTesting()`.
* `AppLogger` is an interface; `ConsoleLogger` is the default `log`.
* Comments unified in English.
* Removed `PrefKeys.privateFilesClearedAt` (private files live in RAM).

## 0.1.0

* `Failure` hierarchy (sealed) with `Result<T>` / `AsyncResult<T>` on fpdart.
* `ErrorCodes` (generic codes, runtime-extensible logout / retry /
  non-retryable sets) and `ErrorMessages` registry
  (override → server message → fallback).
* `AppConfig` / `Flavor` from `--dart-define`.
* `StorageService`, `SecureStorage`, `CacheStore` interfaces; `CacheKeys`,
  `CacheTtl`, `PrefKeys`.
* `AppLogger` (off in release via `AppLogger.init`), `Paginated<T>`,
  `JsonMap` / `FromJson` typedefs.
* `CancelledFailure` for cancelled requests.
