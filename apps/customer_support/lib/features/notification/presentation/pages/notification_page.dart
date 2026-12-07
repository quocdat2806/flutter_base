import 'dart:async';

import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:utils/utils.dart';

import '../../../../app/routes.dart';
import '../../data/staff_notification_model.dart';
import '../bloc/notification_bloc.dart';

/// Thông báo Chăm sóc khách hàng: lịch mới (kèm `overCapacity`), cảnh báo
/// `MICOM_*`, nhiệm vụ sửa phiếu hẹn `MICOM_FIX_*`. Bloc do
/// `NotificationScope` giữ cho cả khung — chỉ tự tải khi chưa tải lần nào.
class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBrandHeader(
      title: 'Thông báo',
      centerTitle: true,
      showBack: false,
      child: _NotificationList(),
    );
  }
}

class _NotificationList extends StatelessWidget {
  Future<void> _openAppointment(
    BuildContext context,
    NotificationState state,
  ) async {
    final bloc = context.read<NotificationBloc>();
    final appointment = state.appointmentToOpen!;
    bloc.add(const NotificationAppointmentHandled());
    await AppointmentDetailRoute(id: appointment.id, $extra: appointment)
        .push<void>(context);
    if (context.mounted) {
      bloc.add(const NotificationLoadRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<NotificationBloc, NotificationState>(
          listenWhen: (p, c) =>
              c.appointmentToOpen != null && p.appointmentToOpen == null,
          listener: (context, state) =>
              unawaited(_openAppointment(context, state)),
        ),
        BlocListener<NotificationBloc, NotificationState>(
          listenWhen: (p, c) =>
              p.messageSeq != c.messageSeq && c.message != null,
          listener: (context, state) => AppSnackbar.error(context, state.message!),
        ),
      ],
      child: BlocBuilder<NotificationBloc, NotificationState>(
        builder: (context, state) {
          final bloc = context.read<NotificationBloc>();
          return Column(
            children: [
              _Toolbar(
                unreadCount: state.unreadCount,
                unreadOnly: state.unreadOnly,
                onUnreadOnlyChanged: (value) =>
                    bloc.add(NotificationUnreadOnlyChanged(value)),
                onMarkAllRead: state.unreadCount > 0
                    ? () => bloc.add(const NotificationMarkAllReadRequested())
                    : null,
              ),
              Expanded(child: _body(context, state, bloc)),
            ],
          );
        },
      ),
    );
  }

  Widget _body(
    BuildContext context,
    NotificationState state,
    NotificationBloc bloc,
  ) {
    final t = context.tokens;
    if (state.status == LoadStatus.loading && state.items.isEmpty) {
      return Center(
        child: CircularProgressIndicator(color: t.color.interactivePrimary),
      );
    }
    if (state.status == LoadStatus.error && state.items.isEmpty) {
      return AppEmptyState(
        icon: Icons.error_outline,
        title: state.errorMessage ?? 'Không tải được thông báo',
        actionLabel: 'Thử lại',
        onAction: () => bloc.add(const NotificationLoadRequested()),
      );
    }
    if (state.items.isEmpty) {
      return AppEmptyState(
        icon: Icons.notifications_none,
        title: state.unreadOnly ? 'Không có thông báo chưa đọc' : 'Chưa có thông báo',
      );
    }
    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n.metrics.extentAfter < 400 && state.hasMore) {
          bloc.add(const NotificationLoadMoreRequested());
        }
        return false;
      },
      child: RefreshIndicator(
        onRefresh: () {
          final done = Completer<void>();
          bloc.add(NotificationLoadRequested(completer: done));
          return done.future;
        },
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            t.space.md,
            t.space.sm,
            t.space.md,
            t.space.lg,
          ),
          itemCount: state.items.length + 1,
          separatorBuilder: (_, _) => SizedBox(height: t.space.sm),
          itemBuilder: (context, index) {
            if (index < state.items.length) {
              final item = state.items[index];
              return StaffNotificationCard(
                item: item,
                isOpening: state.openingId == item.id,
                onTap: () => bloc.add(NotificationOpened(item)),
                onMarkDone: item.read
                    ? null
                    : () => bloc.add(NotificationMarkReadRequested(item)),
              );
            }
            if (state.isLoadingMore) {
              return const Center(child: CircularProgressIndicator());
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({
    required this.unreadCount,
    required this.unreadOnly,
    required this.onUnreadOnlyChanged,
    this.onMarkAllRead,
  });

  final int unreadCount;
  final bool unreadOnly;
  final ValueChanged<bool> onUnreadOnlyChanged;
  final VoidCallback? onMarkAllRead;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      padding: EdgeInsets.fromLTRB(t.space.md, t.space.sm, t.space.xs, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              unreadCount > 0 ? '$unreadCount chưa đọc' : 'Đã đọc hết',
              style: t.text.bodySmall.copyWith(
                fontWeight: FontWeight.w700,
                color: t.color.textPrimary,
              ),
            ),
          ),
          FilterChip(
            key: const Key('cskh-notification-unread-only'),
            label: const Text('Chưa đọc'),
            selected: unreadOnly,
            onSelected: onUnreadOnlyChanged,
            selectedColor: t.color.interactivePrimary.withValues(alpha: 0.15),
          ),
        ],
      ),
    );
  }
}

/// Thẻ một thông báo nhân viên; nhiệm vụ `MICOM_FIX_*` có mã phiếu hẹn (sao chép
/// được) và nút "Đã sửa trên MICOM".
class StaffNotificationCard extends StatelessWidget {
  const StaffNotificationCard({
    required this.item,
    required this.onTap,
    this.onMarkDone,
    this.isOpening = false,
    super.key,
  });

