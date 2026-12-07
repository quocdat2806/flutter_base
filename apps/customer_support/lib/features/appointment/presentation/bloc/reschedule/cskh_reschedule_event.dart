part of 'cskh_reschedule_bloc.dart';

@freezed
sealed class CskhRescheduleEvent with _$CskhRescheduleEvent {
  /// Loads slots for the current date.
  const factory CskhRescheduleEvent.started() = CskhRescheduleStarted;

  /// Picks a new visit date and reloads its slots.
  const factory CskhRescheduleEvent.dateChanged(DateTime date) =
      CskhRescheduleDateChanged;

  const factory CskhRescheduleEvent.slotSelected(TimeSlotModel slot) =
      CskhRescheduleSlotSelected;

  /// Submits the change with the selected slot.
  const factory CskhRescheduleEvent.submitted() = CskhRescheduleSubmitted;
}
