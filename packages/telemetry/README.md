# telemetry

Analytics and crash reporting for every app in the workspace, **without any
vendor SDK**. The app talks to two facades; vendors (Firebase, Mixpanel,
Sentry...) plug in as small adapters written in the app.

```
 app code ──► AnalyticsService ──► AnalyticsProvider (Firebase, Mixpanel, logger...)
 app code ──► CrashReportingService ──► CrashReporter (Crashlytics, Sentry...)
                   ▲
   AppBootstrap ───┘ uncaught Flutter / platform / zone errors
```

- Pure Dart: depends only on `core`. No Flutter, no vendor SDK.
- One adapter per vendor. Adding or removing a vendor never touches
  shared code.
- Fan-out with isolation: one provider failing (network, SDK bug) is logged
  and never reaches the user flow.
- Analytics is **off by default** and starts only after user consent; crash
  reporting is on by default.
- Debug checks: event, param and user property names follow GA4 rules; param
  values must be `String` or `num`.

## Layout

```
lib/
  telemetry.dart              public API
  testing.dart                test doubles (import from tests only)
  src/analytics/              AnalyticsEvent, AnalyticsProvider, AnalyticsService, LoggerAnalyticsProvider
  src/crash/                  CrashReporter, CrashReportingService
  src/testing/                RecordingAnalyticsProvider, RecordingCrashReporter
```

## With AppBootstrap (normal case)

`AppBootstrap` (app_core) already:

1. registers one `AnalyticsService` and one `CrashReportingService` in
   `getIt`, before DI, so startup errors are caught too;
2. forwards every uncaught error (`FlutterError.onError`,
   `PlatformDispatcher.onError`, `runZonedGuarded`) to
   `CrashReportingService` as `fatal: true`;
3. attaches the providers from the two hooks below **after `onInit`**, so a
   vendor SDK initialised in `onInit` (e.g. `Firebase.initializeApp`) is ready.

Defaults: `LoggerAnalyticsProvider` outside release builds, no crash reporter
(debug builds already log uncaught errors). Analytics stays off (the logger
prints nothing either) until the app calls `setEnabled(enabled: true)`.

### Plug in a vendor

Write the adapter in the app (the app owns the vendor dependency):

```dart
// apps/patient/lib/telemetry/firebase_crash_reporter.dart
final class FirebaseCrashReporter implements CrashReporter {
  FirebaseCrashlytics get _c => FirebaseCrashlytics.instance;

  @override
  String get name => 'crashlytics';

  @override
  Future<void> recordError(Object error, StackTrace? stackTrace,
          {String? reason, bool fatal = false}) =>
      _c.recordError(error, stackTrace, reason: reason, fatal: fatal);

  @override
  Future<void> log(String message) => _c.log(message);

  @override
  Future<void> setUserId(String? userId) => _c.setUserIdentifier(userId ?? '');

  @override
  Future<void> setCustomKey(String key, Object value) =>
      _c.setCustomKey(key, value);
}
```

Then override the hooks in the app's bootstrap:

```dart
final class PatientBootstrap extends AppBootstrap {
  @override
  Future<void> onInit(AppConfig config) => Firebase.initializeApp();

  @override
  List<CrashReporter> get crashReporters =>
      [if (kReleaseMode) FirebaseCrashReporter()];

  @override
  List<AnalyticsProvider> get analyticsProviders => [
        if (kReleaseMode) FirebaseAnalyticsProvider()
        else LoggerAnalyticsProvider(log),
      ];
  // ...
}
```

The app adds `telemetry:` to its `pubspec.yaml` to use these types.

### Use it

```dart
final analytics = getIt<AnalyticsService>();

// Standard events keep names consistent across apps.
unawaited(analytics.logEvent(AnalyticsEvent.login(method: 'password')));

// Feature events: snake_case, ≤ 40 chars, values String or num.
unawaited(analytics.track('book_appointment', {'facility_id': 12}));

unawaited(analytics.logScreenView('appointment_list'));
```

Do not `await` telemetry in a user flow: it must never slow the UI. Use
`unawaited(...)`.

On sign-in / sign-out:

```dart
await getIt<AnalyticsService>().setUserId(pseudonymousId);
await getIt<CrashReportingService>().setUserId(pseudonymousId);
// sign-out
await getIt<AnalyticsService>().reset();
await getIt<CrashReportingService>().setUserId(null);
```

## Consent and health data (must read)

These are medical apps. Everything sent here leaves the device to a third
party.

- **Consent.** `AnalyticsService` starts **disabled** (Decree 13/2023):
  nothing is sent until the app calls
  `getIt<AnalyticsService>().setEnabled(enabled: true)` once the user agrees
  (and again on each start if consent was stored). `CrashReportingService`
  starts enabled; if your legal review says crash data also needs consent,
  call `setEnabled(enabled: false)` in `onInit`. Disabling clears the user id.
- **User id.** Pseudonymous only (e.g. a hash or the internal account id).
  Never phone, CCCD, email or patient id.
- **Events and params.** No free text typed by the user, no symptoms,
  diagnoses, names or results. `AnalyticsEvent.search(term)` sends the raw
  term: pass a category, not what the user typed.
- **Errors.** Server messages can contain patient data. Record a `Failure`
  by its `errorCode`, not its message.

## What to report to crash reporting

Uncaught errors are reported automatically. Report a caught error yourself
only when it is a **bug**, not an expected outcome:

| Report | Do not report |
|---|---|
| `UnknownFailure`, `ParseFailure` (backend contract broken) | `NetworkFailure`, `TimeoutFailure`, `CancelledFailure` |
| Exceptions in a `catch` that "should never happen" | `ValidationFailure`, `UnauthorizedFailure` |
| `ServerFailure` with status ≥ 500, if the team wants it | `ServerFailure` 4xx (business rules) |

```dart
} on ParseFailure catch (f, st) {
  unawaited(getIt<CrashReportingService>()
      .recordError(f, st, reason: 'appointment list: ${f.errorCode}'));
}
```

## Without AppBootstrap

```dart
final analytics = AnalyticsService(
  providers: [LoggerAnalyticsProvider(log)],
  enabled: userConsented,
);
final crash = CrashReportingService(reporters: [MyReporter()]);
```

Forward uncaught errors to `crash.recordError(..., fatal: true)` yourself.

## Testing

```dart
import 'package:telemetry/testing.dart';

final rec = RecordingAnalyticsProvider();
final analytics = AnalyticsService(providers: [rec], enabled: true);
await analytics.track('tap_book');
expect(rec.events.single.name, 'tap_book');

final crashRec = RecordingCrashReporter();
final crash = CrashReportingService(reporters: [crashRec]);
await crash.recordError(StateError('x'), null, fatal: true);
expect(crashRec.errors.single.fatal, isTrue);
```

Test doubles live in `testing.dart` so production code cannot import them by
accident.

Run the tests:

```bash
cd packages/telemetry && fvm flutter test
```
