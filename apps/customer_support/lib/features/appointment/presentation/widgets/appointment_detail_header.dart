import 'package:flutter/material.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

import 'appointment_badges.dart';
import 'appointment_labels.dart';
import 'status_style.dart';

/// Top summary of the appointment: code and status. The visit time lives in
/// the "Thông tin khám" section, so it is not repeated here.
class AppointmentDetailHeader extends StatelessWidget {
  const AppointmentDetailHeader({required this.item, super.key});

  final AppointmentModel item;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final c = t.color;
    final statusColor = StatusStyle.colorOf(
      context,
      item.status,
      waitingStatus: item.waitingStatus,
    );
    final statusLabel = item.waitingStatus == WaitingStatus.missed
        ? StatusStyle.missedLabel
        : StatusStyle.labelOf(item.status);
    final hasBadges =
        item.isBookedByStaff ||
        item.claimLabel != null ||
        item.autoStatusLabel != null;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(t.space.md),
      decoration: BoxDecoration(
        color: c.interactivePrimary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(t.radius.lg),
        border: Border.all(color: c.interactivePrimary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  item.appointmentCode,
                  style: t.text.title.copyWith(
                    color: c.interactivePrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (statusLabel.isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: t.space.sm,
                    vertical: t.space.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(t.radius.full),
                  ),
                  child: Text(
                    statusLabel,
                    style: t.text.caption.copyWith(
                      color: c.textOnColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          if (hasBadges) ...[
            SizedBox(height: t.space.xs),
            CskhAppointmentBadges(item: item),
          ],
        ],
      ),
    );
  }
}
