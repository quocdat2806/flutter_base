import 'package:flutter/material.dart';

import 'generated/token_color_data.dart';

part 'generated/token_color_accessors.dart';

/// Semantic/component colors resolved from the Figma export.
/// Getters and source tables are generated; mobile policies live here.
@immutable
class TokenColors with _TokenColorAccessors {
  const TokenColors._(this._map);

  final Map<String, Color> _map;

  static const _mobileColors = <String, Color>{
    'notification_success': Color(0xFF54AB5A),
  };

  static const light = TokenColors._({...tokenLightColors, ..._mobileColors});
  static const dark = TokenColors._({...tokenDarkColors, ..._mobileColors});

  Color get notificationSuccess => token('notification_success');

  /// Prefer typed getters in UI. Unknown source keys are programming errors.
  @override
  Color token(String key) {
    final value = _map[key];
    if (value == null) {
      throw ArgumentError.value(key, 'key', 'Unknown color token');
    }
    return value;
  }

  TokenColors lerp(TokenColors other, double t) {
    if (t == 0) return this;
    if (t == 1) return other;
    return TokenColors._(
      Map.unmodifiable({
        for (final key in _map.keys)
          key: Color.lerp(token(key), other.token(key), t),
      }),
    );
  }

  // Màu Figma 397:8071 (Trang chủ) đặt thẳng hex, không gắn biến, nên chưa có trong bản export.
  // Giữ cùng một giá trị cho light/dark cho tới khi Figma có biến tương ứng.
  /// Nền nhãn nhỏ trên banner tối (Figma `#ecfdf5`).
  Color get brandSubtle => const Color(0xFFECFDF5);

  /// Nền Trang chủ, đúng màu `StatusBarWrap` (`#F6F7F1`); app dùng light theme.
  Color get bgWarm => const Color(0xFFF6F7F1);

  /// Nền bàn phím app, lấy đúng màu nền bàn phím iOS (`#e2e2e2`); không có biến Figma tương ứng.
  Color get keyboardBg => const Color(0xFFE2E2E2);

  /// Gradient banner nổi bật: Carousel và "HIS & CCCD" (Figma `#0b2e1f` -> `#1e5b4a`, trái sang phải).
  LinearGradient get bannerGradient => const LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF0B2E1F), Color(0xFF1E5B4A)],
  );

  // Mobile-only disabled policies, absent from the Figma component export.
  // Never pair a disabled filled background with the enabled textOnColor.
  // Neutral like the other filled buttons: a faded brand green read as enabled.
  Color get buttonPrimaryFilledBgDisabled => selectionDisabled;
  Color get buttonPrimaryFilledTextDisabled => textDisabled;
  Color get buttonNeutralFilledBgDisabled => selectionDisabled;
  Color get buttonNeutralFilledTextDisabled => textDisabled;
  Color get buttonDangerFilledBgDisabled => selectionDisabled;
  Color get buttonDangerFilledTextDisabled => textDisabled;
  Color get buttonOutlinedBgDisabled => surfaceDefault;
  Color get buttonOutlinedBorderDisabled => borderDisabled;
  Color get buttonOutlinedTextDisabled => textDisabled;
  Color get buttonGhostTextDisabled => textDisabled;
  Color get inputBgDisabled => bgContainer;
  Color get inputBorderDisabled => borderDisabled;
  Color get inputTextDisabled => textDisabled;
}
