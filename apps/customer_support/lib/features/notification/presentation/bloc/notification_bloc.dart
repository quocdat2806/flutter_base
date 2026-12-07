import 'dart:async';

import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:repositories/repositories.dart';

import '../../data/notification_repository.dart';
import '../../data/staff_notification_model.dart';

part 'notification_bloc.freezed.dart';
part 'notification_event.dart';
part 'notification_state.dart';

/// Màn "Thông báo CSKH": danh sách mọi cơ sở, lọc chưa đọc, đọc hết, mở lịch
/// hẹn liên quan. Một bloc cho cả khung (tab + badge số chưa đọc).
final class NotificationBloc
    extends Bloc<NotificationEvent, NotificationState> {
  NotificationBloc(this._repository, this._appointments)
    : super(const NotificationState()) {
    on<NotificationLoadRequested>(_onLoadRequested);
    on<NotificationLoadMoreRequested>(_onLoadMoreRequested);
    on<NotificationUnreadOnlyChanged>(_onUnreadOnlyChanged);
    on<NotificationUnreadCountRequested>(
      (_, emit) => _refreshUnreadCount(emit),
    );
    on<NotificationMarkReadRequested>(
      (event, emit) => _markRead(event.notification, emit),
    );
    on<NotificationOpened>(_onOpened);
    on<NotificationAppointmentHandled>(_onAppointmentHandled);
    on<NotificationMarkAllReadRequested>(_onMarkAllReadRequested);
  }

  static const int pageSize = 20;

  final NotificationRepository _repository;
  final AppointmentRepository _appointments;

  Future<void> _onLoadRequested(
    NotificationLoadRequested event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      await _load(emit);
    } finally {
      event.completer?.complete();
    }
  }

  Future<void> _load(Emitter<NotificationState> emit) async {
    emit(state.copyWith(status: LoadStatus.loading, errorMessage: null));
    final result = await _repository.getNotifications(
      unreadOnly: state.unreadOnly,
    );
    if (emit.isDone) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: LoadStatus.error,
          errorMessage: failure.displayMessage,
        ),
      ),
      (page) => emit(
        state.copyWith(
          status: LoadStatus.success,
          items: page.items,
          nextPage: page.nextPage,
          hasMore: page.hasMore,
        ),
      ),
    );
    await _refreshUnreadCount(emit);
  }

  Future<void> _onLoadMoreRequested(
    NotificationLoadMoreRequested event,
    Emitter<NotificationState> emit,
  ) async {
    if (!state.hasMore ||
        state.isLoadingMore ||
        state.status == LoadStatus.loading) {
      return;
    }
    emit(state.copyWith(isLoadingMore: true));
    // "Chưa đọc": dòng vừa đọc/resolve đã rời tập kết quả trên server ⇒ tính trang
    // theo số dòng đang có, không theo `nextPage` (bỏ sót nhiệm vụ MICOM_FIX_*).
    final nextPage = state.unreadOnly
        ? state.items.length ~/ pageSize + 1
        : state.nextPage;
    final result = await _repository.getNotifications(
      unreadOnly: state.unreadOnly,
      page: nextPage,
    );
    if (emit.isDone) return;
    result.fold((_) => emit(state.copyWith(isLoadingMore: false)), (page) {
      final known = {for (final item in state.items) item.id};
      emit(
        state.copyWith(
          isLoadingMore: false,
          items: [
            ...state.items,
            ...page.items.where((n) => !known.contains(n.id)),
          ],
          nextPage: page.nextPage,
          hasMore: page.hasMore,
        ),
      );
    });
  }

  Future<void> _onUnreadOnlyChanged(
    NotificationUnreadOnlyChanged event,
    Emitter<NotificationState> emit,
  ) async {
    if (event.value == state.unreadOnly) return;
    emit(state.copyWith(unreadOnly: event.value));
    await _load(emit);
  }

  Future<void> _refreshUnreadCount(Emitter<NotificationState> emit) async {
    final result = await _repository.getUnreadCount();
    if (emit.isDone) return;
    result.fold((_) {}, (count) => emit(state.copyWith(unreadCount: count)));
  }

  /// Đánh dấu đã đọc. Với `MICOM_FIX_*` = đã sửa xong trên MICOM ⇒ `resolve`
  /// (đóng nhiệm vụ cho MỌI nhân viên).
  Future<void> _markRead(
    StaffNotificationModel notification,
    Emitter<NotificationState> emit,
  ) async {
    if (notification.read) return;
    final result = notification.isMicomFixTask
        ? await _repository.resolve(notification.id)
        : await _repository.markRead(notification.id);
    if (emit.isDone) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          message: failure.displayMessage,
          messageSeq: state.messageSeq + 1,
        ),
      ),
      (_) => emit(
        state.copyWith(
          items: state.unreadOnly
              ? state.items.where((n) => n.id != notification.id).toList()
              : [
                  for (final n in state.items)
                    n.id == notification.id ? n.copyWith(read: true) : n,
                ],
          unreadCount: state.unreadCount > 0 ? state.unreadCount - 1 : 0,
        ),
      ),
    );
  }

  /// Mở lịch hẹn của thông báo. Nhiệm vụ sửa MICOM không tự đánh dấu đã đọc
  /// (đọc = đã sửa xong); loại khác đánh dấu luôn.
  Future<void> _onOpened(
    NotificationOpened event,
    Emitter<NotificationState> emit,
  ) async {
    final notification = event.notification;
    if (!notification.isMicomFixTask) await _markRead(notification, emit);
    final appointmentId = notification.appointmentId;
    if (appointmentId == null || appointmentId <= 0 || emit.isDone) return;
    emit(state.copyWith(openingId: notification.id));
    final result = await _appointments.getAppointment(appointmentId);
    if (emit.isDone) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          openingId: null,
          message: failure.displayMessage,
          messageSeq: state.messageSeq + 1,
        ),
      ),
      (appointment) =>
          emit(state.copyWith(openingId: null, appointmentToOpen: appointment)),
    );
  }

  void _onAppointmentHandled(
    NotificationAppointmentHandled event,
    Emitter<NotificationState> emit,
  ) {
    if (state.appointmentToOpen != null) {
      emit(state.copyWith(appointmentToOpen: null));
    }
  }

  Future<void> _onMarkAllReadRequested(
    NotificationMarkAllReadRequested event,
    Emitter<NotificationState> emit,
  ) async {
    final result = await _repository.markAllRead();
    if (emit.isDone) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          message: failure.displayMessage,
          messageSeq: state.messageSeq + 1,
        ),
      ),
      (_) => emit(
        state.copyWith(
          // "Đọc hết" không đóng nhiệm vụ MICOM_FIX_* (việc chung).
          items: state.unreadOnly
              ? state.items.where((n) => n.isMicomFixTask && !n.read).toList()
              : [
                  for (final n in state.items)
                    n.read || n.isMicomFixTask ? n : n.copyWith(read: true),
                ],
          unreadCount: state.items
              .where((n) => n.isMicomFixTask && !n.read)
              .length,
        ),
      ),
    );
    await _refreshUnreadCount(emit);
  }
}
