import 'package:flutter/material.dart';

import '../../tokens/design/app_tokens.dart';

/// Shared `InputDecoration` (Figma "Textinput"): white fill, `input/border-*`
/// border, radius 8, body text 14, 20px icon, min height 48 for touch.
class InputDecorationApp {
  InputDecorationApp._();

  static InputDecoration inputDecoration(
    BuildContext context, {
    required String hintText,
    IconData? icon,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool enabled = true,
    bool isError = false,
  }) {
    final t = context.tokens;
    final c = t.color;
    final radius = BorderRadius.circular(t.radius.md);
    OutlineInputBorder outline(Color color, {double width = 1}) =>
        OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: color, width: width),
        );

    // A custom widget (e.g. an SVG via `AppSvgIcon`) wins over [icon].
    final Widget? leading = prefixIcon ??
        (icon == null
            ? null
            : Icon(icon, size: t.space(150), color: c.inputIcon));

    final defaultBorder = outline(
      isError ? c.inputBorderError : c.inputBorderDefault,
    );

    return InputDecoration(
      hintText: hintText,
      hintStyle: t.text.bodySmall.copyWith(color: c.inputPlaceholder),
      enabled: enabled,
      isDense: true,
      filled: true,
      fillColor: enabled ? c.inputBg : c.inputBgDisabled,
      constraints: const BoxConstraints(minHeight: 48),
      border: defaultBorder,
      disabledBorder: outline(c.inputBorderDisabled),
      prefixIcon: leading == null
          ? null
          : Padding(
              padding: EdgeInsets.only(left: t.space.md, right: t.space(75)),
              child: leading,
            ),
      prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      suffixIcon: suffixIcon == null
          ? null
          : Padding(
              padding: EdgeInsets.only(right: t.space.xs),
              child: suffixIcon,
            ),
      suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      enabledBorder: defaultBorder,
      focusedBorder: outline(
        isError ? c.inputBorderError : c.inputBorderFocus,
        width: 2,
      ),
      errorBorder: outline(c.inputBorderError),
      focusedErrorBorder: outline(c.inputBorderError),
      errorStyle: t.text.caption.copyWith(color: c.inputHelperError),
      contentPadding: EdgeInsets.symmetric(
        horizontal: t.space(75),
        vertical: t.space(75),
      ),
    );
  }
}
