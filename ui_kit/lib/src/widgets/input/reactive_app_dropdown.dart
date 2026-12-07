import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../assets/app_assets.dart';
import '../../atoms/app_svg_icon.dart';
import '../../tokens/design/app_tokens.dart';
import 'app_field_shell.dart';
import 'input_decoration.dart';

/// Reactive dropdown that uses the [InputDecorationApp] style.
class ReactiveAppDropdown extends StatefulWidget {
  const ReactiveAppDropdown({
    required this.formControlName,
    required this.items,
    super.key,
    this.label,
    this.hintText,
    this.icon,
    this.prefixIcon,
    this.isRequired = true,
    this.clearable = false,
    this.enabled = true,
    this.validationMessages,
    this.labelSpacing,
  });

  final String formControlName;
  final List<DropdownMenuItem<String>> items;
  final String? label;
  final String? hintText;
  final IconData? icon;

  /// Custom leading widget (e.g. an SVG `AppSvgIcon`); overrides [icon].
  final Widget? prefixIcon;
  final bool isRequired;
  final bool clearable;
  final bool enabled;
  final Map<String, ValidationMessageFunction>? validationMessages;
  final double? labelSpacing;

  @override
  State<ReactiveAppDropdown> createState() => _ReactiveAppDropdownState();
}

const double _denseExtra = 2;

class _DenseText extends StatelessWidget {
  const _DenseText({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      Align(alignment: const AlignmentDirectional(-1, -2 / 3), child: child);
}

class _ReactiveAppDropdownState extends State<ReactiveAppDropdown> {
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _openMenu() {
    final fieldContext = _focusNode.context;
    if (fieldContext == null) return;
    Actions.maybeInvoke(fieldContext, const ButtonActivateIntent());
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final style = t.text.bodySmall.copyWith(color: t.color.textPrimary);
    final field = ReactiveValueListenableBuilder<String>(
      formControlName: widget.formControlName,
      builder: (context, control, child) {
        final hasValue = control.value != null && control.value!.isNotEmpty;
        return ReactiveDropdownField<String>(
          formControlName: widget.formControlName,
          isExpanded: true,
          focusNode: _focusNode,
          style: style,
          hint: _DenseText(child: Text(widget.hintText ?? '')),
          selectedItemBuilder: (context) =>
              [for (final item in widget.items) _DenseText(child: item.child)],
          decoration: InputDecorationApp.inputDecoration(
            context,
            hintText: widget.hintText ?? '',
            icon: widget.icon,
            prefixIcon: widget.prefixIcon,
            enabled: widget.enabled,
            suffixIcon: widget.clearable && hasValue
                ? GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => control.value = null,
                    child: SizedBox.square(
                      dimension: t.space(400),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: AppSvgIcon(
                          AppSvgs.close,
                          size: 16,
                          color: t.color.inputIcon,
                        ),
                      ),
                    ),
                  )
                : AppSvgIcon(
                    AppSvgs.arrowDown,
                    size: 16,
                    color: t.color.inputIcon,
                  ),
          ).copyWith(
            contentPadding: EdgeInsets.symmetric(
              horizontal: t.space(75),
              vertical: t.space(75) - _denseExtra / 2,
            ),
          ),
          items: widget.items,
          validationMessages: widget.validationMessages ?? const {},
        );
      },
    );

    final labelText = widget.label;
    if (labelText == null) return field;

    return AppFieldShell(
      label: labelText,
      isRequired: widget.isRequired,
      labelSpacing: widget.labelSpacing,
      onLabelTap: widget.enabled ? _openMenu : null,
      child: field,
    );
  }
}
