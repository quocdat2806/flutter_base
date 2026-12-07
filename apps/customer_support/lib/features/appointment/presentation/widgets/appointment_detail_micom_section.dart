import 'package:flutter/material.dart';
import 'package:repositories/repositories.dart';

import 'appointment_badges.dart';
import 'appointment_labels.dart';

/// MICOM push state and ids.
class AppointmentDetailMicomSection extends StatelessWidget {
  const AppointmentDetailMicomSection({required this.item, super.key});

  final AppointmentModel item;

  @override
  Widget build(BuildContext context) {
    final status = item.micomPushStatus;
    return SectionCard(
      title: 'MICOM',
      children: [
        InfoRow(
          icon: Icons.sync_alt,
          label: 'Đẩy sang MICOM',
          value: status == null ? 'Chưa đẩy' : '',
          valueWidget: status == null ? null : MicomStatusBadge(status: status),
        ),
        if (item.micomRelid.trimmed.isNotEmpty)
          InfoRow(
            icon: Icons.confirmation_number_outlined,
            label: 'Phiếu hẹn',
            value: item.micomRelid.trimmed,
          ),
        if (item.visitRegid case final regid?)
          InfoRow(
            icon: Icons.assignment_ind_outlined,
            label: 'Lượt khám',
            value: regid,
          ),
        if (item.micomPushReason.trimmed.isNotEmpty)
          InfoRow(
            icon: Icons.info_outline,
            label: 'Lý do',
            value: item.micomPushReason.trimmed,
          ),
      ],
    );
  }
}
