import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('StreamListenable notifies per event and stops after dispose', () async {
    final controller = StreamController<int>.broadcast();
    final listenable = StreamListenable(controller.stream);
    var calls = 0;
    listenable.addListener(() => calls++);

    controller
      ..add(1)
      ..add(2);
    await pumpEventQueue();
    expect(calls, 2);

    listenable.dispose();
    controller.add(3);
    await pumpEventQueue();
    expect(calls, 2);
    await controller.close();
  });
}