  final StaffNotificationModel item;
  final VoidCallback onTap;
  final VoidCallback? onMarkDone;
  final bool isOpening;

  Color _accent(BuildContext context) {
    final t = context.tokens;
    return switch (item.normalizedType) {
      StaffNotificationType.newBooking => item.overCapacity
          ? t.color.feedbackWarningStrong
          : t.color.interactivePrimary,
      StaffNotificationType.micomPatientReview => t.color.feedbackWarningStrong,
      StaffNotificationType.micomPushFailed ||
      StaffNotificationType.micomLinkStale => t.color.feedbackDangerStrong,
      StaffNotificationType.micomBookingChanged => t.color.feedbackInfoStrong,
      StaffNotificationType.micomFixCancelled ||
      StaffNotificationType.micomFixRescheduled =>
        t.color.feedbackDangerStrong,
      _ => t.color.textSecondary,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final unread = !item.read;
    final relid = item.micomRelid?.trim() ?? '';
    final ptnid = item.micomPtnid?.trim() ?? '';
    final accent = _accent(context);
    final appointmentLine = [
      if (item.appointmentCode?.trim().isNotEmpty ?? false)
        item.appointmentCode!.trim(),
      if (item.appointmentDate?.trim().isNotEmpty ?? false)
        '${item.startTime?.trim() ?? ''} ${item.appointmentDate!.trim()}'.trim(),
    ].join(' • ');
    final patientLine = [
      if (item.patientName?.trim().isNotEmpty ?? false) item.patientName!.trim(),
      if (item.patientPhone?.trim().isNotEmpty ?? false)
        PhoneFormatter.display(item.patientPhone!),
    ].join(' • ');

    return Material(
      color: t.color.surfaceDefault,
      borderRadius: BorderRadius.circular(t.radius.lg),
      child: InkWell(
        key: ValueKey('staff-notification-${item.id}'),
        borderRadius: BorderRadius.circular(t.radius.lg),
        onTap: isOpening ? null : onTap,
        child: Container(
          padding: EdgeInsets.all(t.space.sm + t.space.xxs),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(t.radius.lg),
            border: Border.all(
              color: unread ? accent.withValues(alpha: 0.6) : t.color.borderSubtle,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      item.title,
                      style: t.text.bodySmall.copyWith(
                        color: accent,
                        fontWeight: unread ? FontWeight.w800 : FontWeight.w600,
                      ),
                    ),
                  ),
                  if (isOpening)
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: t.color.interactivePrimary,
                      ),
                    )
                  else if (unread)
                    Container(
                      width: 8,
                      height: 8,
                      margin: const EdgeInsets.only(top: 5),
                      decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                    ),
                ],
              ),
              if (item.overCapacity) ...[
                SizedBox(height: t.space.xs),
                Container(
                  key: const Key('over-capacity-chip'),
                  padding: EdgeInsets.symmetric(
                    horizontal: t.space.sm,
                    vertical: t.space.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: t.color.feedbackWarningStrong.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(t.radius.md),
                  ),
                  child: Text(
                    'Ca vượt sức chứa tham khảo — cân nhắc khi xác nhận',
                    style: t.text.caption.copyWith(
                      color: t.color.feedbackWarningStrong,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
              if (item.message.trim().isNotEmpty) ...[
                SizedBox(height: t.space.xs),
                Text(
                  item.message.trim(),
                  style: t.text.label.copyWith(color: t.color.textSecondary),
                ),
              ],
              if (appointmentLine.isNotEmpty) ...[
                SizedBox(height: t.space.xxs),
                Text(
                  appointmentLine,
                  style: t.text.caption.copyWith(color: t.color.textSecondary),
                ),
              ],
              if (patientLine.isNotEmpty) ...[
                SizedBox(height: t.space.xxs),
                Text(
                  patientLine,
                  style: t.text.caption.copyWith(color: t.color.textSecondary),
                ),
              ],
              if (ptnid.isNotEmpty) ...[
                SizedBox(height: t.space.xxs),
                Text(
                  'Hồ sơ MICOM: $ptnid',
                  style: t.text.caption.copyWith(color: t.color.textSecondary),
                ),
              ],
              if (item.isMicomFixTask) ...[
                SizedBox(height: t.space.sm),
                Container(
                  key: const Key('micom-fix-task'),
                  padding: EdgeInsets.all(t.space.sm),
                  decoration: BoxDecoration(
                    color: t.color.feedbackDangerStrong.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(t.radius.md),
                    border: Border.all(
                      color: t.color.feedbackDangerStrong.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.micomFixInstruction ?? '',
                          style: t.text.label.copyWith(
                            color: t.color.feedbackDangerStrong,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (relid.isNotEmpty)
                        IconButton(
                          tooltip: 'Sao chép mã phiếu hẹn',
                          onPressed: () async {
                            await Clipboard.setData(ClipboardData(text: relid));
                            if (context.mounted) {
                              AppSnackbar.success(context, 'Đã sao chép $relid');
                            }
                          },
                          icon: Icon(
                            Icons.copy,
                            size: 18,
                            color: t.color.feedbackDangerStrong,
                          ),
                        ),
                    ],
                  ),
                ),
                if (onMarkDone != null) ...[
                  SizedBox(height: t.space.xs),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      key: const Key('micom-fix-done'),
                      onPressed: onMarkDone,
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('Đã sửa trên MICOM'),
                    ),
                  ),
                ],
              ],
              SizedBox(height: t.space.xs),
              Text(
                DateFormatter.relative(item.createdAtLocal ?? DateTime.now()),
                style: t.text.caption.copyWith(color: t.color.textTertiary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
