import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../atoms/app_button.dart';
import '../molecules/app_glass_card.dart';
import '../tokens/design/app_tokens.dart';
import '../widgets/input/app_form_field.dart';
import '../widgets/input/app_password_field.dart';

/// Username + password card, built on the reactive input kit so every app
/// shares one form stack. UI only: the app submits in [onSubmit] (e.g. to
/// `LoginBloc`) and adds its own links via [belowPassword] / [footer].
class AppLoginForm extends StatefulWidget {
  const AppLoginForm({
    super.key,
    required this.onSubmit,
    this.isSubmitting = false,
    this.errorText,
    this.logo,
    this.title = 'Đăng nhập',
    this.usernameLabel = 'Số điện thoại',
    this.usernameHint = 'Nhập số điện thoại',
    this.submitLabel = 'Đăng nhập',
    this.usernameKeyboardType = TextInputType.phone,
    this.usernameValidator,
    this.passwordValidator,
    this.belowPassword,
    this.footer,
    this.glass = false,
  });

  /// Called with the trimmed username once both fields validate.
  final void Function(String username, String password) onSubmit;
  final bool isSubmitting;

  /// Error of the last attempt (wrong password, locked…), shown above the button.
  final String? errorText;
  final Widget? logo;
  final String title;
  final String usernameLabel;
  final String? usernameHint;
  final String submitLabel;
  final TextInputType usernameKeyboardType;

  /// Plain `TextFormField`-style validators, applied to the reactive controls.
  final FormFieldValidator<String>? usernameValidator;
  final FormFieldValidator<String>? passwordValidator;

  /// E.g. a "Forgot password" link.
  final Widget? belowPassword;

  /// E.g. "No account? Register".
  final Widget? footer;

  /// Renders the card as frosted glass over a background image instead of an
  /// opaque surface (see [AppGlassCard]).
  final bool glass;

  @override
  State<AppLoginForm> createState() => _AppLoginFormState();
}

/// Wraps a plain validator's message so it can live on a reactive control.
const _externalErrorKey = '_external';

class _AppLoginFormState extends State<AppLoginForm> {
  late final FormGroup _form = FormGroup({
    'phone': FormControl<String>(
      validators: [?_adapt(widget.usernameValidator)],
    ),
    'password': FormControl<String>(
      validators: [?_adapt(widget.passwordValidator)],
    ),
  });
  bool _obscurePassword = true;

  static Validator<dynamic>? _adapt(FormFieldValidator<String>? validate) {
    if (validate == null) return null;
    return Validators.delegate((control) {
      final message = validate(control.value as String?);
      return message == null ? null : {_externalErrorKey: message};
    });
  }

  static final Map<String, ValidationMessageFunction> _externalMessages = {
    _externalErrorKey: (error) => error as String,
  };

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _submit() {
    if (widget.isSubmitting) return;
    if (!_form.valid) {
      _form.markAllAsTouched();
      return;
    }
    final phone = (_form.control('phone').value as String? ?? '').trim();
    final password = _form.control('password').value as String? ?? '';
    widget.onSubmit(phone, password);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final form = ReactiveForm(
      formGroup: _form,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: t.space.md,
          children: [
            if (widget.logo case final logo?)
              Align(alignment: Alignment.centerLeft, child: logo),
            Text(
              widget.title,
              style: t.text.heading.copyWith(color: t.color.textPrimary),
            ),
            AppFormField(
              form: _form,
              formControlName: 'phone',
              type: AppFormFieldType.phone,
              label: widget.usernameLabel,
              hintText: widget.usernameHint,
              icon: Icons.person_outline,
              keyboardType: widget.usernameKeyboardType,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.username],
              validationMessages: _externalMessages,
            ),
            AppPasswordField(
              form: _form,
              formControlName: 'password',
              obscureText: _obscurePassword,
              onToggleVisibility: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onSubmitted: (_) => _submit(),
              validationMessages: _externalMessages,
            ),
            ?widget.belowPassword,
            if (widget.errorText case final error? when error.isNotEmpty)
              Text(
                error,
                style: t.text.bodySmall.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            AppButton(
              label: widget.submitLabel,
              onPressed: _submit,
              isLoading: widget.isSubmitting,
              expanded: true,
              size: AppButtonSize.large,
            ),
            ?widget.footer,
          ],
        ),
      ),
    );
    if (widget.glass) {
      return AppGlassCard(padding: EdgeInsets.all(t.space.lg), child: form);
    }
    return Container(
      padding: EdgeInsets.all(t.space.lg),
      decoration: BoxDecoration(
        color: t.color.surfaceDefault,
        borderRadius: BorderRadius.circular(t.radius.xl),
        boxShadow: t.shadow(2),
      ),
      child: form,
    );
  }
}
