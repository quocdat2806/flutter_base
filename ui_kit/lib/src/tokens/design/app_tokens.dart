import 'package:flutter/material.dart';

import 'token_colors.dart';
import 'token_elevation.dart';
import 'token_radius.dart';
import 'token_spacing.dart';
import 'token_typography.dart';

export 'token_colors.dart';
export 'token_elevation.dart';
export 'token_primitives.dart';
export 'token_radius.dart';
export 'token_spacing.dart';
export 'token_typography.dart';

/// Điểm truy cập DUY NHẤT cho design token (mobile) xuất từ Figma của dự án;
/// dữ liệu nằm ở `generated/token_data.dart`, dự án khác thay file đó.
///
/// Mọi màu / khoảng cách / bo góc / chữ / shadow đều đi qua đây, không rải rác
/// `Color(0x...)`, số magic hay `AppTypography` nữa:
///
/// ```dart
/// final t = context.tokens;
/// t.color.textPrimary;              // màu (đổi theo Light/Dark)
/// t.color.buttonPrimaryFilledBg;    // token component
/// t.space(100);                     // 16 logical pixels
/// t.radius(50);                     // 8 logical pixels
/// t.elevation(2);                   // List<BoxShadow>
/// t.text.body;                      // TextStyle
/// ```
///
/// Mỗi ThemeData chỉ đăng ký một AppTokens: [AppTokens.light] trong theme,
/// [AppTokens.dark] trong darkTheme. AppTheme dựng ThemeData từ các token này.
@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({required this.colors, required this.elevation});

  final TokenColors colors;
  final TokenElevation elevation;

  static const AppTokens light = AppTokens(
    colors: TokenColors.light,
    elevation: TokenElevation.light,
  );
  static const AppTokens dark = AppTokens(
    colors: TokenColors.dark,
    elevation: TokenElevation.dark,
  );

  /// Màu ngữ nghĩa + component của theme hiện tại.
  TokenColors get color => colors;

  /// Khoảng cách: `space(100)` → 16 logical pixels.
  TokenSpacing get space => const TokenSpacing();

  /// Bo góc: `radius(50)` → 8 logical pixels; `radius.full`.
  TokenRadius get radius => const TokenRadius();

  /// Kiểu chữ: `text.body`, `text.title`, ...
  TokenTypography get text => const TokenTypography();

  /// Shadow: `elevation(2)` → `List<BoxShadow>`.
  List<BoxShadow> shadow(int level) => elevation(level);

  /// Lấy token theo theme; fallback theo brightness cho các widget độc lập.
  static AppTokens of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<AppTokens>() ??
        (theme.brightness == Brightness.dark ? dark : light);
  }

  @override
  AppTokens copyWith({TokenColors? colors, TokenElevation? elevation}) =>
      AppTokens(
        colors: colors ?? this.colors,
        elevation: elevation ?? this.elevation,
      );

  @override
  AppTokens lerp(covariant AppTokens? other, double t) {
    if (other == null) return this;
    return AppTokens(
      colors: colors.lerp(other.colors, t),
      elevation: elevation.lerp(other.elevation, t),
    );
  }
}

/// `context.tokens` — cách dùng token phổ biến nhất.
extension AppTokensContextX on BuildContext {
  AppTokens get tokens => AppTokens.of(this);
}
