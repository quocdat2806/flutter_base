# Company Monorepo

```
apps/       Flutter apps: customer_support (vn.vietlife.app.customer.support), patient (vn.vietlife.app.patient)
packages/   Shared code: core (pure Dart), api_client, auth, telemetry, storage, utils, repositories, app_core (Flutter + flutter_bloc: bootstrap, shared blocs)
ui_kit/     Design system: atoms / molecules / organisms / tokens / theme (+ widgetbook/ catalog app)
plugins/    Flutter plugins bridging native code
```

Uses Dart pub workspaces + melos (config lives in the root `pubspec.yaml`).

## Setup

```bash
dart pub global activate melos
melos bootstrap
```

Generate native platform folders (first time only):

```bash
cd apps/customer_app && flutter create --platforms=android,ios .
cd plugins/native_scanner && flutter create --template=plugin --platforms=android,ios .
```

## Scripts

`melos run analyze` · `melos run format` · `melos run test` · `melos run clean`

## Widgetbook (ui_kit catalog)

`ui_kit/widgetbook` catalogs every `ui_kit` component with knobs, light/dark themes and device viewports.

```bash
cd ui_kit/widgetbook && flutter run -d chrome   # or -d macos
```

Use cases are declared by hand in `ui_kit/widgetbook/lib/use_cases/` (one folder per atomic level).
`widgetbook_generator` is not used because it requires `build` < 5, which conflicts with the workspace `build_runner`.
When adding a component to `ui_kit`, add a use case there too — `flutter test` in `ui_kit/widgetbook` renders every use case and fails on layout errors.

## Packages

```
                 ┌────────────┐
                 │    core    │  Result, AppException, AppConfig, AppLogger, Paginated
                 └─────▲──────┘
     ┌──────────┬──────┴─────┬─────────────┐
 ┌───┴───┐ ┌────┴────┐ ┌─────┴─────┐ ┌─────┴─────┐
 │ utils │ │ storage │ │ api_client│ │ telemetry │
 └───────┘ └──▲───▲──┘ └──▲─────▲──┘ └───────────┘
              │   └───┐ ┌─┘     │
              │     ┌─┴─┴┐      │
              │     │auth│      │
              │     └────┘      │
            ┌─┴─────────────────┴─┐
            │    repositories     │
            └─────────────────────┘
```

| Package | Responsibility | Key API |
|---|---|---|
| `core` | Foundation, no deps ([README](packages/core/README.md)) | sealed `Failure` + `Result`/`AsyncResult`, `ErrorCodes`, `ErrorMessages`, `AppConfig`/`Flavor`, storage / cache interfaces, `AppLogger`, `Paginated` |
| `utils` | Pure helpers ([README](packages/utils/README.md)) | `StringX` (bỏ dấu, initials, mask), `Validators`, `PhoneFormatter` (VN), `CurrencyFormatter.vnd`, `DateFormatter`, `Debouncer`/`Throttler`/`retry` |
| `storage` | Local persistence ([README](packages/storage/README.md)) | Key-value: `StorageService` → `SharedPreferencesStorageService`; secrets: `SecureStorage` → `SecureStorageService` (Keychain/Keystore); local DB: `DatabaseService` → `SqfliteDatabaseService` (throws `UniqueConstraintFailure` on duplicates; `deleteDatabase` for sign-out) |
| `api_client` | HTTP ([README](packages/api_client/README.md)) | `ApiClient` (get/post/…/upload/download, `guard` for Retrofit), `Decoders`, `AuthInterceptor` + `AuthTokenProvider`, `RetryInterceptor`, `LoggingInterceptor` (redacts secrets), `ApiErrorMapper` |
| `auth` | Session ([README](packages/auth/README.md)) | `AuthManager` (restore, login password/OTP, single-flight refresh, logout, `status` stream), `RestAuthApi`, `SecureTokenStorage` |
| `telemetry` | Analytics + crash reporting, vendor-free ([README](packages/telemetry/README.md)) | `AnalyticsService` + `AnalyticsProvider`, `CrashReportingService` + `CrashReporter` (adapters for Firebase/Sentry live in the app; plug in via `AppBootstrap.analyticsProviders` / `crashReporters`) |
| `app_core` | Flutter-side foundation ([README](packages/app_core/README.md)); depends on core, api_client, storage, auth, telemetry | `AppBootstrap` + hooks, `getIt` / `DIModule`, `SessionBloc<U>`, `LoginBloc`, `ThemeModeBloc`, `FileCacheService`, `SessionCacheGuard` |
| `repositories` | Shared domain of one backend ([README](packages/repositories/README.md)) | one library per domain (`identity`, `facility`, `appointment`, `billing`): `AppUser` / `UserModel`, `sharedAuthEndpoints`, `FacilityCodeInterceptor`, domain error codes, `RepositoryMixin.safeCall` |

### Rules

* Every failure crossing a package boundary is an `AppException`; repositories return `Result<T>` and never throw.
* Depend on interfaces (`StorageService`, `AuthApi`, `UserRepository`, `AnalyticsProvider`); pick implementations only in the app's composition root.
* Endpoint paths and error body parsing are configurable (`AuthEndpoints`, `UserEndpoints`, `ApiErrorMapper(parseBody:)`); adjust to the real backend contract.

### Wiring (composition root)

Every app starts through `AppBootstrap` from `app_core`: it builds the shared
services (prefs, secure storage, `ApiClient`, `AuthManager`, caches,
telemetry) in `getIt`, installs global error handling, restores the session,
claims or wipes the cache for the signed-in account, then runs the app. The
app only overrides hooks (`namespace`, `authEndpoints`, `extraInterceptors`,
`registerErrors`, `appModules`, `app`...). See
[packages/app_core/README.md](packages/app_core/README.md).

Drive `go_router`'s redirect from `SessionBloc<U>` (or `AuthManager.status`).

### Testing note

`storage`, `auth`, `repositories` and `app_core` transitively depend on plugins with native build hooks, so `flutter test` needs a working Xcode toolchain on macOS.

## Code generation

`core` uses Freezed + json_serializable (`Result`, `AppConfig`, `Paginated`) and `app_core` uses Freezed (`AuthEvent`, `AuthState`). Generated `*.freezed.dart` / `*.g.dart` files are checked in next to their source; regenerate after editing an annotated class:

```bash
cd packages/core && dart run build_runner build --delete-conflicting-outputs   # same in packages/app_core
```

## Dependency rule

`apps → app_core → auth / api_client / storage → core` · `apps → ui_kit` · `core` is pure Dart (no Flutter SDK or plugin in its runtime dependencies; `flutter_test` is dev-only) and imports no other workspace package · `packages` never import Flutter widgets (plugin-backed ones such as `storage` depend on the Flutter SDK, but ship no UI) · `ui_kit` never imports `packages/api_client`.
