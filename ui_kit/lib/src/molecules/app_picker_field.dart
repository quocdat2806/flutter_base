import 'package:flutter/material.dart';

import '../tokens/design/app_tokens.dart';

/// Read-only field that opens a bottom sheet to pick one item of a list that
/// may still be loading or paged ([hasMore] + [onLoadMore], called when the
/// sheet is scrolled near its end). The sheet follows updates of [items] /
/// [isLoading] while it is open. Controlled: show the pick via [value].
///
/// [searchable] adds a box filtering the loaded items by [itemTitle].
class AppPickerField<T> extends StatefulWidget {
  const AppPickerField({
    super.key,
    required this.items,
    required this.itemTitle,
    required this.onChanged,
    this.value,
    this.label,
    this.hint,
    this.prefixIcon,
    this.sheetTitle,
    this.itemSubtitle,
    this.isLoading = false,
    this.hasMore = false,
    this.onLoadMore,
    this.errorText,
    this.onRetry,
    this.searchable = false,
    this.searchHint = 'Tìm kiếm',
    this.emptyText = 'Không có dữ liệu',
    this.retryLabel = 'Thử lại',
    this.clearable = true,
    this.enabled = true,
    this.onOpen,
  });

  final List<T> items;
  final T? value;
  final String Function(T item) itemTitle;
  final String? Function(T item)? itemSubtitle;

  /// `null` when cleared with the ✕ button.
  final ValueChanged<T?> onChanged;
  final String? label;
  final String? hint;
  final IconData? prefixIcon;
  final String? sheetTitle;

  /// First page loading (spinner in the sheet) or next page loading (footer).
  final bool isLoading;
  final bool hasMore;
  final VoidCallback? onLoadMore;

  /// Loading failed: shown in the sheet with a retry button calling [onRetry].
  final String? errorText;
  final VoidCallback? onRetry;
  final bool searchable;
  final String searchHint;
  final String emptyText;
  final String retryLabel;

  /// Shows a ✕ instead of the arrow when a value is set.
  final bool clearable;
  final bool enabled;

  /// E.g. load the list lazily on first open.
  final VoidCallback? onOpen;

  @override
  State<AppPickerField<T>> createState() => _AppPickerFieldState<T>();
}

class _AppPickerFieldState<T> extends State<AppPickerField<T>> {
  /// Latest widget, for the sheet that stays open across rebuilds.
  late final _latest = ValueNotifier<AppPickerField<T>>(widget);

  @override
  void didUpdateWidget(covariant AppPickerField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    // After the frame: notifying listeners during build is not allowed.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _latest.value = widget;
    });
  }

  @override
  void dispose() {
    _latest.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    widget.onOpen?.call();
    final picked = await showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => ValueListenableBuilder<AppPickerField<T>>(
        valueListenable: _latest,
        builder: (_, field, _) => _PickerSheet<T>(field: field),
      ),
    );
    if (picked != null && mounted) widget.onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final value = widget.value;
    final hasValue = value != null;
    final Widget suffix = hasValue && widget.clearable && widget.enabled
        ? IconButton(
            tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
            icon: const Icon(Icons.close, size: 20),
            onPressed: () => widget.onChanged(null),
          )
        : const Icon(Icons.keyboard_arrow_down);
    return InkWell(
      onTap: widget.enabled ? _open : null,
      borderRadius: BorderRadius.circular(t.radius.md),
      child: InputDecorator(
        isEmpty: !hasValue,
        decoration: InputDecoration(
          labelText: widget.label,
          hintText: widget.hint,
          enabled: widget.enabled,
          prefixIcon: widget.prefixIcon == null
              ? null
              : Icon(widget.prefixIcon),
          suffixIcon: suffix,
        ),
        child: Text(
          hasValue ? widget.itemTitle(value as T) : '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: t.text.body.copyWith(color: t.color.textPrimary),
        ),
      ),
    );
  }
}

class _PickerSheet<T> extends StatefulWidget {
  const _PickerSheet({required this.field});

  final AppPickerField<T> field;

  @override
  State<_PickerSheet<T>> createState() => _PickerSheetState<T>();
}

class _PickerSheetState<T> extends State<_PickerSheet<T>> {
  String _query = '';

  bool _onScroll(ScrollNotification n) {
    final f = widget.field;
    if (f.hasMore &&
        !f.isLoading &&
        n.metrics.extentAfter < 200 &&
        f.onLoadMore != null) {
      f.onLoadMore!();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final f = widget.field;
    final q = _query.trim().toLowerCase();
    final items = q.isEmpty
        ? f.items
        : f.items
              .where((i) => f.itemTitle(i).toLowerCase().contains(q))
              .toList();
    final firstLoad = f.isLoading && f.items.isEmpty;

    Widget body;
    if (firstLoad) {
      body = const Center(child: CircularProgressIndicator());
    } else if (f.errorText != null && f.items.isEmpty) {
      body = _Message(
        text: f.errorText!,
        action: f.onRetry == null
            ? null
            : TextButton(onPressed: f.onRetry, child: Text(f.retryLabel)),
      );
    } else if (items.isEmpty) {
      body = _Message(text: f.emptyText);
    } else {
      body = NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
        child: ListView.builder(
          itemCount: items.length + (f.hasMore || f.isLoading ? 1 : 0),
          itemBuilder: (context, i) {
            if (i == items.length) {
              return Padding(
                padding: EdgeInsets.all(t.space.md),
                child: f.errorText != null
                    ? Center(
                        child: TextButton(
                          onPressed: f.onRetry ?? f.onLoadMore,
                          child: Text(f.retryLabel),
                        ),
                      )
                    : const Center(child: CircularProgressIndicator()),
              );
            }
            final item = items[i];
            final selected = item == f.value;
            final subtitle = f.itemSubtitle?.call(item);
            return ListTile(
              selected: selected,
              title: Text(f.itemTitle(item)),
              subtitle: (subtitle?.isNotEmpty ?? false)
                  ? Text(subtitle!)
                  : null,
              trailing: selected ? const Icon(Icons.check) : null,
              onTap: () => Navigator.of(context).pop(item),
            );
          },
        ),
      );
    }

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.7,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if ((f.sheetTitle ?? f.label) case final title?)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  t.space.md,
                  0,
                  t.space.md,
                  t.space.sm,
                ),
                child: Text(
                  title,
                  style: t.text.title.copyWith(color: t.color.textPrimary),
                ),
              ),
            if (f.searchable)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  t.space.md,
                  0,
                  t.space.md,
                  t.space.sm,
                ),
                child: TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: f.searchHint,
                    prefixIcon: const Icon(Icons.search),
                  ),
                ),
              ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text, this.action});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(t.space.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              textAlign: TextAlign.center,
              style: t.text.bodySmall.copyWith(color: t.color.textSecondary),
            ),
            ?action,
          ],
        ),
      ),
    );
  }
}
