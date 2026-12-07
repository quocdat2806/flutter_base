import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../tokens/design/app_tokens.dart';

/// Page with the brand-coloured header used by most screens (Figma "Header"):
/// leading (back button by default when the route can pop), title with an
/// optional caption above it, trailing actions, then [child] below.
///
/// [actions] are plain `IconButton`s; they get the on-colour icon colour here.
/// Wrap one in `Badge.count` for an unread counter.
class AppBrandHeader extends StatelessWidget {
  const AppBrandHeader({
    super.key,
    required this.child,
    this.title,
    this.titleWidget,
    this.subtitle,
    this.leading,
    this.actions = const [],
    this.showBack,
    this.onBack,
    this.centerTitle = false,
    this.backgroundColor,
    this.floatingActionButton,
  });

  final Widget child;
  final String? title;

  /// Replaces [title] / [subtitle] with a custom block (e.g. brand + greeting).
  final Widget? titleWidget;

  /// Small caption shown above [title].
  final String? subtitle;

  /// Replaces the back button (e.g. an avatar on tab roots).
  final Widget? leading;
  final List<Widget> actions;

  /// Defaults to whether the current route can pop.
  final bool? showBack;
  final VoidCallback? onBack;
  final bool centerTitle;

  /// Page background below the header; defaults to the warm page colour
  /// (`#F6F7F1`, same as the Figma header wrapper).
  final Color? backgroundColor;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final onColor = t.color.textOnColor;
    final back = showBack ?? Navigator.of(context).canPop();
    final lead =
        leading ??
        (back
            ? IconButton(
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                icon: const Icon(Icons.arrow_back),
              )
            : null);
    final titleBlock = titleWidget ??
        Column(
          crossAxisAlignment: centerTitle
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (subtitle case final s? when s.isNotEmpty)
              Text(
                s,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: t.text.caption.copyWith(color: onColor),
              ),
            if (title case final s? when s.isNotEmpty)
              Text(
                s,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: t.text.title.copyWith(color: onColor),
              ),
          ],
        );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: backgroundColor ?? t.color.bgWarm,
        floatingActionButton: floatingActionButton,
        body: Column(
          children: [
            Material(
              color: t.color.interactivePrimary,
              child: SafeArea(
                bottom: false,
                child: IconButtonTheme(
                  data: IconButtonThemeData(
                    style: IconButton.styleFrom(
                      foregroundColor: t.color.iconOnColor,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      lead == null ? t.space.md : t.space.xs,
                      t.space.xxs,
                      actions.isEmpty ? t.space.md : t.space.xs,
                      t.space.sm,
                    ),
                    child: ConstrainedBox(
                      // Room for one 48 dp touch target.
                      constraints: const BoxConstraints(minHeight: 48),
                      child: Row(
                        children: [
                          ?lead,
                          if (lead != null) SizedBox(width: t.space.xs),
                          Expanded(
                            child: centerTitle
                                ? Center(child: titleBlock)
                                : titleBlock,
                          ),
                          ...actions,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
