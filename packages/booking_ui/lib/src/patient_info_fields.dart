import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_kit/ui_kit.dart';

import 'l10n/booking_localizations.dart';
import 'reactive_app_text_field.dart';

/// Read-only name and phone of the person examined, bound to the form
/// controls [fullNameControl] and [phoneControl].
class PatientInfoFields extends StatelessWidget {
  const PatientInfoFields({
    this.fullNameControl = 'fullName',
    this.phoneControl = 'phone',
    super.key,
  });

  final String fullNameControl;
  final String phoneControl;

  @override
  Widget build(BuildContext context) {
    final l10n = BookingLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ReactiveAppTextField<String>(
          formControlName: fullNameControl,
          label: l10n.fullNameLabel,
          hint: l10n.fullNameHint,
          icon: Icons.person_outline,
          readOnly: true,
          validationMessages: {
            ValidationMessage.required: (_) => l10n.fullNameRequired,
          },
        ),
        SizedBox(height: context.tokens.space.md),
        ReactiveAppTextField<String>(
          formControlName: phoneControl,
          label: l10n.phoneLabel,
          hint: l10n.phoneHint,
          icon: Icons.phone_outlined,
          readOnly: true,
          keyboardType: TextInputType.phone,
          validationMessages: {
            ValidationMessage.required: (_) => l10n.phoneRequired,
            ValidationMessage.pattern: (_) => l10n.phoneInvalid,
          },
        ),
      ],
    );
  }
}
