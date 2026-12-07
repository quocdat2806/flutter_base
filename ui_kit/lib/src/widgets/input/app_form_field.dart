import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:utils/utils.dart' show AppRegex, InputMessages;

import 'app_input_formatters.dart';
import 'exceeded_field_state.dart';
import 'reactive_app_text_field.dart';
import 'validators.dart';

/// What kind of text field [AppFormField] builds. The type decides the default
/// label, hint, icon, keyboard, formatters, validators, messages and the
/// "too long" message; every one of them can still be overridden per field.
enum AppFormFieldType { text, phone, email, fullName, cccd }

/// One text field for all common cases — pass the [type] and optional error
/// message overrides instead of a widget per field.
///
/// ```dart
/// AppFormField(form: form, formControlName: 'phone', type: AppFormFieldType.phone)
/// AppFormField(
///   form: form, formControlName: 'phone', type: AppFormFieldType.phone,
///   validationMessages: {'phoneNotRegistered': (_) => 'Chưa đăng ký'},
/// )
/// ```
///
/// The validators of [type] are applied to the control when it has none, so a
/// field validates itself by default.
class AppFormField extends StatefulWidget {
  const AppFormField({
    required this.form,
    required this.formControlName,
    super.key,
    this.type = AppFormFieldType.text,
    this.label,
    this.labelTrailing,
    this.isRequired = true,
    this.hintText,
    this.icon,
    this.prefixIcon,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.textCapitalization,
    this.autofillHints,
    this.maxLength,
    this.validators,
    this.validationMessages,
    this.focusNode,
    this.onSubmitted,
    this.onBlur,
    this.readOnly = false,
  });

  final FormGroup form;
  final String formControlName;
  final AppFormFieldType type;
  final String? label;
  final Widget? labelTrailing;
  final bool isRequired;
  final String? hintText;
  final IconData? icon;

  /// Custom leading widget (e.g. an SVG `AppSvgIcon`); overrides [icon].
  final Widget? prefixIcon;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final TextCapitalization? textCapitalization;
  final Iterable<String>? autofillHints;
  final int? maxLength;

  /// Overrides the [type] defaults.
  final List<Validator>? validators;
  final Map<String, ValidationMessageFunction>? validationMessages;
  final FocusNode? focusNode;
  final ReactiveFormFieldCallback<String>? onSubmitted;
  final void Function(FormControl<String> control)? onBlur;
  final bool readOnly;

  @override
  State<AppFormField> createState() => _AppFormFieldState();
}

/// Defaults per [AppFormFieldType].
class _Spec {
  const _Spec({
    required this.label,
    required this.hint,
    required this.icon,
    required this.keyboard,
    required this.caps,
    required this.maxLength,
    required this.validators,
    required this.messages,
  });

  final String label;
  final String hint;
  final IconData? icon;
  final TextInputType? keyboard;
  final TextCapitalization caps;
  final int? maxLength;
  final List<Validator> validators;
  final Map<String, ValidationMessageFunction> messages;

  static _Spec of(AppFormFieldType type) => switch (type) {
    AppFormFieldType.phone => _Spec(
      label: 'Số điện thoại',
      hint: 'Nhập số điện thoại',
      icon: Icons.phone_outlined,
      keyboard: TextInputType.phone,
      caps: TextCapitalization.none,
      maxLength: AppRegex.phoneMaxDigits,
      validators: AppFormValidators.phone,
      messages: AppFormMessages.phone,
    ),
    AppFormFieldType.email => _Spec(
      label: 'Email',
      hint: 'Nhập email',
      icon: Icons.email_outlined,
      keyboard: TextInputType.emailAddress,
      caps: TextCapitalization.none,
      maxLength: 254,
      validators: AppFormValidators.email,
      messages: AppFormMessages.email,
    ),
    AppFormFieldType.fullName => _Spec(
      label: 'Họ và tên',
      hint: 'Nhập họ và tên',
      icon: Icons.person_outline,
      keyboard: TextInputType.name,
      caps: TextCapitalization.words,
      maxLength: 100,
      validators: AppFormValidators.fullName,
      messages: AppFormMessages.fullName,
    ),
    AppFormFieldType.cccd => _Spec(
      label: 'Số CCCD',
      hint: 'Nhập số CCCD',
      icon: Icons.badge_outlined,
      keyboard: TextInputType.number,
      caps: TextCapitalization.none,
      maxLength: 12,
      validators: AppFormValidators.cccd,
      messages: AppFormMessages.cccd,
    ),
    AppFormFieldType.text => const _Spec(
      label: '',
      hint: '',
      icon: null,
      keyboard: null,
      caps: TextCapitalization.none,
      maxLength: null,
      validators: [],
      messages: {},
    ),
  };
}

