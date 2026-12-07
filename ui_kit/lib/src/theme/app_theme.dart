import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';

import '../tokens/app_colors.dart';
import '../tokens/design/app_tokens.dart';

/// Material theme built from the design tokens ([AppTokens]).
///
/// ```dart
/// MaterialApp(theme: AppTheme.light(), darkTheme: AppTheme.dark())
/// ```
///
/// Widgets read tokens with `context.tokens` (colors, spacing, radius, text,
/// shadows) or Material roles with `context.colors` / `context.textTheme`.
abstract final class AppTheme {
  /// Fixed logical pixels, independent of device width. Both platforms get 48.
  static const double minTouchTarget = 48;

  static ThemeData light() => build(Brightness.light);
  static ThemeData dark() => build(Brightness.dark);

  static ThemeData build(Brightness brightness) {
    final t = brightness == Brightness.dark ? AppTokens.dark : AppTokens.light;
    final c = t.color;
    final text = t.text;
    final inverse = brightness == Brightness.dark
        ? AppTokens.light.color
        : AppTokens.dark.color;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.interactivePrimary,
      onPrimary: c.textOnColor,
      primaryContainer: c.interactivePrimaryTonalBg,
      onPrimaryContainer: c.textBrand,
      secondary: c.interactiveNeutralFilled,
      onSecondary: c.textOnColor,
      secondaryContainer: c.interactiveNeutralTonalBg,
      onSecondaryContainer: c.textPrimary,
      // M3 has no warning/neutral roles: warning → `tertiary`, neutral →
      // `secondary`. Widgets that read those roles get those hues by design.
      tertiary: c.feedbackWarningStrong,
      onTertiary: c.textOnWarning,
      tertiaryContainer: c.feedbackWarningSubtle,
      onTertiaryContainer: c.feedbackWarningTitle,
      error: c.interactiveDanger,
      onError: c.textOnColor,
      errorContainer: c.feedbackDangerSubtle,
      onErrorContainer: c.feedbackDangerTitle,
      surface: c.surfaceDefault,
      onSurface: c.textPrimary,
      surfaceDim: c.surfaceDim,
      surfaceBright: c.surfaceDefault,
      surfaceContainerLowest: c.surfaceDefault,
      surfaceContainerLow: c.surfaceContainerLow,
      surfaceContainer: c.surfaceContainer,
      surfaceContainerHigh: c.surfaceContainerHigh,
      surfaceContainerHighest: c.surfaceContainerHighest,
      onSurfaceVariant: c.textSecondary,
      outline: c.borderStrong,
      outlineVariant: c.borderSubtle,
      shadow: c.surfaceScrim,
      scrim: c.surfaceScrim,
      inverseSurface: inverse.surfaceDefault,
      onInverseSurface: inverse.textPrimary,
      inversePrimary: inverse.interactivePrimary,
      surfaceTint: Colors.transparent,
    );
    OutlineInputBorder inputBorder(Color color, {double width = 1}) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(t.radius.md),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: TokenTypography.fontFamily,
      extensions: [t, AppSemanticColors.fromBrightness(brightness)],
      textTheme: text.material.apply(
        bodyColor: c.textPrimary,
        displayColor: c.textPrimary,
      ),
      scaffoldBackgroundColor: c.bgWarm,
      disabledColor: c.textDisabled,
      dividerColor: c.borderSubtle,
      focusColor: c.accentPrimary.withValues(alpha: 0.12),
      iconTheme: IconThemeData(color: c.iconPrimary),
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      appBarTheme: AppBarThemeData(
        backgroundColor: c.surfaceDefault,
        foregroundColor: c.textPrimary,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: text.title.copyWith(color: c.textPrimary),
        iconTheme: IconThemeData(color: c.iconPrimary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: _buttonStyle(t, _ButtonKind.filled),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: _buttonStyle(t, _ButtonKind.filled),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: _buttonStyle(t, _ButtonKind.outlined),
      ),
      textButtonTheme: TextButtonThemeData(
        style: _buttonStyle(t, _ButtonKind.ghost),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(
            Size.square(minTouchTarget),
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled)
                ? c.iconDisabled
                : c.iconPrimary,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? c.inputBgDisabled
              : c.inputBg,
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: t.space(75),
          vertical: t.space(75),
        ),
        // Resting inside an empty field the label reads as a placeholder;
        // once floated above the border it becomes the darker label.
        labelStyle: WidgetStateTextStyle.resolveWith(
          (states) => text.body.copyWith(
            color: states.contains(WidgetState.disabled)
                ? c.inputTextDisabled
                : c.inputPlaceholder,
          ),
        ),
        floatingLabelStyle: WidgetStateTextStyle.resolveWith(
          (states) => text.label.copyWith(
            color: states.contains(WidgetState.disabled)
                ? c.inputTextDisabled
                : states.contains(WidgetState.error)
                ? c.inputHelperError
                : c.inputLabel,
          ),
        ),
        hintStyle: WidgetStateTextStyle.resolveWith(
          (states) => text.bodySmall.copyWith(
            color: states.contains(WidgetState.disabled)
                ? c.inputTextDisabled
                : c.inputPlaceholder,
          ),
        ),
        helperStyle: text.caption.copyWith(color: c.textSecondary),
        errorStyle: text.caption.copyWith(color: c.inputHelperError),
        prefixIconColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? c.iconDisabled
              : c.inputIcon,
        ),
        suffixIconColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? c.iconDisabled
              : c.inputIcon,
        ),
        border: inputBorder(c.inputBorderDefault),
        enabledBorder: inputBorder(c.inputBorderDefault),
        focusedBorder: inputBorder(c.inputBorderFocus, width: 2),
        errorBorder: inputBorder(c.inputBorderError),
        focusedErrorBorder: inputBorder(c.inputBorderError, width: 2),
        disabledBorder: inputBorder(c.inputBorderDisabled),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.dialogBodyBg,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: text.title.copyWith(color: c.dialogTitle),
        contentTextStyle: text.bodySmall.copyWith(color: c.textSecondary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(t.radius.xl),
          side: BorderSide(color: c.dialogBorder),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surfaceOverlay,
        modalBackgroundColor: c.surfaceOverlay,
        surfaceTintColor: Colors.transparent,
        // Có `constraints` thì sheet nằm trong `Align` (rộng lỏng) ⇒ nội dung ngắn làm sheet co lại; ép full width.
        constraints: const BoxConstraints(minWidth: double.infinity),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.toastBgBrand,
        contentTextStyle: text.bodySmall.copyWith(color: c.toastText),
        actionTextColor: c.toastText,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: c.tabTextActive,
        unselectedLabelColor: c.tabTextDefault,
        // Figma Tabs-Row: Body-Emphasis 14/21 Medium cho cả tab đang chọn và chưa chọn.
        labelStyle: text.bodySmallEmphasis,
        unselectedLabelStyle: text.bodySmallEmphasis,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorColor: c.tabUnderlineIndicatorActive,
        dividerColor: c.tabUnderlineBorderBottom,
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: c.datepickerSurface,
        surfaceTintColor: Colors.transparent,
        // Pair the header text with its surface instead of Material 2's
        // default primary background, which makes dark text hard to read.
        headerBackgroundColor: c.datepickerSurface,
        headerForegroundColor: c.datepickerHeaderText,
        dayForegroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return c.datepickerTextOnAccent;
          }
          if (states.contains(WidgetState.disabled)) {
            return c.datepickerTextTertiary;
          }
          return c.datepickerTextDefault;
        }),
        dayBackgroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? c.datepickerAccent
              : Colors.transparent,
        ),
        todayForegroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? c.datepickerTextOnAccent
              : c.datepickerAccent,
        ),
        todayBackgroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? c.datepickerAccent
              : Colors.transparent,
        ),
        todayBorder: BorderSide(color: c.datepickerAccent),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return c.selectionDisabled;
          }
          if (states.contains(WidgetState.selected)) {
            return c.interactivePrimary;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStatePropertyAll(c.textOnColor),
        side: BorderSide(color: c.borderStrong, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(t.radius.sm),
        ),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return c.selectionDisabled;
          }
          if (states.contains(WidgetState.selected)) {
            return c.interactivePrimary;
          }
          return c.borderStrong;
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return c.iconDisabled;
          }
          if (states.contains(WidgetState.selected)) {
            return c.textOnColor;
          }
          return c.surfaceDefault;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return c.borderDisabled;
          }
          if (states.contains(WidgetState.selected)) {
            return c.interactivePrimary;
          }
          return c.borderStrong;
        }),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: c.surfaceContainer,
        selectedColor: c.interactivePrimaryTonalBg,
        side: BorderSide(color: c.borderSubtle),
        labelStyle: text.bodySmall.copyWith(color: c.textPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(t.radius.sm),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: t.space.sm,
          vertical: t.space.xxs,
        ),
      ),
      listTileTheme: ListTileThemeData(
        textColor: c.textPrimary,
        iconColor: c.iconPrimary,
        titleTextStyle: text.body.copyWith(color: c.textPrimary),
        subtitleTextStyle: text.bodySmall.copyWith(color: c.textSecondary),
        selectedColor: c.interactivePrimary,
        selectedTileColor: c.interactivePrimaryTonalBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(t.radius.md),
        ),
      ),
      cardTheme: CardThemeData(
        color: c.surfaceDefault,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(t.radius.lg),
        ),
        margin: EdgeInsets.all(t.space.sm),
      ),
      dividerTheme: DividerThemeData(
        color: c.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.interactivePrimary,
        linearTrackColor: c.borderSubtle,
        circularTrackColor: c.borderSubtle,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: scheme.inverseSurface,
          borderRadius: BorderRadius.circular(t.radius.sm),
        ),
        textStyle: text.bodySmall.copyWith(color: scheme.onInverseSurface),
        waitDuration: const Duration(milliseconds: 300),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: c.surfaceOverlay,
        surfaceTintColor: Colors.transparent,
        textStyle: text.body.copyWith(color: c.textPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(t.radius.md),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.surfaceDefault,
        indicatorColor: c.interactivePrimaryTonalBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => text.caption.copyWith(
            color: states.contains(WidgetState.selected)
                ? c.interactivePrimary
                : c.textSecondary,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? c.interactivePrimary
                : c.iconPrimary,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: c.interactivePrimary,
        foregroundColor: c.textOnColor,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(t.radius.lg),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          textStyle: WidgetStatePropertyAll(text.label),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? c.textOnColor
                : c.textPrimary,
          ),
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? c.interactivePrimary
                : c.surfaceDefault,
          ),
          side: WidgetStatePropertyAll(BorderSide(color: c.borderSubtle)),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.interactivePrimary,
        selectionColor: c.interactivePrimary.withValues(alpha: 0.3),
        selectionHandleColor: c.interactivePrimary,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
        },
      ),
    );
  }

  static ButtonStyle _buttonStyle(AppTokens t, _ButtonKind kind) {
    final c = t.color;
    Color background(Set<WidgetState> states) {
      if (states.contains(WidgetState.disabled)) {
        return switch (kind) {
          _ButtonKind.filled => c.buttonPrimaryFilledBgDisabled,
          _ButtonKind.outlined => c.buttonOutlinedBgDisabled,
          _ButtonKind.ghost => Colors.transparent,
        };
      }
      final pressed = states.contains(WidgetState.pressed);
      return switch (kind) {
        _ButtonKind.filled =>
          pressed ? c.buttonPrimaryFilledBgActive : c.buttonPrimaryFilledBg,
        _ButtonKind.outlined =>
          pressed ? c.buttonPrimaryOutlinedBgActive : c.buttonPrimaryOutlinedBg,
        _ButtonKind.ghost =>
          pressed ? c.buttonPrimaryGhostBgActive : Colors.transparent,
      };
    }

    Color foreground(Set<WidgetState> states) {
      if (states.contains(WidgetState.disabled)) {
        return switch (kind) {
          _ButtonKind.filled => c.buttonPrimaryFilledTextDisabled,
          _ButtonKind.outlined => c.buttonOutlinedTextDisabled,
          _ButtonKind.ghost => c.buttonGhostTextDisabled,
        };
      }
      return switch (kind) {
        _ButtonKind.filled => c.buttonPrimaryFilledText,
        _ButtonKind.outlined => c.buttonPrimaryOutlinedText,
        _ButtonKind.ghost => c.buttonPrimaryGhostText,
      };
    }

    return ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size.square(minTouchTarget)),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: t.space.md, vertical: t.space(75)),
      ),
      textStyle: WidgetStatePropertyAll(t.text.bodyEmphasis),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(t.radius.lg),
        ),
      ),
      backgroundColor: WidgetStateProperty.resolveWith(background),
      foregroundColor: WidgetStateProperty.resolveWith(foreground),
      elevation: const WidgetStatePropertyAll(0),
      // Pressed backgrounds already represent the Figma state. Preserve the
      // default focus/hover overlay for keyboard and pointer users.
      overlayColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.pressed) ? Colors.transparent : null,
      ),
      side: kind == _ButtonKind.outlined
          ? WidgetStateProperty.resolveWith(
              (states) => BorderSide(
                color: states.contains(WidgetState.disabled)
                    ? c.buttonOutlinedBorderDisabled
                    : c.buttonPrimaryOutlinedBorder,
              ),
            )
          : null,
      visualDensity: VisualDensity.standard,
      tapTargetSize: MaterialTapTargetSize.padded,
    );
  }
}

