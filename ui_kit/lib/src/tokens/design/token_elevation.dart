import 'package:flutter/material.dart';

import 'generated/token_data.dart';

/// Source shadows in logical pixels. Zero is the Figma border effect.
/// Flutter has no inset BoxShadow: apply insetBorder(level) separately.
@immutable
class TokenElevation {
  const TokenElevation._(this._levels, this._insetBorders);

  final Map<int, List<BoxShadow>> _levels;
  final Map<int, BorderSide> _insetBorders;

  static const light = TokenElevation._(
    tokenLightShadows,
    tokenLightInsetBorders,
  );
  static const dark = TokenElevation._(tokenDarkShadows, tokenDarkInsetBorders);

  List<BoxShadow> call(int level) {
    final value = _levels[level];
    if (value == null) {
      throw ArgumentError.value(
        level,
        'level',
        'Expected elevation 0 through 5',
      );
    }
    return value;
  }

  /// Approximation of the Figma inset highlight with a Flutter border.
  BorderSide insetBorder(int level) {
    final value = _insetBorders[level];
    if (value == null) {
      throw ArgumentError.value(
        level,
        'level',
        'Expected elevation 0 through 5',
      );
    }
    return value;
  }

  TokenElevation lerp(TokenElevation other, double t) {
    if (t == 0) return this;
    if (t == 1) return other;
    return TokenElevation._(
      Map.unmodifiable({
        for (final level in _levels.keys)
          level: List<BoxShadow>.unmodifiable(
            BoxShadow.lerpList(call(level), other(level), t)!,
          ),
      }),
      Map.unmodifiable({
        for (final level in _insetBorders.keys)
          level: BorderSide.lerp(
            insetBorder(level),
            other.insetBorder(level),
            t,
          ),
      }),
    );
  }
}
