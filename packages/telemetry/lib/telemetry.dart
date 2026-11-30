/// Vendor-free analytics and crash reporting.
///
/// The app talks to [AnalyticsService] and [CrashReportingService] only.
/// Vendors (Firebase, Mixpanel, Sentry...) plug in as [AnalyticsProvider] /
/// [CrashReporter] adapters written in the app. See README.md.
library;

export 'src/analytics/analytics_event.dart';
export 'src/analytics/analytics_provider.dart';
export 'src/analytics/analytics_service.dart';
export 'src/analytics/logger_analytics_provider.dart';
export 'src/crash/crash_reporter.dart';
export 'src/crash/crash_reporting_service.dart';
