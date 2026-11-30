import '../crash/crash_reporter.dart';

/// One [RecordingCrashReporter.recordError] call.
typedef RecordedError = ({Object error, String? reason, bool fatal});

/// Records calls in memory – for unit tests asserting crash reports.
class RecordingCrashReporter implements CrashReporter {
  final List<RecordedError> errors = [];
  final List<String> breadcrumbs = [];
  final Map<String, Object> customKeys = {};
  String? userId;

  @override
  String get name => 'recording';

  @override
  Future<void> recordError(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  }) async => errors.add((error: error, reason: reason, fatal: fatal));

  @override
  Future<void> log(String message) async => breadcrumbs.add(message);

  @override
  Future<void> setUserId(String? userId) async => this.userId = userId;

  @override
  Future<void> setCustomKey(String key, Object value) async =>
      customKeys[key] = value;
}
