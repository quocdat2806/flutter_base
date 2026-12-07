import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:repositories/repositories.dart';
import 'package:utils/utils.dart';

import '../../../data/cskh_appointment_repository.dart';

part 'cskh_reschedule_bloc.freezed.dart';
part 'cskh_reschedule_event.dart';
part 'cskh_reschedule_state.dart';

/// Đổi lịch hẹn: pick a new date, load its slots, then submit.
final class CskhRescheduleBloc
    extends Bloc<CskhRescheduleEvent, CskhRescheduleState> {
  CskhRescheduleBloc(this._repo, this._cskhRepo, this.item)
    : super(CskhRescheduleState(date: item.appointmentDate)) {
    on<CskhRescheduleStarted>((_, emit) => _loadSlots(emit));
    on<CskhRescheduleDateChanged>((event, emit) {
      emit(state.copyWith(date: event.date, selectedSlot: null));
      return _loadSlots(emit);
    });
    on<CskhRescheduleSlotSelected>(
      (event, emit) => emit(state.copyWith(selectedSlot: event.slot)),
    );
    on<CskhRescheduleSubmitted>(_onSubmitted);
  }

  final AppointmentRepository _repo;
  final CskhAppointmentRepository _cskhRepo;
  final AppointmentModel item;

  Future<void> _loadSlots(Emitter<CskhRescheduleState> emit) async {
    final facilityId = item.facilityId;
    if (facilityId == null) return;
    final date = state.date ?? DateTime.now();
    emit(state.copyWith(slots: state.slots.loading()));
    final result = await _repo.getSlots(date: date, facilityId: facilityId);
    if (emit.isDone) return;
    emit(
      state.copyWith(
        slots: result.match(state.slots.failed, state.slots.loaded),
      ),
    );
  }

  Future<void> _onSubmitted(
    CskhRescheduleSubmitted event,
    Emitter<CskhRescheduleState> emit,
  ) async {
    final slot = state.selectedSlot;
    final date = state.date;
    final facilityId = item.facilityId;
    if (slot == null || date == null || facilityId == null) return;

    emit(state.copyWith(submitStatus: LoadStatus.loading, failure: null));
    final result = await _cskhRepo.rescheduleAppointment(
      item.id,
      facilityId: facilityId,
      slotId: slot.id,
      appointmentDate: DateFormatter.date(date),
      doctorId: item.doctorId,
      specialtyId: item.specialtyId,
      serviceId: item.serviceId,
      reason: item.reason,
    );
    if (emit.isDone) return;
    emit(
      result.match(
        (f) => state.copyWith(
          submitStatus: LoadStatus.error,
          failure: f,
        ),
        (_) => state.copyWith(submitStatus: LoadStatus.success, failure: null),
      ),
    );
  }
}
