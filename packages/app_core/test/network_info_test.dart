import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeConnectivity implements Connectivity {
  List<ConnectivityResult> now = [ConnectivityResult.wifi];
  final changes = StreamController<List<ConnectivityResult>>();

  @override
  Future<List<ConnectivityResult>> checkConnectivity() async => now;

  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged => changes.stream;
}

void main() {
  test('online unless the OS reports no network; no internet probe', () async {
    final fake = _FakeConnectivity();
    final info = NetworkInfoImpl(fake);
    expect(await info.isConnected, isTrue);
    fake.now = [ConnectivityResult.none];
    expect(await info.isConnected, isFalse);
  });

  test('status changes are de-duplicated', () async {
    final fake = _FakeConnectivity();
    final seen = <bool>[];
    final sub = NetworkInfoImpl(fake).onStatusChange.listen(seen.add);
    fake.changes
      ..add([ConnectivityResult.wifi])
      ..add([ConnectivityResult.mobile])
      ..add([ConnectivityResult.none]);
    await pumpEventQueue();
    expect(seen, [true, false]);
    await sub.cancel();
  });
}
