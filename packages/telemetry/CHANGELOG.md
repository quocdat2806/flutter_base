## 0.2.0

* Renamed from `analytics` to `telemetry`; now pure Dart (depends only on `core`).
* Added crash reporting: `CrashReporter` adapter + `CrashReportingService` facade.
  `AppBootstrap` registers both services in `getIt` and forwards uncaught errors.
* Test doubles moved to `package:telemetry/testing.dart`
  (`RecordingAnalyticsProvider`, `RecordingCrashReporter`).
* Debug asserts: param values must be `String` or `num`; user property names
  follow GA4 rules (≤ 24 chars).
* `AnalyticsService` is disabled by default: enable it after user consent.
* `setEnabled` is async on both services and clears the user id when disabling.

## 0.1.0

* Analytics facade: `AnalyticsService`, `AnalyticsProvider`, `AnalyticsEvent`.
