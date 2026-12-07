import 'package:flutter/material.dart';
import 'package:vector_graphics/vector_graphics.dart';

import '../assets/app_assets.dart';

/// Renders a precompiled `.svg.vec` asset from [AppSvgs] with an optional
/// tint ([color] ⇒ `srcIn`, like a Material icon).
///
/// ```dart
/// AppSvgIcon(AppSvgs.home, size: 22, color: context.tokens.color.textPrimary);
/// ```
class AppSvgIcon extends StatelessWidget {
  const AppSvgIcon(
    this.path, {
    super.key,
    this.size = 24,
    this.color,
    this.semanticLabel,
  });

  /// Path from [AppSvgs] (`assets/svgs/*.svg.vec`).
  final String path;
  final double size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return VectorGraphic(
      loader: AssetBytesLoader(path, packageName: AppAssets.package),
      width: size,
      height: size,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(color!, BlendMode.srcIn),
      semanticsLabel: semanticLabel,
    );
  }
}
