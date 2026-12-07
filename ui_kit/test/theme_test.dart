import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

double _luminance(Color c) {
  double channel(double v) =>
      v <= 0.03928 ? v / 12.92 : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
  return 0.2126 * channel(c.r) + 0.7152 * channel(c.g) + 0.0722 * channel(c.b);
}

/// WCAG 2.x contrast ratio between two opaque colors.
double _contrast(Color a, Color b) {
  final la = _luminance(a);
  final lb = _luminance(b);
  final hi = math.max(la, lb);
  final lo = math.min(la, lb);
  return (hi + 0.05) / (lo + 0.05);
}

TokenColors _colors(ThemeData theme) => theme.extension<AppTokens>()!.color;

void main() {
  final themes = {'light': AppTheme.light(), 'dark': AppTheme.dark()};

  themes.forEach((name, theme) {
    group('$name theme contrast', () {
      final c = _colors(theme);

      void expectAtLeast(Color fg, Color bg, double min, String label) {
        final ratio = _contrast(fg, bg);
        expect(
          ratio,
          greaterThanOrEqualTo(min),
          reason: '$label contrast ${ratio.toStringAsFixed(2)} < $min',
        );
      }

      test('body text on surface meets WCAG AA', () {
        expectAtLeast(c.textPrimary, c.surfaceDefault, 4.5, 'textPrimary');
        expectAtLeast(c.textSecondary, c.surfaceDefault, 4.5, 'textSecondary');
        expectAtLeast(c.textTertiary, c.surfaceDefault, 4.5, 'textTertiary');
        expectAtLeast(c.textError, c.surfaceDefault, 4.5, 'textError');
      });

      test('on-color over solid brand/warning meets WCAG AA', () {
        expectAtLeast(
          c.textOnColor,
          c.interactivePrimary,
          4.5,
          'textOnColor/interactivePrimary',
        );
        expectAtLeast(
          c.textOnWarning,
          c.feedbackWarningStrong,
          4.5,
          'textOnWarning',
        );
      });

      test('onPrimaryContainer keeps at least AA-large', () {
        expectAtLeast(
          c.textBrand,
          c.interactivePrimaryTonalBg,
          3.0,
          'textBrand/tonal',
        );
      });
    });
  });

  group('AppTheme wiring', () {
    test('exposes AppTokens and AppSemanticColors extensions', () {
      for (final theme in themes.values) {
        expect(theme.extension<AppTokens>(), isNotNull);
        expect(theme.extension<AppSemanticColors>(), isNotNull);
        expect(theme.useMaterial3, isTrue);
      }
    });

    test('brightness is set from the requested theme', () {
      expect(themes['light']!.brightness, Brightness.light);
      expect(themes['dark']!.brightness, Brightness.dark);
    });

    test('component themes are configured from tokens', () {
      final theme = themes['light']!;
      expect(theme.inputDecorationTheme.filled, isTrue);
      expect(theme.checkboxTheme.fillColor, isNotNull);
      expect(theme.radioTheme.fillColor, isNotNull);
      expect(theme.switchTheme.thumbColor, isNotNull);
      expect(theme.chipTheme.backgroundColor, isNotNull);
      expect(theme.listTileTheme.titleTextStyle, isNotNull);
      expect(theme.cardTheme.shape, isNotNull);
      expect(theme.dividerTheme.color, isNotNull);
      expect(theme.progressIndicatorTheme.color, isNotNull);
      expect(theme.tooltipTheme.decoration, isNotNull);
      expect(theme.popupMenuTheme.color, isNotNull);
      expect(theme.navigationBarTheme.labelTextStyle, isNotNull);
      expect(theme.floatingActionButtonTheme.backgroundColor, isNotNull);
      expect(theme.segmentedButtonTheme.style, isNotNull);
      expect(theme.textSelectionTheme.cursorColor, isNotNull);
    });
  });
}
