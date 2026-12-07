import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../tokens/design/app_tokens.dart';

/// App-drawn ASCII keyboard that replaces the iPhone system keyboard for the
/// password field only: iOS' Telex input method composes characters
/// (`aA` ⇒ `â`) and loses the actual key presses, which the app cannot undo.
///
/// Usage: wrap the app with [InAppKeyboardHost]; a field sets
/// `keyboardType: TextInputType.none` and calls [show]/[hide] on focus.
abstract final class InAppKeyboard {
  /// iOS only; Android keeps the system keyboard.
  static bool get active => defaultTargetPlatform == TargetPlatform.iOS;

  static final ValueNotifier<FocusNode?> _client = ValueNotifier(null);

  /// Shows the keyboard for the field holding [focusNode].
  static void show(FocusNode focusNode) => _client.value = focusNode;

  static void hide(FocusNode focusNode) {
    if (_client.value == focusNode) _client.value = null;
  }
}

/// Put in `MaterialApp.builder`: draws the keyboard at the bottom and adds its
/// height to `MediaQuery.viewInsets`, so every `Scaffold` shrinks just like with
/// the system keyboard.
class InAppKeyboardHost extends StatelessWidget {
  const InAppKeyboardHost({required this.child, super.key});

  final Widget? child;

  // Sized to match the iOS keyboard.
  static const double _keyHeight = 44;
  static const double _rowGap = 10;
  static const double _paddingTop = 20;
  static const double _paddingBottom = 40;
  static const double _height =
      _keyHeight * 4 + _rowGap * 3 + _paddingTop + _paddingBottom;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<FocusNode?>(
      valueListenable: InAppKeyboard._client,
      builder: (context, client, _) {
        final media = MediaQuery.of(context);
        final height = _height + media.viewPadding.bottom;
        // Slides up/down like the system keyboard: `shown` goes 0 ⇒ 1, the
        // content shrinks every frame.
        return TweenAnimationBuilder<double>(
          tween: Tween(end: client == null ? 0 : 1),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          // The system keyboard resizes the window so `EditableText` scrolls the
          // field into view; the app keyboard only changes `MediaQuery`, so we
          // scroll once it has finished sliding up.
          onEnd: () {
            final focusContext = client?.context;
            if (focusContext == null || !focusContext.mounted) return;
            final editable = focusContext
                .findAncestorStateOfType<EditableTextState>();
            editable?.renderEditable.showOnScreen(
              rect: editable.renderEditable.paintBounds.inflate(20),
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
            );
          },
          builder: (context, shown, _) {
            // Keep the tree structure the same whether the keyboard is shown or
            // not: changing it rebuilds the whole app.
            return Stack(
              children: [
                MediaQuery(
                  data: shown == 0
                      ? media
                      : media.copyWith(
                          viewInsets: media.viewInsets.copyWith(
                            bottom: math.max(
                              media.viewInsets.bottom,
                              height * shown,
                            ),
                          ),
                          padding: media.padding.copyWith(bottom: 0),
                        ),
                  child: child ?? const SizedBox.shrink(),
                ),
                if (shown > 0)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: height * (shown - 1),
                    height: height,
                    // While sliding down `client` is already null: keys do nothing.
                    child: RepaintBoundary(child: _Keyboard(client: client)),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}

enum _Page { letters, numbers, symbols }

enum _Shift { off, once, locked }

class _Keyboard extends StatefulWidget {
  const _Keyboard({required this.client});

  final FocusNode? client;

  @override
  State<_Keyboard> createState() => _KeyboardState();
}

class _KeyboardState extends State<_Keyboard> {
  _Page _page = _Page.letters;
  _Shift _shift = _Shift.off;
  Timer? _repeat;

  @override
  void dispose() {
    _repeat?.cancel();
    super.dispose();
  }

  /// Edits text through `EditableText` as if the user typed: formatters,
  /// `onChanged` and validation all run.
  EditableTextState? get _editable {
    final context = widget.client?.context;
    if (context == null || !context.mounted) return null;
    return context.findAncestorStateOfType<EditableTextState>();
  }

  /// Replaces the selection [start]..[end] (from the current caret) with
  /// [insert].
  void _replace({required bool deleteBefore, String insert = ''}) {
    final editable = _editable;
    if (editable == null) return;
    final value = editable.textEditingValue;
    final sel = value.selection.isValid
        ? value.selection
        : TextSelection.collapsed(offset: value.text.length);
    var start = sel.start;
    if (deleteBefore && sel.isCollapsed) {
      if (start == 0) return;
      start--;
    }
    editable.userUpdateTextEditingValue(
      TextEditingValue(
        text: value.text.replaceRange(start, sel.end, insert),
        selection: TextSelection.collapsed(offset: start + insert.length),
      ),
      SelectionChangedCause.keyboard,
    );
  }

  void _type(String char) {
    _replace(deleteBefore: false, insert: char);
    if (_shift == _Shift.once) setState(() => _shift = _Shift.off);
  }

  void _backspace() => _replace(deleteBefore: true);

  void _action() {
    final editable = _editable;
    editable?.performAction(
      editable.widget.textInputAction ?? TextInputAction.done,
    );
  }

  void _toggleShift() => setState(
    () => _shift = _Shift.values[(_shift.index + 1) % _Shift.values.length],
  );

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final material = MaterialLocalizations.of(context);
    final iconColor = t.color.textPrimary;
    final charStyle = t.text.heading.copyWith(
      color: iconColor,
      fontWeight: FontWeight.w400,
    );
    final labelStyle = t.text.title.copyWith(
      color: iconColor,
      fontWeight: FontWeight.w400,
    );

    // A letter key is 8 wide, a whole row 80 (10 keys).
    Widget key({
      required Widget child,
      required VoidCallback onTap,
      int flex = 8,
    }) {
      return Expanded(
        flex: flex,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: Material(
            color: t.color.surfaceDefault,
            borderRadius: BorderRadius.circular(8),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              canRequestFocus: false,
              onTap: onTap,
              child: SizedBox(
                height: InAppKeyboardHost._keyHeight,
                child: Center(child: child),
              ),
            ),
          ),
        ),
      );
    }

    List<Widget> chars(String keys, {int flex = 8}) => [
      for (final char in keys.split(''))
        key(
          flex: flex,
          child: Text(char, style: charStyle),
          onTap: () => _type(char),
        ),
    ];

    Widget label(String text, _Page page) => key(
      flex: 10,
      onTap: () => setState(() => _page = page),
      child: Text(text, style: labelStyle),
    );

    final backspace = Expanded(
      flex: 10,
      child: GestureDetector(
        // Hold the key to delete repeatedly.
        onLongPressStart: (_) => _repeat = Timer.periodic(
          const Duration(milliseconds: 80),
          (_) => _backspace(),
        ),
        onLongPressEnd: (_) => _repeat?.cancel(),
        onLongPressCancel: () => _repeat?.cancel(),
        child: Row(
          children: [
            key(
              onTap: _backspace,
              child: Icon(
                CupertinoIcons.delete_left,
                color: iconColor,
                semanticLabel: material.keyboardKeyBackspace,
              ),
            ),
          ],
        ),
      ),
    );

    final upper = _shift != _Shift.off;
    String cased(String keys) => upper ? keys.toUpperCase() : keys;

    // Row 3 of the numbers/symbols page: page key, five wider punctuation
    // keys, backspace.
    List<Widget> punctuationRow(String text, _Page page) => [
      label(text, page),
      const Spacer(flex: 2),
      ...chars(".,?!'", flex: 11),
      const Spacer(flex: 3),
      backspace,
    ];

    final rows = switch (_page) {
      _Page.letters => [
        chars(cased('qwertyuiop')),
        [
          const Spacer(flex: 4),
          ...chars(cased('asdfghjkl')),
          const Spacer(flex: 4),
        ],
        [
          key(
            flex: 10,
            onTap: _toggleShift,
            child: Icon(
              switch (_shift) {
                _Shift.off => CupertinoIcons.shift,
                _Shift.once => CupertinoIcons.shift_fill,
                _Shift.locked => CupertinoIcons.capslock_fill,
              },
              color: iconColor,
              semanticLabel: material.keyboardKeyShift,
            ),
          ),
          const Spacer(flex: 2),
          ...chars(cased('zxcvbnm')),
          const Spacer(flex: 2),
          backspace,
        ],
      ],
      _Page.numbers => [
        chars('1234567890'),
        chars('-/:;()₫&@"'),
        punctuationRow('#+=', _Page.symbols),
      ],
      _Page.symbols => [
        chars('[]{}#%^*+='),
        chars(r'_\|~<>$¥€•'),
        punctuationRow('123', _Page.numbers),
      ],
    };

    final isNext = _editable?.widget.textInputAction == TextInputAction.next;
    final bottomRow = [
      if (_page == _Page.letters)
        label('123', _Page.numbers)
      else
        label('ABC', _Page.letters),
      key(
        flex: 48,
        onTap: () => _type(' '),
        child: Semantics(
          label: material.keyboardKeySpace,
          child: const SizedBox.expand(),
        ),
      ),
      key(
        flex: 22,
        onTap: _action,
        child: Icon(
          isNext ? CupertinoIcons.chevron_right : CupertinoIcons.checkmark_alt,
          color: iconColor,
          semanticLabel: isNext
              ? material.continueButtonLabel
              : material.okButtonLabel,
        ),
      ),
    ];

    return Material(
      color: t.color.keyboardBg,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      clipBehavior: Clip.antiAlias,
      // Swallow taps in the gaps between keys: otherwise the root
      // `GestureDetector` would hide the keyboard.
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            7,
            InAppKeyboardHost._paddingTop,
            7,
            InAppKeyboardHost._paddingBottom,
          ),
          child: Column(
            children: [
              for (final row in rows) ...[
                Row(children: row),
                const SizedBox(height: InAppKeyboardHost._rowGap),
              ],
              Row(children: bottomRow),
            ],
          ),
        ),
      ),
    );
  }
}
