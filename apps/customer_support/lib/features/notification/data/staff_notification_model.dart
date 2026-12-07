import 'package:freezed_annotation/freezed_annotation.dart';

part 'staff_notification_model.freezed.dart';
part 'staff_notification_model.g.dart';

/// Loại thông báo nhân viên (`GET /cskh/notifications`).
abstract final class StaffNotificationType {
  static const String newBooking = 'NEW_BOOKING';
  static const String micomPatientReview = 'MICOM_PATIENT_REVIEW';
  static const String micomPushFailed = 'MICOM_PUSH_FAILED';
  static const String micomBookingChanged = 'MICOM_BOOKING_CHANGED';
  static const String micomLinkStale = 'MICOM_LINK_STALE';
  static const String kioskSupport = 'KIOSK_SUPPORT';

  /// Nhiệm vụ XOÁ phiếu hẹn trên MICOM sau khi CSKH huỷ lịch đã đẩy.
  static const String micomFixCancelled = 'MICOM_FIX_CANCELLED';

  /// Nhiệm vụ SỬA phiếu hẹn trên MICOM sau khi CSKH đổi ngày/giờ lịch đã đẩy.
  static const String micomFixRescheduled = 'MICOM_FIX_RESCHEDULED';

  static const Set<String> micomFixTasks = {micomFixCancelled, micomFixRescheduled};

  /// Bệnh nhân tự huỷ lịch BOOKED/ACCEPTED trên app — CSKH khỏi gọi xác nhận.
  static const String appointmentCancelled = 'APPOINTMENT_CANCELLED';

  /// Khách nhắn tin, hội thoại đang chờ người nhận.
  static const String chatWaiting = 'CHAT_WAITING';

  /// Khách chờ nhận quá 10 phút.
  static const String chatOverdue = 'CHAT_OVERDUE';
}

/// Thông báo cho nhân viên CSKH (`StaffNotificationDto`).
@freezed
abstract class StaffNotificationModel with _$StaffNotificationModel {
  const StaffNotificationModel._();

  const factory StaffNotificationModel({
    @Default(0) int id,
    int? facilityId,

    /// `null` với `MICOM_LINK_STALE`.
    int? appointmentId,
    String? type,
    @Default('') String message,
    String? patientName,
    String? patientPhone,
    String? appointmentCode,

    /// `dd/MM/yyyy`.
    String? appointmentDate,
    String? startTime,
    String? endTime,
    @JsonKey(fromJson: _parseBool) @Default(false) bool read,
    String? createdAt,

    /// PTNID liên quan (chỉ với `MICOM_LINK_STALE`).
    String? micomPtnid,

    /// Chỉ với `NEW_BOOKING`: lịch làm ca vượt sức chứa tham khảo.
    @JsonKey(fromJson: _parseBool) @Default(false) bool overCapacity,

    /// Phiếu hẹn cần xoá/sửa trên MICOM (luôn có với `MICOM_FIX_*`).
    String? micomRelid,

    /// Hội thoại chat của `CHAT_WAITING`.
    int? chatConversationId,
  }) = _StaffNotificationModel;

  factory StaffNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$StaffNotificationModelFromJson(json);

  String get normalizedType => type?.trim().toUpperCase() ?? '';

  /// Nhiệm vụ sửa phiếu hẹn trên MICOM — còn mở khi chưa đọc.
  bool get isMicomFixTask =>
      StaffNotificationType.micomFixTasks.contains(normalizedType);

  DateTime? get createdAtLocal => DateTime.tryParse(createdAt ?? '')?.toLocal();

  /// Tiêu đề theo loại.
  String get title => switch (normalizedType) {
    StaffNotificationType.newBooking =>
      overCapacity ? 'Lịch mới — ca vượt sức chứa' : 'Lịch hẹn mới',
    StaffNotificationType.micomPatientReview => 'Cần chọn hồ sơ MICOM',
    StaffNotificationType.micomPushFailed => 'Đẩy lịch sang MICOM thất bại',
    StaffNotificationType.micomBookingChanged => 'Phiếu hẹn MICOM bị sửa/xoá',
    StaffNotificationType.micomLinkStale =>
      'Liên kết trỏ tới hồ sơ MICOM đã xoá',
    StaffNotificationType.micomFixCancelled =>
      'Việc cần làm: XOÁ phiếu hẹn trên MICOM',
    StaffNotificationType.micomFixRescheduled =>
      'Việc cần làm: SỬA phiếu hẹn trên MICOM',
    StaffNotificationType.appointmentCancelled => 'Bệnh nhân tự huỷ lịch',
    StaffNotificationType.kioskSupport => 'Kios cần hỗ trợ',
    StaffNotificationType.chatWaiting => 'Khách đang chờ nhắn tin',
    StaffNotificationType.chatOverdue => 'Khách chờ chat quá 10 phút',
    '' => 'Thông báo',
    final String other => other,
  };

  /// Câu nhắc thao tác trên MICOM của nhiệm vụ `MICOM_FIX_*`; `null` với loại khác.
  String? get micomFixInstruction {
    final relid = micomRelid?.trim() ?? '';
    final target = relid.isEmpty ? 'phiếu hẹn' : 'phiếu hẹn $relid';
    return switch (normalizedType) {
      StaffNotificationType.micomFixCancelled =>
        'Xoá $target trên MICOM (lịch đã huỷ trên app)',
      StaffNotificationType.micomFixRescheduled =>
        'Sửa $target trên MICOM theo ngày giờ mới của lịch app',
      _ => null,
    };
  }
}

bool _parseBool(Object? json) => switch (json) {
  final bool b => b,
  final String s => s.trim().toLowerCase() == 'true',
  final num n => n != 0,
  _ => false,
};
