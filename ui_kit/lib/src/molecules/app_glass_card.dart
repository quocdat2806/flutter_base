import 'dart:ui';

import 'package:flutter/material.dart';

import '../tokens/design/app_tokens.dart';

/// Frosted-glass panel (glassmorphism) over a background image: blurs what is
/// behind it and lays a translucent surface with a soft border on top.
///
/// Pure UI, no business logic. Use over a full-bleed image, e.g. the auth
/// screen:
///
/// ```dart
/// Stack(children: [Positioned.fill(child: background), AppGlassCard(child: form)])
/// ```
class AppGlassCard extends StatelessWidget {
  const AppGlassCard({
    super.key,
    required this.child,
    this.padding,
    this.radius,
    this.blur = 12,
    this.tintOpacity = 0.5,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;

  /// Corner radius; defaults to the `xl` token (16).
  final double? radius;

  /// Backdrop blur strength.
  final double blur;

  /// Opacity of the surface tint over the blur (0–1).
  final double tintOpacity;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final borderRadius = BorderRadius.circular(radius ?? t.radius.xl);
    final surface = t.color.surfaceDefault;
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          width: double.infinity,
          padding: padding,
          decoration: BoxDecoration(
            color: surface.withValues(alpha: tintOpacity),
            borderRadius: borderRadius,
            border: Border.all(color: surface.withValues(alpha: 0.6)),
          ),
          child: child,
        ),
      ),
    );
  }
}
