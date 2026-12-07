import 'dart:async';

import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../assets/app_assets.dart';
import '../../atoms/app_svg_icon.dart';
import '../../tokens/design/app_tokens.dart';
import 'app_input_formatters.dart';
import 'exceeded_field_state.dart';
import 'reactive_app_text_field.dart';
import '../keyboard/in_app_keyboard.dart';

/// Password field with an eye toggle and an ASCII-only formatter. Label, hint
/// and required message are fixed (they do not change between apps); a confirm
/// field ([isConfirm]) uses the "re-enter" wording automatically.
class AppPasswordField extends StatefulWidget {
  const AppPasswordField({
    required this.form,
    required this.formControlName,
    required this.obscureText,
    required this.onToggleVisibility,
    this.isConfirm = false,
    this.matchControlName,
    this.validateOnChange = true,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
    this.focusNode,
    this.autofillHints,
    this.maxLength = 15,
    this.patternMessage,
    this.externalErrorText,
    this.validationMessages,
    super.key,
  });

  final FormGroup form;
  final String formControlName;
  final bool obscureText;
  final VoidCallback onToggleVisibility;

  /// Confirm field: different wording and a "must match" check on
  /// [matchControlName].
  final bool isConfirm;
  final String? matchControlName;
  final bool validateOnChange;
  final TextInputAction textInputAction;
  final ReactiveFormFieldCallback<String>? onSubmitted;
  final FocusNode? focusNode;
  final Iterable<String>? autofillHints;
  final int maxLength;

  /// App password policy message; leave null for the default.
  final String? patternMessage;
  final String? externalErrorText;
  final Map<String, ValidationMessageFunction>? validationMessages;

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField>
    with ExceededFieldState<AppPasswordField> {
  StreamSubscription<dynamic>? _valueSubscription;
  StreamSubscription<dynamic>? _matchSubscription;
  bool _nonAsciiRejected = false;

  AbstractControl<dynamic> get _control =>
      widget.form.control(widget.formControlName);

  String get _label => widget.isConfirm ? 'Nhập lại mật khẩu' : 'Mật khẩu';
  String get _hint => widget.isConfirm ? 'Nhập lại mật khẩu' : 'Nhập mật khẩu';
  String get _requiredMessage =>
      widget.isConfirm ? 'Vui lòng nhập lại mật khẩu' : 'Vui lòng nhập mật khẩu';

  @override
  void initState() {
    super.initState();
    initExceeded(
      focusNode: widget.focusNode,
      onBlur: () => _setNonAsciiRejected(false),
    );
    fieldFocusNode.addListener(_onFocusForKeyboard);
    _valueSubscription = _control.valueChanges.listen(_onValueChanged);
    _subscribeToMatchingPassword();
  }

  /// iOS: show/hide the app keyboard (the system one is disabled for this
  /// field to avoid the Telex input method mangling passwords).
  void _onFocusForKeyboard() {
    if (!InAppKeyboard.active) return;
    if (fieldFocusNode.hasFocus) {
      InAppKeyboard.show(fieldFocusNode);
    } else {
      InAppKeyboard.hide(fieldFocusNode);
    }
  }

  @override
  void didUpdateWidget(covariant AppPasswordField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.form != widget.form ||
        oldWidget.matchControlName != widget.matchControlName ||
        oldWidget.isConfirm != widget.isConfirm) {
      _subscribeToMatchingPassword();
    }
  }

  void _subscribeToMatchingPassword() {
    unawaited(_matchSubscription?.cancel());
    _matchSubscription = null;
    final matchControlName = widget.matchControlName;
    if (widget.isConfirm && matchControlName != null) {
      _matchSubscription = widget.form
          .control(matchControlName)
          .valueChanges
          .listen((_) {
            if (mounted && widget.validateOnChange) setState(() {});
          });
    }
  }

  void _onValueChanged(dynamic value) {
    if (((value as String?)?.length ?? 0) < widget.maxLength) {
      setExceeded(false);
    }
  }

  void _setNonAsciiRejected(bool value) {
    if (_nonAsciiRejected == value) return;
    if (!mounted) {
      _nonAsciiRejected = value;
      return;
    }
    setState(() => _nonAsciiRejected = value);
  }

  @override
  void dispose() {
    unawaited(_valueSubscription?.cancel());
    unawaited(_matchSubscription?.cancel());
    fieldFocusNode.removeListener(_onFocusForKeyboard);
    InAppKeyboard.hide(fieldFocusNode);
    disposeExceeded();
    super.dispose();
  }

  bool _showErrors(AbstractControl<dynamic> control) {
    if (!control.invalid) return false;
    if (widget.validateOnChange) return control.dirty || control.touched;
    if (widget.isConfirm) {
      if (control.hasError(ValidationMessage.required)) {
        return control.touched;
      }
      if (control.hasError(ValidationMessage.mustMatch)) {
        final value = control.value as String?;
        return control.dirty && value != null && value.isNotEmpty;
      }
    }
    return control.touched;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final invalid = widget.patternMessage ?? 'Mật khẩu không hợp lệ';

    return ReactiveAppTextField<String>(
      formControlName: widget.formControlName,
      label: _label,
      isRequired: true,
      hintText: _hint,
      icon: Icons.lock_outline,
      focusNode: fieldFocusNode,
      obscureText: widget.obscureText,
      // iOS: the app keyboard replaces the system one (Telex composes `aA` ⇒
      // `â`). Android keeps the system keyboard.
      keyboardType: InAppKeyboard.active
          ? TextInputType.none
          : TextInputType.visiblePassword,
      textCapitalization: TextCapitalization.none,
      autocorrect: false,
      enableSuggestions: false,
      textInputAction: widget.textInputAction,
      onSubmitted: widget.onSubmitted,
      autofillHints: widget.autofillHints,
      externalErrorText: _nonAsciiRejected
          ? 'Tắt bộ gõ tiếng Việt khi nhập mật khẩu'
          : (exceeded
                ? 'Mật khẩu tối đa ${widget.maxLength} ký tự'
                : widget.externalErrorText),
      inputFormatters: [
        AsciiPasswordInputFormatter(onVietnameseFolded: _setNonAsciiRejected),
        MaxLengthNotifierFormatter(
          maxLength: widget.maxLength,
          onExceeded: () => setExceeded(true),
          onNormal: () {},
        ),
      ],
      showErrors: _showErrors,
      suffixIcon: InkWell(
        onTap: widget.onToggleVisibility,
        customBorder: const CircleBorder(),
        child: SizedBox.square(
          dimension: t.space(400),
          child: Center(
            child: AppSvgIcon(
              widget.obscureText ? AppSvgs.eyeClose : AppSvgs.eyeOpen,
              size: 20,
              color: t.color.inputIcon,
            ),
          ),
        ),
      ),
      validationMessages: {
        ValidationMessage.required: (_) => _requiredMessage,
        'passwordWhitespace': (_) => invalid,
        ValidationMessage.minLength: (_) => invalid,
        ValidationMessage.maxLength: (_) => 'Mật khẩu tối đa ${widget.maxLength} ký tự',
        ValidationMessage.pattern: (_) => invalid,
        if (widget.isConfirm)
          ValidationMessage.mustMatch: (_) => 'Mật khẩu xác nhận không khớp',
        ...?widget.validationMessages,
      },
    );
  }
}
