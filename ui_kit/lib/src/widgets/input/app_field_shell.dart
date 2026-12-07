import 'package:flutter/material.dart';

import '../../tokens/design/app_tokens.dart';
import 'label_input.dart';

/// Layout shared by every app field: external label (with red `*`), the input
/// itself ([child]) and the error text below. Presentational only — it knows
/// nothing about `reactive_forms`; both the raw and the reactive fields wrap
/// their input in it.
class AppFieldShell extends StatelessWidget {
  const AppFieldShell({
    super.key,
    required this.child,
    this.label,
    this.isRequired = true,
    this.labelTrailing,
    this.errorText,
    this.onLabelTap,
    this.labelSpacing,
  });

  final Widget child;
  final String? label;
  final bool isRequired;
  final Widget? labelTrailing;
  final String? errorText;

  /// Tapping the label (e.g. open a date picker / dropdown).
  final VoidCallback? onLabelTap;

  /// Gap between label and input; defaults to the `37` token (6).
  final double? labelSpacing;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final hasLabel = label != null && label!.isNotEmpty;
    Widget? header;
    if (hasLabel) {
      Widget labelWidget = LabelInput(text: label!, isRequired: isRequired);
      if (onLabelTap != null) {
        labelWidget = GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onLabelTap,
          child: labelWidget,
        );
      }
      header = labelTrailing == null
          ? labelWidget
          : Row(
              children: [
                Expanded(child: labelWidget),
                labelTrailing!,
              ],
            );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (header != null) ...[
          header,
          SizedBox(height: labelSpacing ?? t.space(37)),
        ],
        child,
        if (errorText != null && errorText!.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: t.space.xs),
            child: Text(
              errorText!,
              style: t.text.caption.copyWith(color: t.color.textError),
            ),
          ),
      ],
    );
  }
}
