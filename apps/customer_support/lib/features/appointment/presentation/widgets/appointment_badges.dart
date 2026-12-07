import 'package:booking_ui/booking_ui.dart';
import 'package:flutter/material.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../data/appointment_model_x.dart';
import 'appointment_labels.dart';

/// Booked-by-staff, who handles it, and why the status was set
/// automatically. Empty when none applies.
class CskhAppointmentBadges extends StatelessWidget {
  const CskhAppointmentBadges({required this.item, super.key});

  final AppointmentModel item;

  @override
  Widget build(BuildContext context) {
    final claim = item.claimLabel;
    final auto = item.autoStatusLabel;
    if (!item.isBookedByStaff && claim == null && auto == null) {
      return const SizedBox.shrink();
    }
    final t = context.tokens;
    return Wrap(
      spacing: t.space.xs,
      runSpacing: t.space.xs,
      children: [
        if (item.isBookedByStaff) const StaffBookedBadge(),
        if (claim != null)
          AppStatusBadge(
            label: claim,
            tone: item.claimState == CskhClaimState.free
                ? AppTone.neutral
                : AppTone.primary,
            icon: switch (item.claimState) {
              CskhClaimState.mine => Icons.headset_mic_outlined,
              CskhClaimState.other => Icons.lock_outline,
              CskhClaimState.free => Icons.how_to_reg_outlined,
            },
          ),
        if (auto != null)
          AppStatusBadge(
            label: auto,
            tone: AppTone.info,
            icon: Icons.autorenew,
          ),
      ],
    );
  }
}

/// Icon, fixed-width label, value. Blank values show a dash.
class InfoRow extends StatelessWidget {
  const InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.iconSize = 22,
    this.maxLines,
    this.trailing,
    this.valueColor,
    this.valueWidget,
    super.key,
  });

  final IconData icon;
  final double iconSize;
  final String label;
  final String value;
  final int? maxLines;
  final Widget? trailing;
  final Color? valueColor;

  /// Replaces the [value] text when provided (e.g. a status badge).
  final Widget? valueWidget;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final v = value.trim();
    return Padding(
      padding: EdgeInsets.symmetric(vertical: t.space.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: iconSize,
            color: t.color.interactivePrimary,
          ),
          SizedBox(width: t.space.sm),
          SizedBox(
            width: 104,
            child: Text(
              label,
              style: t.text.bodySmall.copyWith(color: t.color.textSecondary),
            ),
          ),
          Expanded(
            child:
                valueWidget ??
                Text(
                  v.isEmpty ? '—' : v,
                  maxLines: maxLines,
                  overflow: maxLines == null ? null : TextOverflow.ellipsis,
                  style: t.text.bodySmallEmphasis.copyWith(
                    color: valueColor ?? t.color.textPrimary,
                  ),
                ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// White rounded section.
class SectionCard extends StatelessWidget {
  const SectionCard({required this.children, this.title, super.key});

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title case final title?)
          Padding(
            padding: EdgeInsets.only(bottom: t.space.sm),
            child: Text(
              title,
              style: t.text.title.copyWith(color: t.color.textPrimary),
            ),
          ),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: t.space.md,
            vertical: t.space.sm,
          ),
          decoration: BoxDecoration(
            color: t.color.surfaceDefault,
            borderRadius: BorderRadius.circular(t.radius.lg),
            boxShadow: t.shadow(1),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

/// MICOM push status as a badge; nothing before the appointment is pushed.
class MicomStatusBadge extends StatelessWidget {
  const MicomStatusBadge({required this.status, super.key});

  final MicomPushStatus? status;

  @override
  Widget build(BuildContext context) {
    final s = status;
    if (s == null) return const SizedBox.shrink();
    return AppStatusBadge(label: s.label, tone: s.tone, icon: Icons.sync_alt);
  }
}
