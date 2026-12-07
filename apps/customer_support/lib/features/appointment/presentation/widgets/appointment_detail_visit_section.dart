import 'package:flutter/material.dart';
import 'package:repositories/repositories.dart';

import 'appointment_badges.dart';
import 'appointment_labels.dart';

/// Facility, service and visit time.
class AppointmentDetailVisitSection extends StatelessWidget {
  const AppointmentDetailVisitSection({required this.item, super.key});

  final AppointmentModel item;

  @override
  Widget build(BuildContext context) {
    final time = item.endTime.isEmpty
        ? item.formattedTime
        : '${item.formattedTime} – ${hhmm(item.endTime)}';
    final date = item.appointmentDate == null
        ? ''
        : formatDay(item.appointmentDate!);
    return SectionCard(
      title: 'Thông tin khám',
      children: [
        InfoRow(
          icon: Icons.local_hospital_outlined,
          label: 'Cơ sở',
          value: item.facilityName,
        ),
        if (item.specialtyName.trimmed.isNotEmpty)
          InfoRow(
            icon: Icons.medical_services_outlined,
            label: 'Chuyên khoa',
            value: item.specialtyName.trimmed,
          ),
        if (item.serviceName.trimmed.isNotEmpty)
          InfoRow(
            icon: Icons.assignment_outlined,
            label: 'Dịch vụ',
            value: item.serviceName.trimmed,
          ),
        if (item.doctorName.trimmed.isNotEmpty)
          InfoRow(
            icon: Icons.person_pin_outlined,
            label: 'Bác sĩ',
            value: item.doctorName.trimmed,
          ),
        InfoRow(
          icon: Icons.event_outlined,
          label: 'Ngày khám',
          value: time.isEmpty ? date : '$date ($time)',
        ),
        InfoRow(
          icon: Icons.description_outlined,
          label: 'Lý do khám',
          value: item.reason.trimmed,
        ),
        if (item.cskhNote.trimmed.isNotEmpty)
          InfoRow(
            icon: Icons.sticky_note_2_outlined,
            label: 'Ghi chú CSKH',
            value: item.cskhNote.trimmed,
          ),
      ],
    );
  }
}
