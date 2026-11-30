/// Adapter for one crash backend (Firebase Crashlytics, Sentry…).
///
/// Implement this in the app where the vendor SDK is available; this
/// package stays vendor-free.
abstract interface class CrashReporter {
  /// Short id used in logs, e.g. `crashlytics`.
  String get name;

  Future<void> recordError(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  });

  /// Breadcrumb attached to the next report.
  Future<void> log(String message);

  /// Pseudonymous id only — never phone, CCCD or patient id.
  Future<void> setUserId(String? userId);

  Future<void> setCustomKey(String key, Object value);
}
