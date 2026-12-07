import 'package:flutter/material.dart';

import '../../tokens/design/app_tokens.dart';

/// Password strength meter (weak → strong) on 4 criteria. Reference only.
class PasswordStrengthMeter extends StatelessWidget {
  const PasswordStrengthMeter({required this.password, super.key});

  final String password;

  static final _upper = RegExp('[A-Z]');
  static final _lower = RegExp('[a-z]');
  static final _digit = RegExp(r'\d');
  static final _special = RegExp(r'[^A-Za-z0-9\s]');

  static List<bool> criteria(String password) => [
    password.length >= 8,
    password.contains(_upper) && password.contains(_lower),
    password.contains(_digit),
    password.contains(_special),
  ];

  @override
  Widget build(BuildContext context) {
    if (password.isEmpty) return const SizedBox.shrink();

    final t = context.tokens;
    final met = criteria(password);
    final score = met.where((ok) => ok).length;
    final (label, color) = switch (score) {
      4 => ('Mạnh', t.color.supportSuccess),
      3 => ('Tốt', t.color.supportWarning),
      2 => ('Trung bình', t.color.supportWarning),
      _ => ('Yếu', t.color.supportError),
    };

    return Padding(
      padding: EdgeInsets.only(top: t.space.sm),
      child: Row(
        children: [
          for (var i = 0; i < 4; i++)
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 4,
                margin: EdgeInsets.only(right: t.space.xs),
                decoration: BoxDecoration(
                  color: i < score ? color : t.color.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          Text(label, style: t.text.caption.copyWith(color: color)),
        ],
      ),
    );
  }
}
