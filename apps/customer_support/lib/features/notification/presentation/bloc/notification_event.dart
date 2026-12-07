part of 'notification_bloc.dart';

@freezed
sealed class NotificationEvent with _$NotificationEvent {
  /// Tải trang đầu rồi số chưa đọc. [completer] (nếu có) xong khi cả hai xong —
  /// cho kéo làm mới chờ.
  const factory NotificationEvent.loadRequested({
    Completer<void>? completer,
  }) = NotificationLoadRequested;

  const factory NotificationEvent.loadMoreRequested() =
      NotificationLoadMoreRequested;

  const factory NotificationEvent.unreadOnlyChanged(bool value) =
      NotificationUnreadOnlyChanged;

  const factory NotificationEvent.unreadCountRequested() =
      NotificationUnreadCountRequested;

  /// Đánh dấu đã đọc (`MICOM_FIX_*` ⇒ `resolve`).
  const factory NotificationEvent.markReadRequested(
    StaffNotificationModel notification,
  ) = NotificationMarkReadRequested;

  /// Mở lịch hẹn của thông báo.
  const factory NotificationEvent.opened(
    StaffNotificationModel notification,
  ) = NotificationOpened;

  const factory NotificationEvent.appointmentHandled() =
      NotificationAppointmentHandled;

  const factory NotificationEvent.markAllReadRequested() =
      NotificationMarkAllReadRequested;
}
