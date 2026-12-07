import 'package:booking_ui/booking_ui.dart';
import 'package:flutter/material.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:utils/utils.dart';

import 'appointment_badges.dart';
import 'appointment_labels.dart';

/// One row of the staff list.
class CskhAppointmentCard extends StatelessWidget {
  const CskhAppointmentCard({required this.item, this.onTap, super.key});

  final AppointmentModel item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final cancelled = item.status == AppointmentStatus.cancelled;
    final cancelReason = cancelled ? item.cancelReason?.trim() ?? '' : '';
    String opt(String? s) => s?.trim() ?? '';
    return Material(
      color: t.color.surfaceDefault,
      borderRadius: BorderRadius.circular(t.radius.lg),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(t.radius.lg),
        child: Container(
          padding: EdgeInsets.all(t.space.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(t.radius.lg),
            border: Border.all(color: t.color.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.appointmentCode,
                      style: t.text.bodyEmphasis.copyWith(
                        color: t.color.interactivePrimary,
                      ),
                    ),
                  ),
                  AppointmentStatusBadge.of(item),
                ],
              ),
              SizedBox(height: t.space.xs),
              CskhAppointmentBadges(item: item),
              const Divider(height: 16),
              InfoRow(
                icon: Icons.person_outline,
                label: 'Người khám',
                value: item.patientFullName,
              ),
              InfoRow(
                icon: Icons.phone_outlined,
                label: 'Số điện thoại',
                value: item.isUserDeleted
                    ? ''
                    : PhoneFormatter.display(item.patientPhone),
              ),
              InfoRow(
                icon: Icons.event_outlined,
                label: 'Ngày khám',
                value: item.visitLabel,
              ),
              InfoRow(
                icon: Icons.local_hospital_outlined,
                label: 'Cơ sở',
                value: item.facilityName,
              ),
              if (opt(item.specialtyName).isNotEmpty)
                InfoRow(
                  icon: Icons.medical_services_outlined,
                  label: 'Chuyên khoa',
                  value: opt(item.specialtyName),
                ),
              if (opt(item.serviceName).isNotEmpty)
                InfoRow(
                  icon: Icons.assignment_outlined,
                  label: 'Dịch vụ',
                  value: opt(item.serviceName),
                ),
              if (opt(item.doctorName).isNotEmpty)
                InfoRow(
                  icon: Icons.person_pin_outlined,
                  label: 'Bác sĩ',
                  value: opt(item.doctorName),
                ),
              if (opt(item.reason).isNotEmpty)
                InfoRow(
                  icon: Icons.description_outlined,
                  label: 'Lý do khám',
                  value: opt(item.reason),
                  maxLines: 3,
                ),
              if (cancelReason.isNotEmpty)
                InfoRow(
                  icon: Icons.comment_outlined,
                  label: 'Lý do huỷ',
                  value: cancelReason,
                  maxLines: 2,
                ),
              if (item.micomPushStatus != null) ...[
                SizedBox(height: t.space.xs),
                MicomStatusBadge(status: item.micomPushStatus),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
