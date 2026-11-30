# core

The bottom of the dependency graph: the types every package and app share.
Pure Dart, imports no other workspace package, no Flutter, no Dio, no
plugin (a test enforces it).

```
apps ─► app_core ─► auth / api_client / storage / telemetry ─► core
                     repositories ───────────────────────────► core
```

## What is in it

| Area | API |
|---|---|
| Errors | `Failure` (sealed) + subtypes, `Result<T>`, `AsyncResult<T>`, `UnexpectedErrors` |
| Error codes / text | `ErrorCodes`, `ErrorMessages.register` |
| Config | `AppConfig`, `Flavor` |
| Storage contracts | `StorageService`, `SecureStorage`, `CacheStore`, `CacheRecord` |
| Key conventions | `CacheKeys`, `CacheTtl`, `PrefKeys` |
| Logging | `log`, `AppLogger` (interface), `ConsoleLogger`, `AppLogger.init` |
| Pagination | `Paginated<T>` |
| JSON | `JsonMap`, `FromJson<T>` |

## Errors: `Failure` + `Result`

Repositories never throw. They return `AsyncResult<T>`
(`Future<Either<Failure, T>>`, fpdart); blocs `fold` / `match` it and the UI
shows `failure.displayMessage`.

```dart
AsyncResult<DoctorModel> byId(int id) => safeCall(() => _api.byId(id));

final r = await repo.byId(1);
r.match(
  (f) => emit(state.copyWith(error: f)),
  (doctor) => emit(state.copyWith(doctor: doctor)),
);
```

| Failure | When | Notes |
|---|---|---|
| `ServerFailure` | HTTP error status | `statusCode`, `errorCode`, `retryAfterSeconds`, `isTooManyRequests` |
| `ValidationFailure` | 400 / 422 with field errors | `fieldErrors`, `getFieldError(field)` |
| `UnauthorizedFailure` | 401 after refresh failed | sign-out is handled by `auth` |
| `NetworkFailure` | offline / connection error | `shouldRetry` |
| `TimeoutFailure` | connect / send / receive timeout | `shouldRetry` |
| `CancelledFailure` | request cancelled | not an error: ignore it |
| `ParseFailure` | response does not match the model | a bug: report it |
| `CacheFailure`, `UniqueConstraintFailure` | local storage | |
| `DeviceFailure` | printer, bluetooth, biometric, GPS | |
| `BusinessFailure` | a client-side rule | |
| `UnknownFailure` | anything else | a bug: report it; the user always sees the generic text |

Branch on `errorCode` for business cases, on the type for groups (network,
auth), and show `displayMessage` for the rest. `message` is technical (for
logs): never show it directly.

Failures are equal when type, `message`, `errorCode` and the subtype fields
(`statusCode`, `fieldErrors`...) are equal, so bloc states holding one
compare by value.

### Bugs turned into values: `UnexpectedErrors`

Code that turns an error into a `Failure` must not hide bugs. Rule: **the
place that creates an `UnknownFailure` / `ParseFailure` from an error calls
`UnexpectedErrors.report(error, stackTrace)`**; code that only passes an
existing `Failure` along does not, so nothing is reported twice.

| Where | Reports |
|---|---|
| `ApiErrorMapper` (api_client) | non-Dio errors thrown in `guard`, Dart `Error`s inside `DioExceptionType.unknown` |
| `ApiClient` decode | response that does not match the model (`ParseFailure`) |
| `AuthManager` (auth) | non-`Failure` errors during login / OTP |
| `RepositoryMixin.safeCall` (repositories) | non-`Failure` errors in the repository |

`AppBootstrap` sets `UnexpectedErrors.handler` to crash reporting. Without a
handler (tests) reports are ignored.

### Messages

`displayMessage` picks, in order:

1. an **override** registered for the `errorCode` (always replaces the
   server text);
2. the server's `message`;
3. a **fallback** registered for the `errorCode`, then one by HTTP status,
   then `ErrorMessages.defaultMessage`.

Domain / app codes register at startup (`AppBootstrap.registerErrors`):

```dart
abstract final class AppointmentErrorCodes {
  static const slotTaken = 'SLOT_TAKEN';

  static void register() {
    ErrorMessages.register(
      fallbacks: {slotTaken: 'Khung giờ đã có người đặt'},
    );
    ErrorCodes.nonRetryableCodes.add(slotTaken);
  }
}
```

| Set | Effect |
|---|---|
| `ErrorCodes.retryCodes` | `failure.shouldRetry` (show "Thử lại") |
| `ErrorCodes.nonRetryableCodes` | `RetryInterceptor` never retries them |

## Config

```dart
void main() => MyBootstrap().run(AppConfig.fromEnvironment());
```

```bash
flutter run --dart-define=API_BASE_URL=https://api.example.com/v1/ --dart-define=FLAVOR=staging
```

- `FLAVOR`: `dev` (default), `staging`, `prod`.
- `API_BASE_URL`: required. `AppConfig` adds the trailing `/` if missing:
  Dio joins base URL and path as strings, so `https://x/v1` + `auth/login`
  would become `https://x/v1auth/login`.
- `enableNetworkLogs`: default on outside `prod`.
- Analytics on/off is user consent (`AnalyticsService.setEnabled`), not
  config.

Read config only from the injected `AppConfig`, never `String.fromEnvironment`
inside a package.

## Storage contracts

Implementations live in `storage`; code depends on these interfaces.

- `StorageService`: key-value (`get<T>`, `set`, `remove`, `clear`,
  `getJson` / `setJson`). Settings and flags only.
- `SecureStorage`: same API, encrypted (Keychain / Keystore). Require this
  type for secrets so a plain store does not compile.
- `CacheStore`: backend of the JSON cache (`read`, `write(maxAge:)`,
  `removeWhere(prefix:)`, `clear(keepPrefix:)`, `purgeExpired`).

Cache keys are `<domain>.<name>[.<id>]`. Keys that do not belong to the user
use `CacheKeys.public('...')` and survive logout; everything else is wiped.
Health data uses `CacheTtl.sensitive` / `sensitiveMaxAge`.

## Logging

```dart
log.d('[doctor] loaded ${items.length}');
log.e('[doctor] failed', error: e, stackTrace: st);
```

`AppBootstrap` calls `AppLogger.init(enabled: !kReleaseMode)`: nothing is
logged in release. Never log tokens, passwords, OTP or patient data.

`AppLogger` is an interface: packages take an optional `AppLogger` and
default to `log`; tests pass their own implementation to capture messages.

## Pagination

```dart
final page = Paginated<DoctorModel>(items: items, page: 1, pageSize: 20, total: 95);
page.hasMore;              // from hasMore, total, or a full page
final all = page.merge(next);   // infinite scroll: hasMore follows `next`
final names = page.map((d) => d.name);
```

`api_client`'s `Decoders.paginated` builds it from a response (reads
`meta.hasMore` when the backend sends it). Without `hasMore` or `total`, a
last page that is exactly full costs one extra (empty) request: the client
cannot know it was the last.

## Testing

```bash
cd packages/core && fvm flutter test
```

`ErrorMessages` and `ErrorCodes` sets are global. A test that registers codes
restores them:

```dart
addTearDown(() {
  ErrorMessages.resetForTesting();
  ErrorCodes.resetForTesting();
});
```

Shared extensions, formatters and validators live in `utils`, not here.
