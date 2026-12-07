# Company Monorepo

```
apps/       Flutter apps: customer_support (vn.vietlife.app.customer.support), patient (vn.vietlife.app.patient)
packages/   Shared code: core (pure Dart), api_client, auth, telemetry, storage, utils, repositories, app_core (Flutter + flutter_bloc: bootstrap, shared blocs)
ui_kit/     Design system: atoms / molecules / organisms / tokens / theme (+ widgetbook/ catalog app)
plugins/    Flutter plugins bridging native code
```

Uses Dart pub workspaces + melos (config lives in the root `pubspec.yaml`).

## Hướng dẫn dùng packages trong app con

Mỗi package có một file hướng dẫn riêng, viết theo góc nhìn của app (khai báo, việc app phải làm, ví dụ lấy từ `apps/customer_support` và `apps/patient`):

| Package | Dùng khi | Hướng dẫn |
|---|---|---|
| `app_core` | Khởi động app (`AppBootstrap`), DI (`getIt`, `DIModule`), `SessionBloc` / `LoginBloc`, redirect cho `go_router` | [docs/packages/app_core.md](docs/packages/app_core.md) |
| `core` | `AppConfig`, `AsyncResult` / `Failure`, câu lỗi, `PageLoadState`, `log` | [docs/packages/core.md](docs/packages/core.md) |
| `repositories` | Model + repository dùng chung của backend (identity, facility, appointment, billing) | [docs/packages/repositories.md](docs/packages/repositories.md) |
| `api_client` | Viết repository riêng của app, thêm interceptor | [docs/packages/api_client.md](docs/packages/api_client.md) |
| `auth` | Endpoint đăng nhập, credentials (mật khẩu / OTP) | [docs/packages/auth.md](docs/packages/auth.md) |
| `storage` | Lưu cài đặt, dữ liệu nhạy cảm, DB cục bộ | [docs/packages/storage.md](docs/packages/storage.md) |
| `telemetry` | Analytics, crash reporting, cắm Firebase / Sentry | [docs/packages/telemetry.md](docs/packages/telemetry.md) |
| `utils` | Validator, format SĐT / ngày / tiền, debounce | [docs/packages/utils.md](docs/packages/utils.md) |
| `ui_kit` | Theme, token, asset, component, field form | [docs/packages/ui_kit.md](docs/packages/ui_kit.md) |
| `booking_ui` | Chọn giờ khám, badge trạng thái lịch hẹn, luồng đặt lịch | [docs/packages/booking_ui.md](docs/packages/booking_ui.md) |

### Thứ tự đọc khi tạo app mới

1. Khai báo package trong `apps/<app>/pubspec.yaml` (chỉ tên, không version — workspace tự resolve) và thêm app vào `workspace:` ở `pubspec.yaml` root.
2. [app_core.md](docs/packages/app_core.md): viết `XxxBootstrap extends AppBootstrap` trong `main.dart`.
3. [repositories.md](docs/packages/repositories.md): đăng ký lỗi, interceptor, repository dùng chung trong `DIModule`.
4. [ui_kit.md](docs/packages/ui_kit.md): theme + `InAppKeyboardHost`.
5. Còn lại tra theo nhu cầu.

### Code nào đặt ở đâu

- Chỉ một app dùng → trong `apps/<app>/lib/features/<feature>/`.
- Nhiều app cùng backend dùng (model, repository, mã lỗi) → `packages/repositories`; widget nghiệp vụ đặt lịch → `packages/booking_ui`.
- Widget thuần giao diện, không biết model → `ui_kit`.
- Package không bao giờ import app.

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
