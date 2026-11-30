import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../atoms/app_button.dart';
import '../atoms/app_text_field.dart';
import '../tokens/design/app_tokens.dart';

/// Username + password card. UI only: the app validates through
/// [usernameValidator] / [passwordValidator], submits in [onSubmit] (e.g. to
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
    this.usernameHint,
    this.passwordLabel = 'Mật khẩu',
    this.submitLabel = 'Đăng nhập',
    this.usernameKeyboardType = TextInputType.phone,
    this.usernameValidator,
    this.passwordValidator,
    this.belowPassword,
    this.footer,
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
  final String passwordLabel;
  final String submitLabel;
  final TextInputType usernameKeyboardType;
  final FormFieldValidator<String>? usernameValidator;
  final FormFieldValidator<String>? passwordValidator;

  /// E.g. a "Forgot password" link.
  final Widget? belowPassword;

  /// E.g. "No account? Register".
  final Widget? footer;

  @override
  State<AppLoginForm> createState() => _AppLoginFormState();
}

class _AppLoginFormState extends State<AppLoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (widget.isSubmitting || !_formKey.currentState!.validate()) return;
    widget.onSubmit(_username.text.trim(), _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      padding: EdgeInsets.all(t.space.lg),
      decoration: BoxDecoration(
        color: t.color.surfaceDefault,
        borderRadius: BorderRadius.circular(t.radius.xl),
        boxShadow: t.shadow(2),
      ),
      child: Form(
        key: _formKey,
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
              AppTextField(
                controller: _username,
                label: widget.usernameLabel,
                hint: widget.usernameHint,
                prefixIcon: Icons.person_outline,
                keyboardType: widget.usernameKeyboardType,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.username],
                inputFormatters: [
                  if (widget.usernameKeyboardType == TextInputType.phone)
                    FilteringTextInputFormatter.allow(RegExp(r'[\d+ ]')),
                ],
                validator: widget.usernameValidator,
                enabled: !widget.isSubmitting,
              ),
              AppTextField(
                controller: _password,
                label: widget.passwordLabel,
                prefixIcon: Icons.lock_outline,
                obscureText: true,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                validator: widget.passwordValidator,
                enabled: !widget.isSubmitting,
                onSubmitted: (_) => _submit(),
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
      ),
    );
  }
}
