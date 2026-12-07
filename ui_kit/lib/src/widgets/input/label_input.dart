import 'package:flutter/material.dart';

import '../../tokens/design/app_tokens.dart';

/// Field label with a red `*` when required.
class LabelInput extends StatelessWidget {
  const LabelInput({
    super.key,
    this.text = '',
    this.isRequired = true,
    this.style,
    this.requiredColor,
  });

  final String text;
  final bool isRequired;
  final TextStyle? style;
  final Color? requiredColor;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Text.rich(
      TextSpan(
        text: text,
        style: style ?? t.text.bodyEmphasis.copyWith(color: t.color.textPrimary),
        children: isRequired
            ? [
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: requiredColor ?? t.color.textError),
                ),
              ]
            : null,
      ),
      // Same rendering as a bare RichText: don't merge the ambient
      // DefaultTextStyle; keep the span's explicit style.
      style: const TextStyle(inherit: false),
    );
  }
}
