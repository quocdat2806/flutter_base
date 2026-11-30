import 'package:core/core.dart' show AppLogger;
import 'package:core/core.dart' as core show log;

import 'crash_reporter.dart';

/// Facade the app talks to. Fans out to every registered [CrashReporter]
/// and isolates failures so reporting can never crash the app itself.
///
/// `AppBootstrap` (app_core) forwards uncaught Flutter / platform / zone
/// errors here; call [recordError] yourself only for caught errors that are
/// real bugs (see README "What to report").
///
/// Error messages may carry health data (server messages, request bodies):
/// record `Failure`s by code, not by user-facing text.
final class CrashReportingService {
  CrashReportingService({
    List<CrashReporter> reporters = const [],
    bool enabled = true,
    AppLogger? logger,
  }) : _reporters = List.of(reporters),
       _enabled = enabled,
       _logger = logger ?? core.log;

  final List<CrashReporter> _reporters;
  final AppLogger _logger;
  bool _enabled;

  bool get isEnabled => _enabled;

  /// Toggle at runtime (e.g. user consent). Disabling also clears the user id.
  Future<void> setEnabled({required bool enabled}) async {
    if (_enabled == enabled) return;
    if (!enabled) await setUserId(null);
    _enabled = enabled;
  }

  void addReporter(CrashReporter reporter) => _reporters.add(reporter);

  Future<void> recordError(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  }) => _dispatch(
    'recordError',
    (r) => r.recordError(error, stackTrace, reason: reason, fatal: fatal),
  );

  /// Breadcrumb attached to the next report. No health data.
  Future<void> log(String message) => _dispatch('log', (r) => r.log(message));

  /// Pseudonymous id only — never phone, CCCD or patient id.
  Future<void> setUserId(String? userId) =>
      _dispatch('setUserId', (r) => r.setUserId(userId));

  Future<void> setCustomKey(String key, Object value) =>
      _dispatch('setCustomKey($key)', (r) => r.setCustomKey(key, value));

  Future<void> _dispatch(
    String label,
    Future<void> Function(CrashReporter reporter) call,
  ) async {
    if (!_enabled || _reporters.isEmpty) return;
    await Future.wait(
      _reporters.map((reporter) async {
        try {
          await call(reporter);
        } catch (e, st) {
          _logger.e(
            '[crash] ${reporter.name}.$label failed',
            error: e,
            stackTrace: st,
          );
        }
      }),
    );
  }
}
