import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

Widget _login({String? Function(String?)? usernameValidator}) => MaterialApp(
  theme: AppTheme.light(),
  home: Scaffold(
    body: SingleChildScrollView(
      child: AppLoginForm(
        usernameValidator: usernameValidator,
        onSubmit: (_, _) {},
      ),
    ),
  ),
);

void main() {
  testWidgets('a partial/invalid phone does not show an error while typing', (
    tester,
  ) async {
    await tester.pumpWidget(
      _login(
        usernameValidator: (v) => (v ?? '').startsWith('0')
            ? null
            : 'Số điện thoại không hợp lệ',
      ),
    );
    await tester.enterText(find.byType(EditableText).first, '1234567890');
    await tester.pump();

    expect(find.text('Số điện thoại không hợp lệ'), findsNothing);
  });

  testWidgets('an invalid phone shows its error on submit', (tester) async {
    await tester.pumpWidget(
      _login(
        usernameValidator: (v) => (v ?? '').startsWith('0')
            ? null
            : 'Số điện thoại không hợp lệ',
      ),
    );
    await tester.enterText(find.byType(EditableText).first, '1234567890');
    await tester.pump();

    await tester.tap(find.widgetWithText(FilledButton, 'Đăng nhập'));
    await tester.pump();

    expect(find.text('Số điện thoại không hợp lệ'), findsOneWidget);
  });

  testWidgets('typing past 10 digits shows the max-length message', (
    tester,
  ) async {
    await tester.pumpWidget(_login());
    await tester.enterText(find.byType(EditableText).first, '09123456789');
    await tester.pump();

    expect(find.text('Nhập tối đa 10 chữ số'), findsOneWidget);
    // The extra digit is dropped, the field keeps 10.
    final field = tester.widget<EditableText>(find.byType(EditableText).first);
    expect(field.controller.text, '0912345678');
  });
}
