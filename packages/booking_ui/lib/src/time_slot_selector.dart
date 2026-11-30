import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:repositories/appointment.dart';
import 'package:ui_kit/ui_kit.dart';

import 'l10n/booking_localizations.dart';
import 'slot_period_group.dart';

/// Grid of 30-minute slots grouped by session, with session hours and
/// capacity warnings.
///
/// Source of truth is [selectedSlot]. With [formControlName] the slot's
/// `HH:mm` is also written to that control and its error is shown once
/// touched (forms that validate the time).
class TimeSlotSelector extends StatelessWidget {
  const TimeSlotSelector({
    required this.groups,
    required this.selectedSlot,
    required this.onSlotSelected,
    this.formControlName,
    this.errorText,
    this.isLoading = false,
    this.showBookedCount = true,
    this.crossAxisCount = 4,
    super.key,
  });

  final List<SlotPeriodGroup> groups;
  final TimeSlotModel? selectedSlot;
  final ValueChanged<TimeSlotModel> onSlotSelected;
  final String? formControlName;

  /// Error shown under the grid; defaults to "please select a time slot".
  final String? errorText;
  final bool isLoading;
  final bool showBookedCount;
  final int crossAxisCount;

  static String periodLabel(BookingLocalizations l10n, String code) =>
      switch (code) {
        SlotSessionModel.morning => l10n.periodMorning,
        SlotSessionModel.afternoon => l10n.periodAfternoon,
        SlotSessionModel.evening => l10n.periodEvening,
        _ => code,
      };

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l10n = BookingLocalizations.of(context);

    if (isLoading) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: t.space(100)),
        child: const Center(child: CircularProgressIndicator.adaptive()),
      );
    }

    final visible = [
      for (final g in groups)
        if (g.slots.isNotEmpty) g,
    ];
    if (visible.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: t.space(50)),
        child: Text(
          l10n.timeSlotEmpty,
          style: t.text.bodySmallEmphasis.copyWith(
            color: t.color.textPrimary.withValues(alpha: 0.5),
          ),
        ),
      );
    }

    final name = formControlName;
    if (name == null) {
      return _groups(context, visible, onSelect: onSlotSelected);
    }
    return ReactiveValueListenableBuilder<String>(
      formControlName: name,
      builder: (context, control, _) => _groups(
        context,
        visible,
        errorText: control.touched && control.hasErrors
            ? errorText ?? l10n.timeSlotRequired
            : null,
        onSelect: (slot) {
          control.value = slot.formattedTime;
          onSlotSelected(slot);
        },
      ),
    );
  }

  Widget _groups(
    BuildContext context,
    List<SlotPeriodGroup> visible, {
    required ValueChanged<TimeSlotModel> onSelect,
    String? errorText,
  }) {
    final t = context.tokens;
    final l10n = BookingLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final group in visible) ...[
          _PeriodHeader(
            code: group.code,
            label: periodLabel(l10n, group.code),
            session: group.session,
          ),
          SizedBox(height: t.space(75)),
          _TimeSlotGrid(
            crossAxisCount: crossAxisCount,
            items: group.slots,
            selectedSlot: selectedSlot,
            showBookedCount: showBookedCount,
            onSelect: onSelect,
          ),
          SizedBox(height: t.space(100)),
        ],
        if (errorText != null)
          Padding(
            padding: EdgeInsets.only(top: t.space(37)),
            child: Text(
              errorText,
              style: t.text.caption.copyWith(color: t.color.textError),
            ),
          ),
      ],
    );
  }
}

/// Session icon + name + opening hours, and a crowded / full tag.
class _PeriodHeader extends StatelessWidget {
  const _PeriodHeader({required this.code, required this.label, this.session});

  final String code;
  final String label;
  final SlotSessionModel? session;

  static IconData _icon(String code) => switch (code) {
    SlotSessionModel.afternoon => Icons.wb_twilight_rounded,
    SlotSessionModel.evening => Icons.nights_stay_outlined,
    _ => Icons.wb_sunny_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l10n = BookingLocalizations.of(context);
    final info = session;
    final start = hhmm(info?.startTime ?? '');
    final end = hhmm(info?.endTime ?? '');

    final (capacityText, capacityTone) = switch (info) {
      final s? when s.isFull => (l10n.sessionFull, AppTone.error),
      final s? when s.isCrowded => (l10n.sessionCrowded, AppTone.warning),
      _ => (null, AppTone.neutral),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: t.space(400),
              height: t.space(400),
              decoration: BoxDecoration(
                color: t.color.interactivePrimaryTonalBg,
                shape: BoxShape.circle,
              ),
              child: Icon(_icon(code), size: 20, color: t.color.iconBrand),
            ),
            SizedBox(width: t.space(75)),
            Text(
              label,
              style: t.text.bodyEmphasis.copyWith(color: t.color.textPrimary),
            ),
            if (start.isNotEmpty && end.isNotEmpty) ...[
              SizedBox(width: t.space.sm),
              Text(
                '$start – $end',
                style: t.text.bodySmall.copyWith(color: t.color.textSecondary),
              ),
            ],
          ],
        ),
        if (capacityText != null) ...[
          SizedBox(height: t.space.sm),
          AppStatusBadge(label: capacityText, tone: capacityTone),
        ],
      ],
    );
  }
}

