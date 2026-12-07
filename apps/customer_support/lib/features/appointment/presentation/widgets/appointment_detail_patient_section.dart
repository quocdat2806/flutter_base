import 'dart:async';

import 'package:flutter/material.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:utils/utils.dart';

import 'appointment_badges.dart';
import 'appointment_labels.dart';

/// Who the appointment is for; call or text the patient from here.
class AppointmentDetailPatientSection extends StatelessWidget {
  const AppointmentDetailPatientSection({required this.item, super.key});

  final AppointmentModel item;

  @override
  Widget build(BuildContext context) {
    final phone = item.isUserDeleted ? '' : item.patientPhone.trim();
    return SectionCard(
      title: 'Người khám',
      children: [
        InfoRow(
          icon: Icons.person_outline,
          label: 'Họ và tên',
          value: item.patientFullName,
        ),
        InfoRow(
          icon: Icons.cake_outlined,
          label: 'Ngày sinh',
          value: item.patientDob == null ? '' : formatDay(item.patientDob!),
        ),
        InfoRow(
          icon: Icons.wc_outlined,
          label: 'Giới tính',
          value: item.patientGenderLabel,
        ),
        InfoRow(
          icon: Icons.phone_outlined,
          label: 'Số điện thoại',
          value: PhoneFormatter.display(phone),
          trailing: phone.isEmpty
              ? null
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ContactAction(
                      key: const Key('cskh-call-patient'),
                      icon: Icons.phone,
                      tooltip: 'Gọi',
                      onPressed: () =>
                          unawaited(launchUrl(Uri(scheme: 'tel', path: phone))),
                    ),
                    _ContactAction(
                      key: const Key('cskh-message-patient'),
                      icon: Icons.chat_bubble_outline,
                      tooltip: 'Nhắn tin',
                      onPressed: () =>
                          unawaited(launchUrl(Uri(scheme: 'sms', path: phone))),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

/// Compact contact action (no filled container) at the same icon size as
/// the list rows.
class _ContactAction extends StatelessWidget {
  const _ContactAction({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      style: IconButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: const Size(32, 32),
        maximumSize: const Size(32, 32),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      icon: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: t.color.interactivePrimary,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: t.color.iconOnColor, size: 16),
      ),
    );
  }
}
