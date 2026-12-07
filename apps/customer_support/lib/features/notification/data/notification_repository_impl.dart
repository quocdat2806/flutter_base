import 'package:api_client/api_client.dart';
import 'package:core/core.dart';
import 'package:repositories/repositories.dart';

import 'notification_repository.dart';
import 'staff_notification_model.dart';

final class NotificationEndpoints {
  const NotificationEndpoints({
    this.list = 'cskh/notifications',
    this.unreadCount = 'cskh/notifications/unread-count',
    this.read = 'cskh/notifications/{id}/read',
    this.resolve = 'cskh/notifications/{id}/resolve',
    this.readAll = 'cskh/notifications/read-all',
  });

  final String list;
  final String unreadCount;
  final String read;
  final String resolve;
  final String readAll;
}

final class NotificationRepositoryImpl
    with RepositoryMixin
    implements NotificationRepository {
  NotificationRepositoryImpl(
    this._api, {
    this.endpoints = const NotificationEndpoints(),
    this.shape = backendShape,
  });

  final ApiClient _api;
  final NotificationEndpoints endpoints;
  final ResponseShape shape;

  @override
  AsyncResult<Paginated<StaffNotificationModel>> getNotifications({
    bool unreadOnly = false,
    int? facilityId,
    int page = 1,
    int size = 20,
  }) => safeCall(
    () => _api.get(
      endpoints.list,
      query: {
        'facilityId': ?facilityId,
        if (unreadOnly) 'unreadOnly': true,
        ...shape.pageQuery(page: page, size: size),
      },
      decoder: shape.page(StaffNotificationModel.fromJson),
    ),
  );

  @override
  AsyncResult<int> getUnreadCount({int? facilityId}) => safeCall(
    () => _api.get(
      endpoints.unreadCount,
      query: {'facilityId': ?facilityId},
      decoder: _count,
    ),
  );

  @override
  AsyncResult<void> markRead(int id) => safeCall(
    () => _api.put(_path(endpoints.read, id), decoder: Decoders.none),
  );

  @override
  AsyncResult<void> resolve(int id) => safeCall(
    () => _api.put(_path(endpoints.resolve, id), decoder: Decoders.none),
  );

  @override
  AsyncResult<void> markAllRead({int? facilityId}) => safeCall(
    () => _api.put(
      endpoints.readAll,
      query: {'facilityId': ?facilityId},
      decoder: Decoders.none,
    ),
  );

  String _path(String template, int id) => template.replaceAll('{id}', '$id');

  /// `data` của `…/unread-count` là số; chuỗi số cũng nhận, còn lại ⇒ 0.
  int _count(Object? data) {
    final key = shape.dataKey ?? 'data';
    final value = (data as JsonMap)[key];
    return switch (value) {
      final num n => n.toInt(),
      final String s => int.tryParse(s.trim()) ?? 0,
      _ => 0,
    };
  }
}