class _AppFormFieldState extends State<AppFormField>
    with ExceededFieldState<AppFormField> {
  late final _Spec _spec = _Spec.of(widget.type);
  StreamSubscription<String?>? _valueSubscription;

  FormControl<String> get _control =>
      widget.form.control(widget.formControlName) as FormControl<String>;

  @override
  void initState() {
    super.initState();
    initExceeded(focusNode: widget.focusNode, onBlur: _onBlur);
    _valueSubscription = _control.valueChanges.listen(_onValueChanged);
    final validators = widget.validators ?? _spec.validators;
    if (validators.isNotEmpty && _control.validators.isEmpty) {
      _control.setValidators(validators);
    }
  }

  void _onBlur() {
    widget.onBlur?.call(_control);
    if (widget.type == AppFormFieldType.fullName) {
      final value = _control.value;
      if (value != null) {
        final trimmed = AppFormatter.capitalizeWords(
          value.trim().replaceAll(AppRegex.whitespace, ' '),
        );
        if (trimmed != value) _control.value = trimmed;
      }
    }
  }

  /// Mirrors vietlife: phone resets on its **digit count**, other fields on the
  /// text length. The phone cap is 10 for a local `0…` number and 11 for a
  /// `+…` international one (the `+` is not a digit).
  void _onValueChanged(String? value) {
    final base = widget.maxLength ?? _spec.maxLength;
    if (base == null) return;
    final isPhone = widget.type == AppFormFieldType.phone;
    final max = isPhone && !(value ?? '').startsWith('+') ? base - 1 : base;
    final count = isPhone
        ? (value ?? '').replaceAll(AppRegex.nonDigit, '').length
        : (value ?? '').length;
    if (count < max) setExceeded(false);
  }

  @override
  void dispose() {
    unawaited(_valueSubscription?.cancel());
    disposeExceeded();
    super.dispose();
  }

  List<TextInputFormatter> _formatters(
    VoidCallback onExceeded,
    VoidCallback onNormal,
    int? maxLength,
  ) => switch (widget.type) {
    AppFormFieldType.phone => [PhoneInputFormatter(onExceeded: onExceeded)],
    AppFormFieldType.email => [
      const NoLeadingSpaceFormatter(),
      FilteringTextInputFormatter.deny(RegExp(r'\s')),
      MaxLengthNotifierFormatter(
        maxLength: maxLength ?? 254,
        onExceeded: onExceeded,
        onNormal: onNormal,
      ),
    ],
    AppFormFieldType.fullName => [
      const FullNameInputFormatter(),
      const CapitalizeWordsFormatter(),
      MaxLengthNotifierFormatter(
        maxLength: maxLength ?? 100,
        onExceeded: onExceeded,
        onNormal: onNormal,
      ),
    ],
    AppFormFieldType.cccd => [
      FilteringTextInputFormatter.digitsOnly,
      MaxCccdLengthFormatter(
        maxLength: maxLength ?? 12,
        onExceeded: onExceeded,
        onNormal: onNormal,
      ),
    ],
    AppFormFieldType.text => const [],
  };

  String _exceededMessage(String value, int? max) => switch (widget.type) {
    AppFormFieldType.phone => value.startsWith('+')
        ? InputMessages.phoneMaxIntl
        : InputMessages.phoneMaxLocal,
    AppFormFieldType.email => 'Email tối đa ${max ?? 254} ký tự',
    AppFormFieldType.fullName => 'Họ tên tối đa ${max ?? 100} ký tự',
    AppFormFieldType.cccd => 'Số CCCD tối đa ${max ?? 12} số',
    AppFormFieldType.text => 'Tối đa ${max ?? 0} ký tự',
  };

  @override
  Widget build(BuildContext context) {
    final spec = _spec;
    final label = widget.label ?? spec.label;
    final maxLength = widget.maxLength ?? spec.maxLength;
    return ReactiveAppTextField<String>(
      formControlName: widget.formControlName,
      label: label.isEmpty ? null : label,
      labelTrailing: widget.labelTrailing,
      isRequired: widget.isRequired,
      hintText: widget.hintText ?? spec.hint,
      icon: widget.icon ?? spec.icon,
      prefixIcon: widget.prefixIcon,
      keyboardType: widget.keyboardType ?? spec.keyboard,
      textInputAction: widget.textInputAction,
      textCapitalization: widget.textCapitalization ?? spec.caps,
      autofillHints: widget.autofillHints,
      focusNode: fieldFocusNode,
      readOnly: widget.readOnly,
      onSubmitted: widget.onSubmitted,
      externalErrorText: exceeded
          ? _exceededMessage(_control.value ?? '', maxLength)
          : null,
      inputFormatters: _formatters(
        () => setExceeded(true),
        () {},
        maxLength,
      ),
      validationMessages: {
        ...spec.messages,
        ...?widget.validationMessages,
      },
    );
  }
}