class _TimeSlotGrid extends StatelessWidget {
  const _TimeSlotGrid({
    required this.crossAxisCount,
    required this.items,
    required this.selectedSlot,
    required this.onSelect,
    required this.showBookedCount,
  });

  final int crossAxisCount;
  final List<TimeSlotModel> items;
  final TimeSlotModel? selectedSlot;
  final ValueChanged<TimeSlotModel> onSelect;
  final bool showBookedCount;

  @override
  Widget build(BuildContext context) {
    final gap = context.tokens.space.sm;
    // Wrap instead of a fixed-height grid: chips grow with large text, min 48
    // high for the touch target.
    return LayoutBuilder(
      builder: (context, constraints) {
        final chipWidth =
            (constraints.maxWidth - gap * (crossAxisCount - 1)) /
            crossAxisCount;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final item in items)
              SizedBox(
                width: chipWidth,
                child: _TimeSlotChip(
                  item: item,
                  isSelected: selectedSlot?.id == item.id,
                  showBookedCount: showBookedCount,
                  onTap: item.isSelectable ? () => onSelect(item) : null,
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Visual state of a slot chip; also drawn by [SlotLegend].
enum _ChipLook { available, selected, past, full }

({Color bg, Color border, Color text, Color tag}) _colors(
  TokenColors c,
  _ChipLook look,
) => switch (look) {
  _ChipLook.available => (
    bg: c.surfaceDefault,
    border: c.borderSubtle,
    text: c.textPrimary,
    tag: c.textSecondary,
  ),
  _ChipLook.selected => (
    bg: c.interactivePrimary,
    border: c.interactivePrimary,
    text: c.textOnColor,
    tag: c.textOnColor,
  ),
  // Outline only: a filled grey would vanish on grey screen backgrounds.
  _ChipLook.past => (
    bg: Colors.transparent,
    border: c.borderSubtle,
    text: c.textDisabled,
    tag: c.textDisabled,
  ),
  _ChipLook.full => (
    bg: c.surfaceContainerHigh,
    border: Colors.transparent,
    text: c.textTertiary,
    tag: c.textTertiary,
  ),
};

class _TimeSlotChip extends StatelessWidget {
  const _TimeSlotChip({
    required this.item,
    required this.isSelected,
    required this.onTap,
    required this.showBookedCount,
  });

  final TimeSlotModel item;
  final bool isSelected;
  final VoidCallback? onTap;
  final bool showBookedCount;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l10n = BookingLocalizations.of(context);
    // Past wins over selected: a kept selection may have passed meanwhile.
    final look = item.past
        ? _ChipLook.past
        : isSelected
        ? _ChipLook.selected
        : !item.isSelectable
        ? _ChipLook.full
        : _ChipLook.available;
    final c = _colors(t.color, look);
    final tag = switch (look) {
      _ChipLook.full => l10n.slotFullTag,
      _ChipLook.past => null,
      _ when showBookedCount && item.bookedCount > 0 => l10n.slotBookedCount(
        item.bookedCount,
      ),
      _ => null,
    };

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(t.radius.lg),
    );
    return Material(
      color: c.bg,
      shape: shape.copyWith(side: BorderSide(color: c.border)),
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: t.space(500)),
          child: Padding(
            padding: EdgeInsets.all(t.space.xs),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.formattedTime,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: t.text.bodySmallEmphasis.copyWith(
                    color: c.text,
                    decoration: look == _ChipLook.past
                        ? TextDecoration.lineThrough
                        : null,
                    decorationColor: c.text,
                  ),
                ),
                if (tag != null)
                  Text(
                    tag,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: t.text.caption.copyWith(color: c.tag),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Legend under the grid: one swatch per chip look.
class SlotLegend extends StatelessWidget {
  const SlotLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l10n = BookingLocalizations.of(context);
    Widget item(_ChipLook look, String label) {
      final c = _colors(t.color, look);
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: t.space(75),
            height: t.space(75),
            decoration: BoxDecoration(
              color: c.bg,
              borderRadius: BorderRadius.circular(t.radius.sm),
              border: Border.all(
                color: look == _ChipLook.available
                    ? t.color.borderStrong
                    : c.border,
              ),
            ),
          ),
          SizedBox(width: t.space(37)),
          Text(
            label,
            style: t.text.caption.copyWith(color: t.color.textSecondary),
          ),
        ],
      );
    }

    return Wrap(
      spacing: t.space.md,
      runSpacing: t.space.xs,
      children: [
        item(_ChipLook.available, l10n.legendAvailable),
        item(_ChipLook.selected, l10n.legendSelected),
        item(_ChipLook.past, l10n.legendPast),
      ],
    );
  }
}
