import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

/// shortcut: placeholder tab until its screens are ported (GĐ 3 slices 2–4).
class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) => AppBrandHeader(
    title: title,
    centerTitle: true,
    child: const AppEmptyState(
      icon: Icons.construction_outlined,
      title: 'Đang chuyển sang ứng dụng mới',
    ),
  );
}
