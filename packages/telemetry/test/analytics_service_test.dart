import 'package:flutter_test/flutter_test.dart';
import 'package:telemetry/telemetry.dart';
import 'package:telemetry/testing.dart';

class _Throwing implements AnalyticsProvider {
  @override
  String get name => 'throwing';
  @override
  Future<void> logEvent(AnalyticsEvent event) async => throw Exception('x');
  @override
  Future<void> logScreenView(String s, {String? screenClass}) async {}
  @override
  Future<void> reset() async {}
  @override
  Future<void> setUserId(String? userId) async {}
  @override
  Future<void> setUserProperty(String name, String? value) async {}
}

void main() {
  test('fans out and isolates provider failures', () async {
    final rec = RecordingAnalyticsProvider();
    final service = AnalyticsService(
      providers: [_Throwing(), rec],
      enabled: true,
    );
    await service.logEvent(AnalyticsEvent.login(method: 'otp'));
    expect(rec.events.single.name, 'login');
    expect(rec.events.single.params, {'method': 'otp'});
  });

  test('disabled service drops events and resets identity', () async {
    final rec = RecordingAnalyticsProvider();
    final service = AnalyticsService(providers: [rec], enabled: true);
    await service.setUserId('u1');
    await service.setEnabled(enabled: false);
    await service.track('tap_book');
    expect(rec.events, isEmpty);
    expect(rec.userId, isNull);
  });

  test('off by default until consent', () async {
    final rec = RecordingAnalyticsProvider();
    final service = AnalyticsService(providers: [rec]);
    await service.track('tap_book');
    expect(rec.events, isEmpty);

    await service.setEnabled(enabled: true);
    await service.track('tap_book');
    expect(rec.events.single.name, 'tap_book');
  });

  test('asserts on invalid names', () {
    final service = AnalyticsService();
    expect(() => service.track('bad name'), throwsA(isA<AssertionError>()));
    expect(() => service.track('firebase_x'), throwsA(isA<AssertionError>()));
  });

  test('asserts on param values Firebase rejects', () {
    final service = AnalyticsService();
    expect(
      () => service.track('tap', {'ok': true}),
      throwsA(isA<AssertionError>()),
    );
    expect(service.track('tap', {'n': 1, 's': 'x'}), completes);
  });

  test('asserts on user property names longer than 24 chars', () {
    final service = AnalyticsService();
    expect(
      () => service.setUserProperty('a' * 25, 'v'),
      throwsA(isA<AssertionError>()),
    );
    expect(service.setUserProperty('a' * 24, 'v'), completes);
  });
}
