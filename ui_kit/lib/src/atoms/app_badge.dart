import 'package:flutter/material.dart';

import '../tokens/app_colors.dart';
import '../tokens/design/app_tokens.dart';

/// Material 3 notification badge placed on top of [child].
/// Shows a small dot when [count] is null, otherwise the number (99+ capped).
class AppBadge extends StatelessWidget {
  const AppBadge({
    super.key,
    required this.child,
    this.count,
    this.show = true,
    this.max = 99,
  });

  final Widget child;
  final int? count;
  final bool show;
  final int max;

  @override
  Widget build(BuildContext context) {
    final visible = show && (count == null || count! > 0);
    if (count == null) return Badge(isLabelVisible: visible, child: child);
    return Badge(
      isLabelVisible: visible,
      label: Text(count! > max ? '$max+' : '$count'),
      child: child,
    );
  }
}

/// Status tag (Figma "Tag"): pill with a border, a leading dot (or [icon])
/// and a small label, colored by [tone].
///
/// [minWidth] makes the badges of one list equally wide (content centered);
/// a longer label still grows.
class AppStatusBadge extends StatelessWidget {
  const AppStatusBadge({
    super.key,
    required this.label,
    this.tone = AppTone.neutral,
    this.icon,
    this.showDot = true,
    this.showBorder = true,
    this.minWidth,
  });

  final String label;
  final AppTone tone;

  /// Shown instead of the dot.
  final IconData? icon;
  final bool showDot;
  final bool showBorder;
  final double? minWidth;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final c = t.color;
    final (bg, border, dot, text) = switch (tone) {
      AppTone.neutral => (
        c.tagNeutralSubtleBg,
        c.tagNeutralSubtleBorder,
        c.tagNeutralSubtleDot,
        c.tagNeutralSubtleText,
      ),
      AppTone.primary => (
        c.tagBrandSubtleBg,
        c.tagBrandSubtleBorder,
        c.tagBrandSubtleDot,
        c.tagBrandSubtleText,
      ),
      AppTone.success => (
        c.tagSuccessSubtleBg,
        c.tagSuccessSubtleBorder,
        c.tagSuccessSubtleDot,
        c.tagSuccessSubtleText,
      ),
      AppTone.warning => (
        c.tagWarningSubtleBg,
        c.tagWarningSubtleBorder,
        c.tagWarningSubtleDot,
        c.tagWarningSubtleText,
      ),
      AppTone.error => (
        c.tagDangerSubtleBg,
        c.tagDangerSubtleBorder,
        c.tagDangerSubtleDot,
        c.tagDangerSubtleText,
      ),
      AppTone.info => (
        c.tagInfoSubtleBg,
        c.tagInfoSubtleBorder,
        c.tagInfoSubtleDot,
        c.tagInfoSubtleText,
      ),
    };
    final dotSize = t.space(37);

    return Container(
      constraints: minWidth == null
          ? null
          : BoxConstraints(minWidth: minWidth!),
      // Figma Tag: padding 10 x 4, pill, dot 6, Label-Small 13/18.2.
      padding: EdgeInsets.symmetric(
        horizontal: t.space.sm + t.space.xxs,
        vertical: t.space.xs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(t.radius.full),
        border: showBorder ? Border.all(color: border) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: text),
            SizedBox(width: dotSize),
          ] else if (showDot) ...[
            Container(
              width: dotSize,
              height: dotSize,
              decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
            ),
            SizedBox(width: dotSize),
          ],
          Flexible(
            child: Text(label, style: t.text.labelSmall.copyWith(color: text)),
          ),
        ],
      ),
    );
  }
}
