import 'package:core/core.dart';

/// Appointment and MICOM push error codes.
abstract final class AppointmentErrorCodes {
  static const slotClosed = 'SLOT_CLOSED';
  static const slotFull = 'SLOT_FULL';
  static const duplicateAppointment = 'DUPLICATE_APPOINTMENT';
  static const appointmentNotCancellable = 'APPOINTMENT_NOT_CANCELLABLE';
  static const micomPushNotWaiting = 'MICOM_PUSH_NOT_WAITING';
  static const micomPushBusy = 'MICOM_PUSH_BUSY';
  static const micomPushDisabled = 'MICOM_PUSH_DISABLED';
  static const micomPushedFacilityLocked = 'MICOM_PUSHED_FACILITY_LOCKED';

  /// Booking refused because of the slot: reload free slots, pick another.
  static bool isSlotConflict(String? code) =>
      code == slotClosed || code == slotFull;

  /// User-facing text and retry flags; call once at startup.
  static void register() {
    ErrorMessages.register(
      fallbacks: {
        slotClosed:
            'Khung giờ này đã qua hoặc cơ sở không nhận lịch vào giờ này, '
            'vui lòng chọn giờ khác',
        slotFull: 'Ca này đã đủ chỗ, vui lòng chọn ca khác',
        micomPushNotWaiting:
            'Lịch không còn chờ chọn hồ sơ, danh sách sẽ được tải lại',
        micomPushedFacilityLocked:
            'Lịch đã đẩy sang MICOM: không đổi được cơ sở — '
            'huỷ lịch này và đặt lịch mới',
      },
    );
    ErrorCodes.retryCodes.add(micomPushBusy);
  }
}
