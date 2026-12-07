import 'package:flutter/material.dart';

import '../assets/app_assets.dart';
import '../tokens/design/app_tokens.dart';

/// Shared login screen shell: full-bleed background image, a keyboard-aware
/// centring and a scrollable [child] (the login form). Presentational only —
/// each app wires its bloc and passes its differing slots to the form.
class AppLoginScaffold extends StatelessWidget {
  const AppLoginScaffold({
    super.key,
    required this.child,
    this.background = AppImages.background,
  });

  final Widget child;

  /// Background image path (from [AppImages] by default).
  final String background;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Scaffold(
      backgroundColor: t.color.bgDefault,
      // The form shrinks with the keyboard; the background stays full screen.
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              background,
              package: AppAssets.package,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.viewInsetsOf(context).bottom,
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(t.space.md),
                  child: child,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
