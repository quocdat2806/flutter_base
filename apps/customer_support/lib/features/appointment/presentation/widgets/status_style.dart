import 'package:flutter/material.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

/// Nhãn + màu trạng thái lịch hẹn cho màn CSKH (thẻ tổng quan, danh sách lịch
/// cần xử lý). Nhãn khác màn bệnh nhân (`ACCEPTED` = "Đang chăm sóc"…).
class StatusStyle {
  const StatusStyle(this.label, this.color);

  final String label;
  final Color color;

  static const missedLabel = 'Bị nhỡ';

  /// Màu theo trạng thái; [waitingStatus] = `missed` ⇒ màu nhỡ.
  static Color colorOf(
    BuildContext context,
    AppointmentStatus status, {
    WaitingStatus? waitingStatus,
  }) {
    final t = context.tokens;
    if (waitingStatus == WaitingStatus.missed) return Colors.orange.shade700;
    return switch (status) {
      AppointmentStatus.booked => t.color.feedbackWarningStrong,
      AppointmentStatus.accepted => t.color.feedbackInfoStrong,
      AppointmentStatus.confirmed => t.color.interactivePrimary,
      AppointmentStatus.waitingForExam => t.color.categoryPurpleText,
      AppointmentStatus.cancelled => t.color.feedbackDangerStrong,
      AppointmentStatus.unknown => t.color.textSecondary,
    };
  }

  static String labelOf(AppointmentStatus status) => switch (status) {
    AppointmentStatus.booked => 'Chờ tiếp nhận',
    AppointmentStatus.accepted => 'Đang chăm sóc',
    AppointmentStatus.confirmed => 'Đã xác nhận',
    AppointmentStatus.waitingForExam => 'Đã đến khám',
    AppointmentStatus.cancelled => 'Đã huỷ',
    AppointmentStatus.unknown => '',
  };
}
