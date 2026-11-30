import 'package:flutter_test/flutter_test.dart';
import 'package:telemetry/telemetry.dart';
import 'package:telemetry/testing.dart';

class _Throwing extends RecordingCrashReporter {
  @override
  Future<void> recordError(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  }) async => throw Exception('vendor down');
}

void main() {
  test('fans out and isolates reporter failures', () async {
    final rec = RecordingCrashReporter();
    final service = CrashReportingService(reporters: [_Throwing(), rec]);
    await service.recordError(StateError('x'), StackTrace.current, fatal: true);
    expect(rec.errors.single.error, isA<StateError>());
    expect(rec.errors.single.fatal, isTrue);
  });

  test('disabled service drops reports', () async {
    final rec = RecordingCrashReporter();
    final service = CrashReportingService(reporters: [rec], enabled: false);
    await service.recordError(StateError('x'), null);
    await service.setUserId('u1');
    expect(rec.errors, isEmpty);
    expect(rec.userId, isNull);
  });

  test('disabling clears the user id', () async {
    final rec = RecordingCrashReporter();
    final service = CrashReportingService(reporters: [rec]);
    await service.setUserId('u1');
    await service.setEnabled(enabled: false);
    expect(rec.userId, isNull);
  });
}
