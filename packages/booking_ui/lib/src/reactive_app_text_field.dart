import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_kit/ui_kit.dart';

/// Text field bound to a reactive form control: [AppFieldLabel] above, the
/// themed input, and the validation error below once the control is touched.
// shortcut: lives here while only booking forms use it; move to a shared
// forms package when another feature (auth, profile) needs it.
class ReactiveAppTextField<T> extends StatelessWidget {
  const ReactiveAppTextField({
    required this.formControlName,
    this.label,
    this.hint,
    this.icon,
    this.isRequired = true,
    this.readOnly = false,
    this.keyboardType,
    this.inputFormatters,
    this.validationMessages,
    super.key,
  });

  final String formControlName;
  final String? label;
  final String? hint;
  final IconData? icon;
  final bool isRequired;
  final bool readOnly;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final Map<String, ValidationMessageFunction>? validationMessages;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final field = ReactiveTextField<T>(
      formControlName: formControlName,
      readOnly: readOnly,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validationMessages: validationMessages,
      style: t.text.bodySmall.copyWith(color: t.color.textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: icon == null ? null : Icon(icon),
      ),
    );
    if (label == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppFieldLabel(label!, isRequired: isRequired),
        SizedBox(height: t.space(37)),
        field,
      ],
    );
  }
}
