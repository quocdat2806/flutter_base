import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../tokens/design/app_tokens.dart';
import 'app_field_shell.dart';
import 'input_decoration.dart';

/// Reactive text field: wraps a [ReactiveTextField] in [AppFieldShell] with the
/// [InputDecorationApp] box. Error rule is single — [externalErrorText] wins
/// over the validator's error, otherwise the validator's message is shown.
///
/// Generic `T` is for typed controls (e.g. `DateTime` with a value accessor);
/// the common case is `T = String`.
class ReactiveAppTextField<T> extends ReactiveFormField<T, dynamic> {
  ReactiveAppTextField({
    super.key,
    super.formControlName,
    super.formControl,
    String? label,
    Widget? labelTrailing,
    bool isRequired = true,
    String? hintText,
    IconData? icon,
    Widget? prefixIcon,
    Widget? suffixIcon,
    String? externalErrorText,
    TextInputType? keyboardType,
    TextInputAction textInputAction = TextInputAction.next,
    TextCapitalization textCapitalization = TextCapitalization.none,
    bool autocorrect = true,
    bool enableSuggestions = true,
    List<TextInputFormatter>? inputFormatters,
    bool obscureText = false,
    bool readOnly = false,
    bool autofocus = false,
    int? maxLines = 1,
    int? maxLength,
    Iterable<String>? autofillHints,
    ControlValueAccessor<T, String>? valueAccessor,
    FocusNode? focusNode,
    ReactiveFormFieldCallback<T>? onTap,
    ReactiveFormFieldCallback<T>? onChanged,
    ReactiveFormFieldCallback<T>? onSubmitted,
    super.showErrors,
    super.validationMessages,
  }) : assert(
         (formControlName != null && formControl == null) ||
             (formControlName == null && formControl != null),
         'Provide either formControlName or formControl, but not both.',
       ),
       super(
         builder: (field) {
           final errorText = field.errorText ?? externalErrorText;
           final hasError = errorText != null;
           return AppFieldShell(
             label: label,
             isRequired: isRequired,
             labelTrailing: labelTrailing,
             errorText: errorText,
             child: ReactiveTextField<T>(
               formControlName: formControlName,
               formControl: formControl,
               valueAccessor: valueAccessor,
               focusNode: focusNode,
               keyboardType: keyboardType,
               textInputAction: textInputAction,
               textCapitalization: textCapitalization,
               autocorrect: autocorrect,
               enableSuggestions: enableSuggestions,
               inputFormatters: inputFormatters,
               obscureText: obscureText,
               readOnly: readOnly,
               autofocus: autofocus,
               maxLines: maxLines,
               maxLength: maxLength,
               autofillHints: autofillHints,
               onTap: onTap,
               onChanged: onChanged,
               onSubmitted: onSubmitted,
               style: field.context.tokens.text.bodySmall.copyWith(
                 color: field.context.tokens.color.textPrimary,
               ),
               showErrors: (_) => false,
               buildCounter:
                   (_, {required currentLength, required isFocused, maxLength}) =>
                       null,
               decoration: InputDecorationApp.inputDecoration(
                 field.context,
                 hintText: hintText ?? '',
                 icon: icon,
                 prefixIcon: prefixIcon,
                 suffixIcon: suffixIcon,
                 isError: hasError,
               ),
             ),
           );
         },
       );
}
