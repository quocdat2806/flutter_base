part of 'cskh_reschedule_bloc.dart';

@freezed
abstract class CskhRescheduleState with _$CskhRescheduleState {
  const factory CskhRescheduleState({
    /// New visit date; slots below belong to it.
    DateTime? date,
    @Default(PageLoadState<TimeSlotModel>())
    PageLoadState<TimeSlotModel> slots,
    TimeSlotModel? selectedSlot,
    @Default(LoadStatus.initial) LoadStatus submitStatus,
    Failure? failure,
  }) = _CskhRescheduleState;
}
