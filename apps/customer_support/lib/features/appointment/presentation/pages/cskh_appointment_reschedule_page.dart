import 'package:booking_ui/booking_ui.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ui_kit/ui_kit.dart';

import '../bloc/reschedule/cskh_reschedule_bloc.dart';
import '../widgets/appointment_labels.dart';

/// Đổi lịch: pick a new visit date, choose a slot, submit.
class CskhAppointmentReschedulePage extends StatelessWidget {
  const CskhAppointmentReschedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return BlocConsumer<CskhRescheduleBloc, CskhRescheduleState>(
      listenWhen: (a, b) => a.submitStatus != b.submitStatus,
      listener: (context, s) {
        if (s.submitStatus == LoadStatus.success) {
          AppSnackbar.show(context, 'Đã đổi lịch hẹn', tone: AppTone.success);
          Navigator.of(context).pop(true);
        } else if (s.submitStatus == LoadStatus.error) {
          AppSnackbar.show(
            context,
            s.failure?.displayMessage ?? 'Đổi lịch thất bại',
            tone: AppTone.error,
          );
        }
      },
      builder: (context, s) {
        final bloc = context.read<CskhRescheduleBloc>();
        final slots = s.slots;
        final date = s.date ?? DateTime.now();
        final submitting = s.submitStatus == LoadStatus.loading;
        return AppBrandHeader(
          title: 'Đổi lịch hẹn',
          child: ListView(
            padding: EdgeInsets.all(t.space.md),
            children: [
              Text(
                'Ngày khám mới',
                style: t.text.title.copyWith(fontWeight: FontWeight.w700),
              ),
              SizedBox(height: t.space.xs),
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  key: const Key('reschedule-date'),
                  onPressed: submitting
                      ? null
                      : () => _pickDate(context, bloc, date),
                  icon: const Icon(Icons.calendar_month),
                  label: Text(formatDay(date)),
                ),
              ),
              SizedBox(height: t.space.lg),
              if (slots.status == LoadStatus.error)
                AppEmptyState(
                  icon: Icons.error_outline,
                  title:
                      slots.failure?.displayMessage ??
                      'Không tải được giờ khám',
                  actionLabel: 'Thử lại',
                  onAction: () =>
                      bloc.add(const CskhRescheduleEvent.started()),
                )
              else
                TimeSlotSelector(
                  groups: SlotPeriodGroup.group(slots.items),
                  selectedSlot: s.selectedSlot,
                  onSlotSelected: (slot) =>
                      bloc.add(CskhRescheduleEvent.slotSelected(slot)),
                  isLoading: slots.status == LoadStatus.loading,
                  showBookedCount: false,
                ),
              SizedBox(height: t.space.lg),
              AppButton(
                label: 'Xác nhận đổi lịch',
                expanded: true,
                isLoading: submitting,
                onPressed: s.selectedSlot == null || submitting
                    ? null
                    : () => bloc.add(const CskhRescheduleEvent.submitted()),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickDate(
    BuildContext context,
    CskhRescheduleBloc bloc,
    DateTime current,
  ) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: current.isBefore(today) ? today : current,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (picked == null) return;
    bloc.add(CskhRescheduleEvent.dateChanged(picked));
  }
}
