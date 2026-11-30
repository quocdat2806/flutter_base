import 'package:flutter/material.dart';

import 'generated/token_data.dart';

part 'generated/token_typography_accessors.dart';

/// Mobile text styles in logical pixels; Text applies the OS TextScaler.
/// Height is the source line-height/font-size ratio. No ScreenUtil is needed.
class TokenTypography with _TokenTypographyAccessors {
  const TokenTypography();

  static const fontFamily = tokenFontFamily;

  @override
  TextStyle token(String key) {
    final value = tokenMobileTextStyles[key];
    if (value == null) {
      throw ArgumentError.value(key, 'key', 'Unknown mobile text style');
    }
    return value;
  }

  /// Closest mobile roles for Material widgets. No desktop sizes are imported.
  TextTheme get material => TextTheme(
    displayLarge: heading,
    displayMedium: heading,
    displaySmall: heading,
    headlineLarge: heading,
    headlineMedium: heading,
    headlineSmall: heading,
    titleLarge: title,
    titleMedium: labelEmphasis,
    titleSmall: bodySmallEmphasis,
    bodyLarge: body,
    bodyMedium: bodySmall,
    bodySmall: caption,
    labelLarge: label,
    labelMedium: bodySmallEmphasis,
    labelSmall: caption,
  );
}
