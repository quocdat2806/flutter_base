import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

import '../bloc/detail/cskh_appointment_detail_bloc.dart';
import '../widgets/appointment_badges.dart';
import '../widgets/appointment_detail_actions.dart';
import '../widgets/appointment_detail_header.dart';
import '../widgets/appointment_detail_micom_section.dart';
import '../widgets/appointment_detail_patient_section.dart';
import '../widgets/appointment_detail_visit_section.dart';
import '../widgets/appointment_labels.dart';

/// One appointment for staff (read-only; actions come with slice 3).
class CskhAppointmentDetailPage extends StatelessWidget {
  const CskhAppointmentDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return BlocConsumer<CskhAppointmentDetailBloc, CskhAppointmentDetailState>(
      listenWhen: (a, b) =>
          (b.status == LoadStatus.error && a.status != b.status) ||
          (b.actionStatus != a.actionStatus &&
              (b.actionStatus == LoadStatus.success ||
                  b.actionStatus == LoadStatus.error)),
      listener: (context, s) {
        if (s.actionStatus == LoadStatus.success) {
          AppSnackbar.show(
            context,
            _actionDone(s.pendingAction),
            tone: AppTone.success,
          );
        } else if (s.actionStatus == LoadStatus.error) {
          AppSnackbar.show(
            context,
            s.actionFailure?.displayMessage ?? 'Thao tác thất bại',
            tone: AppTone.error,
          );
        } else {
          AppSnackbar.show(
            context,
            s.failure?.displayMessage ?? 'Không tải được chi tiết lịch hẹn',
            tone: AppTone.error,
          );
        }
      },
      builder: (context, s) {
        final bloc = context.read<CskhAppointmentDetailBloc>();
        final item = s.appointment;
        // Opened from a link / push: nothing to show until the first load.
        if (item == null) {
          return AppBrandHeader(
            title: 'Chi tiết lịch hẹn',
            child: s.status == LoadStatus.error
                ? AppEmptyState(
                    icon: Icons.error_outline,
                    title:
                        s.failure?.displayMessage ??
                        'Không tải được chi tiết lịch hẹn',
                    actionLabel: 'Thử lại',
                    onAction: () => bloc.add(
                      const CskhAppointmentDetailEvent.refreshRequested(),
                    ),
                  )
                : const Center(child: CircularProgressIndicator()),
          );
        }
        return AppBrandHeader(
          title: 'Chi tiết lịch hẹn',
          child: Column(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    RefreshIndicator(
                      onRefresh: () async {
                        bloc.add(
                          const CskhAppointmentDetailEvent.refreshRequested(),
                        );
                        await bloc.stream.firstWhere(
                          (x) => x.status != LoadStatus.loading,
                        );
                      },
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.all(t.space.md),
                        children: [
                          AppointmentDetailHeader(item: item),
                          SizedBox(height: t.space.lg),
                          AppointmentDetailPatientSection(item: item),
                          SizedBox(height: t.space.lg),
                          AppointmentDetailVisitSection(item: item),
                          if (_timeline(item) case final rows
                              when rows.isNotEmpty) ...[
                            SizedBox(height: t.space.lg),
                            SectionCard(title: 'Lịch sử', children: rows),
                          ],
                          SizedBox(height: t.space.lg),
                          AppointmentDetailMicomSection(item: item),
                        ],
                      ),
                    ),
                    if (s.status == LoadStatus.loading)
                      const LinearProgressIndicator(minHeight: 2),
                  ],
                ),
              ),
              AppointmentDetailActions(item: item),
            ],
          ),
        );
      },
    );
  }

  static String _actionDone(CskhAppointmentAction? action) =>
      switch (action) {
        CskhAppointmentAction.accept => 'Đã nhận hỗ trợ lịch hẹn',
        CskhAppointmentAction.release => 'Đã bỏ nhận lịch hẹn',
        CskhAppointmentAction.takeover => 'Đã nhận lại lịch hẹn',
        CskhAppointmentAction.confirm => 'Đã xác nhận lịch hẹn',
        CskhAppointmentAction.cancel => 'Đã huỷ lịch hẹn',
        null => 'Đã cập nhật lịch hẹn',
      };

  /// Milestones that have a value, in handling order.
  static List<Widget> _timeline(AppointmentModel a) {
    final accepter = a.acceptedByName?.trim() ?? '';
    final cancelReason = a.cancelReason?.trim() ?? '';
    InfoRow row(IconData icon, String label, DateTime? at) =>
        InfoRow(icon: icon, label: label, value: formatStaffTime(at!));
    return [
      if (a.createdAt != null)
        row(Icons.event_note_outlined, 'Đặt lúc', a.createdAt),
      if (a.acceptedAt != null)
        row(Icons.how_to_reg_outlined, 'Tiếp nhận lúc', a.acceptedAt),
      if (accepter.isNotEmpty || a.acceptedByMe)
        InfoRow(
          icon: Icons.support_agent_outlined,
          label: 'Người tiếp nhận',
          value: a.acceptedByMe
              ? (accepter.isEmpty ? 'Tôi' : '$accepter (tôi)')
              : accepter,
        ),
      if (a.confirmedAt != null)
        row(Icons.verified_outlined, 'Xác nhận lúc', a.confirmedAt),
      if (a.checkedInAt != null)
        row(Icons.login_outlined, 'Đến khám lúc', a.checkedInAt),
      if (a.missedAt != null)
        row(Icons.event_busy_outlined, 'Bị nhỡ lúc', a.missedAt),
      if (a.cancelledAt != null)
        row(Icons.event_busy_outlined, 'Huỷ lúc', a.cancelledAt),
      if (a.cancelledByLabel case final by?)
        InfoRow(icon: Icons.person_off_outlined, label: 'Người huỷ', value: by),
      if (a.status == AppointmentStatus.cancelled && cancelReason.isNotEmpty)
        InfoRow(
          icon: Icons.comment_outlined,
          label: 'Lý do huỷ',
          value: cancelReason,
        ),
    ];
  }
}
