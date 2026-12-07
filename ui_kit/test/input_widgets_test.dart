import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:ui_kit/widgets.dart';

bool _valid(String value, List<Validator> validators) {
  final control = FormControl<String>(validators: validators)..value = value;
  return control.valid;
}

void main() {
  group('phone validator', () {
    test('10 digits starting with 0', () {
      expect(_valid('0912345678', AppFormValidators.phone), isTrue);
      expect(_valid('091234567', AppFormValidators.phone), isFalse); // 9
      expect(_valid('09123456789', AppFormValidators.phone), isFalse); // 11
    });

    test('+84 + 9 digits', () {
      expect(_valid('+84912345678', AppFormValidators.phone), isTrue);
      expect(_valid('+8491234567', AppFormValidators.phone), isFalse); // 8
    });

    test('rejects other shapes', () {
      expect(_valid('1234567890', AppFormValidators.phone), isFalse);
      expect(_valid('', AppFormValidators.phone), isFalse);
    });
  });

  group('full name validator', () {
    test('letters only, no digits', () {
      expect(_valid('Nguyễn Văn An', AppFormValidators.fullName), isTrue);
      expect(_valid('Nguyen123', AppFormValidators.fullName), isFalse);
    });
  });

  testWidgets('name field strips digits while typing', (tester) async {
    final form = FormGroup({'fullName': FormControl<String>()});
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: ReactiveForm(
              formGroup: form,
              child: AppFormField(
                form: form,
                formControlName: 'fullName',
                type: AppFormFieldType.fullName,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.enterText(find.byType(EditableText), '12ab3');
    await tester.pump();
    final value = form.control('fullName').value as String;
    expect(value.contains(RegExp(r'\d')), isFalse);
  });

  testWidgets('phone over-length shows the cap message and clears', (
    tester,
  ) async {
    final form = FormGroup({'phone': FormControl<String>()});
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: ReactiveForm(
              formGroup: form,
              child: AppFormField(
                form: form,
                formControlName: 'phone',
                type: AppFormFieldType.phone,
              ),
            ),
          ),
        ),
      ),
    );
    // Type digit by digit (like a real user) so the formatter sees the
    // previous value and caps at 10 local digits.
    const typed = '09123456789';
    for (var i = 1; i <= typed.length; i++) {
      await tester.enterText(find.byType(EditableText), typed.substring(0, i));
      await tester.pump();
    }
    // Capped at 10 local digits, with the message.
    expect(form.control('phone').value, '0912345678');
    expect(find.text('Nhập tối đa 10 chữ số'), findsOneWidget);

    await tester.enterText(find.byType(EditableText), '091234567');
    await tester.pump();
    expect(find.text('Nhập tối đa 10 chữ số'), findsNothing);
  });

  testWidgets('inputs render without errors', (tester) async {
    final form = FormGroup({
      'phone': FormControl<String>(),
      'password': FormControl<String>(),
      'email': FormControl<String>(),
      'fullName': FormControl<String>(),
      'gender': FormControl<String>(),
    });

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: ReactiveForm(
              formGroup: form,
              child: Column(
                children: [
                  AppFormField(
                    form: form,
                    formControlName: 'phone',
                    type: AppFormFieldType.phone,
                  ),
                  AppPasswordField(
                    form: form,
                    formControlName: 'password',
                    obscureText: true,
                    onToggleVisibility: () {},
                  ),
                  AppFormField(
                    form: form,
                    formControlName: 'email',
                    type: AppFormFieldType.email,
                  ),
                  AppFormField(
                    form: form,
                    formControlName: 'fullName',
                    type: AppFormFieldType.fullName,
                  ),
                  ReactiveAppDropdown(
                    formControlName: 'gender',
                    label: 'Giới tính',
                    items: const [
                      DropdownMenuItem(value: 'MALE', child: Text('Nam')),
                      DropdownMenuItem(value: 'FEMALE', child: Text('Nữ')),
                      DropdownMenuItem(value: 'OTHER', child: Text('Khác')),
                    ],
                  ),                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    // phone / password / email / fullName are editable; gender is a dropdown.
    expect(find.byType(EditableText), findsNWidgets(4));
  });

  testWidgets('a custom prefixIcon widget (e.g. SVG) is rendered', (
    tester,
  ) async {
    final form = FormGroup({'phone': FormControl<String>()});
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: ReactiveForm(
              formGroup: form,
              child: AppFormField(
                form: form,
                formControlName: 'phone',
                type: AppFormFieldType.phone,
                prefixIcon: const Icon(Icons.phone, key: Key('custom-prefix')),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byKey(const Key('custom-prefix')), findsOneWidget);
  });
}
