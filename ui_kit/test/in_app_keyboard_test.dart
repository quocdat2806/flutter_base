import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  testWidgets('InAppKeyboardHost shows and hides the in-app keyboard', (
    tester,
  ) async {
    final node = FocusNode();
    addTearDown(node.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        builder: (context, child) => InAppKeyboardHost(child: child),
        home: const Scaffold(body: Text('body')),
      ),
    );
    expect(find.text('q'), findsNothing);

    InAppKeyboard.show(node);
    await tester.pumpAndSettle();
    // Letters page renders the bottom letter row.
    expect(find.text('q'), findsOneWidget);

    InAppKeyboard.hide(node);
    await tester.pumpAndSettle();
    expect(find.text('q'), findsNothing);
  });
}
