import 'package:core/core.dart';

import 'staff_notification_model.dart';

/// Thông báo nhân viên CSKH: lịch mới + `overCapacity`, cảnh báo `MICOM_*`,
/// nhiệm vụ `MICOM_FIX_*`.
abstract interface class NotificationRepository {
  AsyncResult<Paginated<StaffNotificationModel>> getNotifications({
    bool unreadOnly = false,
    int? facilityId,
    int page = 1,
    int size = 20,
  });

  AsyncResult<int> getUnreadCount({int? facilityId});

  AsyncResult<void> markRead(int id);

  /// Đóng nhiệm vụ `MICOM_FIX_*` cho mọi nhân viên (đã xoá/sửa phiếu hẹn trên MICOM).
  AsyncResult<void> resolve(int id);

  /// [facilityId] `null` = mọi cơ sở.
  AsyncResult<void> markAllRead({int? facilityId});
}
