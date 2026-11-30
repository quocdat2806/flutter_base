import 'package:flutter/material.dart';

import '../tokens/design/app_tokens.dart';

/// Label shown above a form field, with a red `*` when [isRequired].
class AppFieldLabel extends StatelessWidget {
  const AppFieldLabel(this.text, {super.key, this.isRequired = true});

  final String text;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Text.rich(
      TextSpan(
        text: text,
        style: t.text.bodySmallEmphasis.copyWith(color: t.color.textPrimary),
        children: [
          if (isRequired)
            TextSpan(
              text: ' *',
              style: TextStyle(color: t.color.textError),
            ),
        ],
      ),
    );
  }
}
