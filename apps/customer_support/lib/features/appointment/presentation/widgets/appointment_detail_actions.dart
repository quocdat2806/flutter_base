import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../app/routes.dart';
import '../../data/appointment_model_x.dart';
import '../bloc/detail/cskh_appointment_detail_bloc.dart';

/// Bottom action bar of the appointment detail: accept/release, confirm and
/// cancel, gated by the flags the backend returns.
class AppointmentDetailActions extends StatelessWidget {
  const AppointmentDetailActions({required this.item, super.key});

  final AppointmentModel item;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final bloc = context.read<CskhAppointmentDetailBloc>();
    final state = context.watch<CskhAppointmentDetailBloc>().state;
    final busy = state.actionStatus == LoadStatus.loading;
    final pending = state.pendingAction;
    final claim = item.claimState;

    final claimButton = switch (claim) {
      CskhClaimState.free when item.canStaffAccept => AppButton.outlined(
        label: 'Nhận hỗ trợ',
        isLoading: pending == CskhAppointmentAction.accept,
        onPressed: busy
            ? null
            : () => bloc.add(
                const CskhAppointmentDetailEvent.acceptRequested(),
              ),
      ),
      CskhClaimState.mine => AppButton.outlined(
        label: 'Bỏ nhận',
        isLoading: pending == CskhAppointmentAction.release,
        onPressed: busy
            ? null
            : () => bloc.add(
                const CskhAppointmentDetailEvent.releaseRequested(),
              ),
      ),
      _ => null,
    };
    // Xác nhận / Đổi lịch vẫn hiện nhưng chỉ bấm được sau khi nhận hỗ trợ
    // (hoặc khi lịch không còn ở trạng thái BOOKED).
    final showConfirm = item.canStaffConfirm;
    final confirmEnabled =
        item.status != AppointmentStatus.booked || claim == CskhClaimState.mine;
    final showReschedule =
        item.canStaffReschedule && item.facilityId != null;
    final rescheduleEnabled =
        item.status != AppointmentStatus.booked || claim == CskhClaimState.mine;
    final canCancel = item.canStaffCancel;

    final primary = <Widget>[
      if (claimButton != null) Expanded(child: claimButton),
      if (claimButton != null && showConfirm) SizedBox(width: t.space.sm),
      if (showConfirm)
        Expanded(
          child: AppButton(
            label: 'Xác nhận',
            isLoading: pending == CskhAppointmentAction.confirm,
            onPressed: (busy || !confirmEnabled)
                ? null
                : () => bloc.add(
                    const CskhAppointmentDetailEvent.confirmRequested(),
                  ),
          ),
        ),
    ];
    final secondary = <Widget>[
      if (showReschedule)
        Expanded(
          child: AppButton.outlined(
            label: 'Đổi lịch',
            onPressed: (busy || !rescheduleEnabled)
                ? null
                : () => _openReschedule(context, bloc, item),
          ),
        ),
      if (showReschedule && canCancel) SizedBox(width: t.space.sm),
      if (canCancel)
        Expanded(
          child: AppButton.outlined(
            label: 'Huỷ lịch',
            isLoading: pending == CskhAppointmentAction.cancel,
            onPressed: busy ? null : () => _confirmCancel(context, bloc),
          ),
        ),
    ];

    if (primary.isEmpty && secondary.isEmpty) return const SizedBox.shrink();

    return Container(
      decoration: BoxDecoration(
        color: t.color.surfaceDefault,
        boxShadow: t.shadow(2),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: t.space.md,
            vertical: t.space.sm,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (primary.isNotEmpty) Row(children: primary),
              if (primary.isNotEmpty && secondary.isNotEmpty)
                SizedBox(height: t.space.xs),
              if (secondary.isNotEmpty) Row(children: secondary),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openReschedule(
    BuildContext context,
    CskhAppointmentDetailBloc bloc,
    AppointmentModel item,
  ) async {
    final changed = await AppointmentRescheduleRoute(
      id: item.id,
      $extra: item,
    ).push<bool>(context);
    if (changed ?? false) {
      bloc.add(const CskhAppointmentDetailEvent.refreshRequested());
    }
  }

  Future<void> _confirmCancel(
    BuildContext context,
    CskhAppointmentDetailBloc bloc,
  ) async {
    final reason = await _askCancelReason(context);
    if (reason == null) return;
    bloc.add(CskhAppointmentDetailEvent.cancelRequested(reason));
  }

  Future<String?> _askCancelReason(BuildContext context) {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Huỷ lịch hẹn'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLines: 3,
          minLines: 1,
          decoration: const InputDecoration(hintText: 'Lý do huỷ (bắt buộc)'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Đóng'),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, _) {
              final reason = value.text.trim();
              return FilledButton(
                onPressed: reason.isEmpty
                    ? null
                    : () => Navigator.of(context).pop(reason),
                child: const Text('Huỷ lịch'),
              );
            },
          ),
        ],
      ),
    ).whenComplete(controller.dispose);
  }
}
