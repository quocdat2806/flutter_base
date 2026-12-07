import 'package:flutter/material.dart';

/// Shared "over the length limit" state for form fields: owns the [FocusNode],
/// the exceeded flag and the reset-on-blur (running the field's own blur hook
/// first, then clearing the flag). Each field subscribes to its control and
/// calls [setExceeded] with its own reset rule.
mixin ExceededFieldState<T extends StatefulWidget> on State<T> {
  late final FocusNode fieldFocusNode;
  late final bool _ownsFocusNode;
  bool exceeded = false;
  VoidCallback? _onBlur;

  void initExceeded({
    required FocusNode? focusNode,
    required VoidCallback onBlur,
  }) {
    _ownsFocusNode = focusNode == null;
    fieldFocusNode = focusNode ?? FocusNode();
    _onBlur = onBlur;
    fieldFocusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (!fieldFocusNode.hasFocus) {
      _onBlur?.call();
      setExceeded(false);
    }
    if (mounted) setState(() {});
  }

  /// Sets the exceeded flag; [value] false clears it. No-op if unchanged.
  void setExceeded(bool value) {
    if (exceeded == value) return;
    if (!mounted) {
      exceeded = value;
      return;
    }
    setState(() => exceeded = value);
  }

  void disposeExceeded() {
    fieldFocusNode.removeListener(_handleFocusChange);
    if (_ownsFocusNode) fieldFocusNode.dispose();
  }
}
