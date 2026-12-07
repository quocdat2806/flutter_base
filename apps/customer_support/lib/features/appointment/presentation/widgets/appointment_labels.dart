import 'package:booking_ui/booking_ui.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../data/appointment_model_x.dart';
import '../../data/cskh_appointment_filter.dart';

/// Status tabs of the list; `null` = all.
const cskhStatusTabs = <AppointmentStatus?>[
  null,
  AppointmentStatus.booked,
  AppointmentStatus.accepted,
  AppointmentStatus.confirmed,
  AppointmentStatus.waitingForExam,
  AppointmentStatus.cancelled,
];

String statusLabel(BuildContext context, AppointmentStatus? status) {
  if (status == null) return 'Tất cả';
  final display = AppointmentDisplayStatus.of(status, null);
  return display?.label(BookingLocalizations.of(context)) ?? status.apiValue;
}

extension CskhSortLabel on CskhAppointmentSort {
  String get label => switch (this) {
    CskhAppointmentSort.appointmentTime => 'Giờ khám',
    CskhAppointmentSort.createdDesc => 'Mới đặt trước',
  };
}

extension CskhDateTypeLabel on CskhDateType {
  String get label => switch (this) {
    CskhDateType.appointment => 'Ngày khám',
    CskhDateType.created => 'Ngày tạo',
  };
}

extension MicomPushStatusLabel on MicomPushStatus {
  String get label => switch (this) {
    MicomPushStatus.pending => 'Chờ đẩy sang MICOM',
    MicomPushStatus.sent => 'Đã đẩy sang MICOM',
    MicomPushStatus.waitingPatient => 'Chờ chọn hồ sơ MICOM',
    MicomPushStatus.failed => 'Đẩy MICOM thất bại',
    MicomPushStatus.skippedCancelled => 'Không đẩy (lịch đã huỷ)',
    MicomPushStatus.unknown => 'Không rõ',
  };

  AppTone get tone => switch (this) {
    MicomPushStatus.sent || MicomPushStatus.pending => AppTone.success,
    MicomPushStatus.waitingPatient => AppTone.warning,
    MicomPushStatus.failed => AppTone.error,
    _ => AppTone.neutral,
  };
}

final _time = DateFormat('dd/MM/yyyy (HH:mm)');
final _day = DateFormat('dd/MM/yyyy');

/// `dd/MM/yyyy (HH:mm)` in local time.
String formatStaffTime(DateTime t) => _time.format(t.toLocal());

String formatDay(DateTime d) => _day.format(d);

extension CskhAppointmentDisplay on AppointmentModel {
  /// `dd/MM/yyyy (HH:mm)` of the visit; only the start time is shown.
  String get visitLabel {
    final date = appointmentDate == null ? '' : formatDay(appointmentDate!);
    return startTime.isEmpty ? date : '$date ($formattedTime)';
  }

  /// `Nam` / `Nữ` / `Khác`, empty when unknown.
  String get patientGenderLabel => switch (patientGender?.trim().toUpperCase()) {
    'MALE' => 'Nam',
    'FEMALE' => 'Nữ',
    'OTHER' => 'Khác',
    _ => '',
  };

  String? get cancelledByLabel => switch (cancelledByPatient) {
    true => 'Người bệnh',
    false => 'Chăm sóc khách hàng',
    null => null,
  };

  /// Why the end-of-day job set the status; `null` when it did not.
  String? get autoStatusLabel {
    if (!isAutoStatus) return null;
    if (waitingStatus == WaitingStatus.missed) {
      return 'Tự động cuối ngày: MICOM không có tiếp đón';
    }
    return status == AppointmentStatus.waitingForExam
        ? 'Tự động cuối ngày: có tiếp đón MICOM'
        : null;
  }

  /// Label of who handles it, `null` when nobody does.
  String? get claimLabel {
    final name = acceptedByName?.trim() ?? '';
    return switch (claimState) {
      CskhClaimState.mine => 'Tôi đang hỗ trợ',
      CskhClaimState.other => 'Đang hỗ trợ: $name',
      CskhClaimState.free when acceptedByMe => 'Tôi tiếp nhận',
      CskhClaimState.free when name.isNotEmpty => 'Tiếp nhận: $name',
      CskhClaimState.free => null,
    };
  }
}

/// `trim()` on nullable text; `null` ⇒ empty.
extension CskhTrimmedText on String? {
  String get trimmed => this?.trim() ?? '';
}
