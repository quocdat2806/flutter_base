## 0.3.1

* Bootstrap sets `UnexpectedErrors.handler` to crash reporting.
* `PrivateFileCache.clear()` also drops running downloads: a file landing
  after sign-out is never kept for the next user.
* `SessionCacheGuard`: a failing prefs read / write no longer stops startup
  or the wipes on later sign-outs.

## 0.3.0

* Private files (prescriptions, results, invoices) are kept **in RAM only**
  (`PrivateFileCache`, 25 MB LRU): nothing reaches the disk or OS backups.
  `FileCacheService.privateBytes` / `withPrivateFile` (temp file deleted
  after use) replace `privateFiles` / `getFilePath(private: true)`;
  `publicFilePath` for public files. `AppNetworkImage(private: true)` uses
  `Image.memory`.
* `SessionCacheGuard` clears private files at start and on sign-out; the
  24 h disk expiry and `PrefKeys.privateFilesClearedAt` are gone.

## 0.2.0

* Data safety: `CacheModule` registers `FileCacheService` and
  `SessionCacheGuard`; the bootstrap starts the guard after restoring the
  session, so sign-out wipes user cache / private files and a different
  account never sees the previous one's cache (`cacheOwnerId` hook).
* `NetworkInfo` no longer probes `google.com`: OS connectivity only (no
  latency per request, works on networks that block the probe host).
  `CachedNetworkInfo` removed; `isOnlineFromNetworkInfo` moved to `network/`.
* `AuthBloc` replaced by `LoginBloc` (form state only); `SessionBloc` owns
  the session.
* `AppBlocObserver` runs in every build and sends bloc bugs to
  `CrashReportingService`.
* `DevSessionGate` moved out of the main library: `package:app_core/dev.dart`.
* `AppNetworkImage` uses `getIt<FileCacheService>()`.
* `ThemeModeBloc` loads the saved choice by itself.
* `FileCacheService` sizes / ages configurable.
* `SessionCacheGuard` takes `clearPrivateFiles` (testable), serialises and
  de-duplicates status changes.

## 0.1.0

* `AppBootstrap` with hooks: namespace, auth endpoints / API, cache store,
  default headers, extra interceptors, error body parser, error registration,
  modules, `onInit`, analytics providers, crash reporters.
* DI: `getIt`, `Injection`, `DIModule`; Storage, Connectivity, Network and
  Auth modules.
* `SessionBloc<U>` (generic signed-in user), `AuthBloc`, `ThemeModeBloc`.
* File cache (public / private), `AppNetworkImage`, `SessionCacheGuard`.
* Uncaught errors forwarded to `CrashReportingService`.