enum _ButtonKind { filled, outlined, ghost }

/// Shortcuts for reading theme values inside widgets.
extension AppThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  AppSemanticColors get semanticColors =>
      Theme.of(this).extension<AppSemanticColors>() ??
      AppSemanticColors.fromBrightness(Theme.of(this).brightness);
}

/// Resolved foreground/background pair for an [AppTone].
class AppToneColors {
  const AppToneColors(this.background, this.foreground);

  final Color background;
  final Color foreground;

  /// Container (tonal) colors, e.g. for badges and status chips.
  factory AppToneColors.container(BuildContext context, AppTone tone) {
    final c = context.colors;
    final s = context.semanticColors;
    return switch (tone) {
      AppTone.neutral => AppToneColors(
        c.surfaceContainerHighest,
        c.onSurfaceVariant,
      ),
      AppTone.primary => AppToneColors(
        c.primaryContainer,
        c.onPrimaryContainer,
      ),
      AppTone.success => AppToneColors(
        s.successContainer,
        s.onSuccessContainer,
      ),
      AppTone.warning => AppToneColors(
        s.warningContainer,
        s.onWarningContainer,
      ),
      AppTone.error => AppToneColors(c.errorContainer, c.onErrorContainer),
      AppTone.info => AppToneColors(s.infoContainer, s.onInfoContainer),
    };
  }

  /// Solid (high-emphasis) colors.
  factory AppToneColors.solid(BuildContext context, AppTone tone) {
    final c = context.colors;
    final s = context.semanticColors;
    return switch (tone) {
      AppTone.neutral => AppToneColors(c.inverseSurface, c.onInverseSurface),
      AppTone.primary => AppToneColors(c.primary, c.onPrimary),
      AppTone.success => AppToneColors(s.success, s.onSuccess),
      AppTone.warning => AppToneColors(s.warning, s.onWarning),
      AppTone.error => AppToneColors(c.error, c.onError),
      AppTone.info => AppToneColors(s.info, s.onInfo),
    };
  }
}
