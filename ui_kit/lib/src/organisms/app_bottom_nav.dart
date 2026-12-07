import 'package:flutter/material.dart';

import '../atoms/app_badge.dart';
import '../tokens/design/app_tokens.dart';

class AppNavItem {
  const AppNavItem({
    required this.label,
    required this.iconBuilder,
    this.badgeCount,
    this.showDot = false,
  });

  /// Builds the icon with the current-state [color] (selected = on-colour,
  /// otherwise secondary). Lets callers tint SVG / custom icons.
  final Widget Function(BuildContext context, Color color) iconBuilder;
  final String label;

  /// Number badge; takes precedence over [showDot].
  final int? badgeCount;
  final bool showDot;
}

/// Bottom tab bar (Figma `TabBar`): white bar, items share the width; the
/// selected item is a rounded primary block with on-colour icon and label.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key, required this.items, required this.currentIndex, required this.onTap})
    : assert(items.length >= 2 && items.length <= 5);

  final List<AppNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: t.color.surfaceDefault,
        boxShadow: const [BoxShadow(color: Color(0x12000000), offset: Offset(0, -4), blurRadius: 4)],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: t.space.sm, vertical: t.space.xs),
          child: Row(
            spacing: t.space.xs,
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _NavItem(item: items[i], selected: i == currentIndex, onTap: () => onTap(i)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.item, required this.selected, required this.onTap});

  final AppNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final radius = BorderRadius.circular(t.radius.lg);
    final color = selected ? t.color.textOnColor : t.color.textSecondary;
    Widget icon = item.iconBuilder(context, color);
    if (item.badgeCount != null) {
      icon = AppBadge(count: item.badgeCount, child: icon);
    } else if (item.showDot) {
      icon = AppBadge(child: icon);
    }
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        color: selected ? t.color.interactivePrimary : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: t.space(600)),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: t.space.xs),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                spacing: t.space.xs,
                children: [
                  icon,
                  Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: t.text.caption.copyWith(
                      color: color,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
