part of 'notification_bloc.dart';

@freezed
abstract class NotificationState with _$NotificationState {
  const NotificationState._();

  const factory NotificationState({
    @Default(LoadStatus.initial) LoadStatus status,
    @Default([]) List<StaffNotificationModel> items,

    /// Trang kế tiếp cần tải khi cuộn gần cuối (`Paginated.nextPage`).
    @Default(1) int nextPage,
    @Default(false) bool hasMore,
    @Default(false) bool isLoadingMore,

    /// Chỉ thông báo chưa đọc (nhiệm vụ `MICOM_FIX_*` còn mở = chưa đọc).
    @Default(false) bool unreadOnly,
    @Default(0) int unreadCount,
    String? errorMessage,
    int? openingId,

    /// Lịch hẹn cần mở (phát MỘT lần; màn hình gọi `appointmentHandled()`).
    AppointmentModel? appointmentToOpen,
    String? message,
    @Default(0) int messageSeq,
  }) = _NotificationState;
}
