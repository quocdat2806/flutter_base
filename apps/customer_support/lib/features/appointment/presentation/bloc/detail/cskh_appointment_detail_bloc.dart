import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:repositories/repositories.dart';

import '../../../data/cskh_appointment_repository.dart';

part 'cskh_appointment_detail_bloc.freezed.dart';
part 'cskh_appointment_detail_event.dart';
part 'cskh_appointment_detail_state.dart';

/// One appointment for staff, loaded by [id] (works from a link or a push).
/// [initial], e.g. the list row, is shown while the full record loads. Staff
/// actions (accept/confirm/cancel…) act on it and reload the record.
final class CskhAppointmentDetailBloc
    extends Bloc<CskhAppointmentDetailEvent, CskhAppointmentDetailState> {
  CskhAppointmentDetailBloc(
    this._repo,
    this._cskhRepo,
    this.id, {
    AppointmentModel? initial,
  }) : super(CskhAppointmentDetailState(appointment: initial)) {
    on<CskhAppointmentDetailRefreshRequested>(_onRefresh);
    on<CskhAppointmentDetailAcceptRequested>(
      (_, emit) => _run(
        emit,
        CskhAppointmentAction.accept,
        () => _cskhRepo.acceptAppointment(id),
      ),
    );
    on<CskhAppointmentDetailReleaseRequested>(
      (_, emit) => _run(
        emit,
        CskhAppointmentAction.release,
        () => _cskhRepo.releaseAppointment(id),
      ),
    );
    on<CskhAppointmentDetailTakeoverRequested>(
      (_, emit) => _run(
        emit,
        CskhAppointmentAction.takeover,
        () => _cskhRepo.takeoverAppointment(id),
      ),
    );
    on<CskhAppointmentDetailConfirmRequested>(
      (_, emit) => _run(
        emit,
        CskhAppointmentAction.confirm,
        () => _cskhRepo.confirmAppointment(id),
      ),
    );
    on<CskhAppointmentDetailCancelRequested>(
      (event, emit) => _run(
        emit,
        CskhAppointmentAction.cancel,
        () => _repo.cancelAppointment(id, reason: event.reason),
      ),
    );
  }

  final AppointmentRepository _repo;
  final CskhAppointmentRepository _cskhRepo;
  final int id;

  Future<void> _onRefresh(
    CskhAppointmentDetailRefreshRequested event,
    Emitter<CskhAppointmentDetailState> emit,
  ) async {
    emit(state.copyWith(status: LoadStatus.loading, failure: null));
    await _load(emit);
  }

  Future<void> _load(Emitter<CskhAppointmentDetailState> emit) async {
    final result = await _repo.getAppointment(id);
    if (emit.isDone) return;
    result.fold(
      (f) => emit(state.copyWith(status: LoadStatus.error, failure: f)),
      (a) => emit(state.copyWith(status: LoadStatus.success, appointment: a)),
    );
  }

  Future<void> _run(
    Emitter<CskhAppointmentDetailState> emit,
    CskhAppointmentAction action,
    AsyncResult<Unit> Function() run,
  ) async {
    emit(
      state.copyWith(
        actionStatus: LoadStatus.loading,
        pendingAction: action,
        actionFailure: null,
      ),
    );
    final result = await run();
    if (emit.isDone) return;
    final failure = result.fold<Failure?>((f) => f, (_) => null);
    if (failure != null) {
      emit(
        state.copyWith(
          actionStatus: LoadStatus.error,
          actionFailure: failure,
          pendingAction: null,
        ),
      );
      if (!emit.isDone) emit(state.copyWith(actionStatus: LoadStatus.initial));
      return;
    }
    emit(state.copyWith(actionStatus: LoadStatus.success));
    if (!emit.isDone) {
      emit(
        state.copyWith(
          actionStatus: LoadStatus.initial,
          pendingAction: null,
        ),
      );
    }
    await _load(emit);
  }
}
