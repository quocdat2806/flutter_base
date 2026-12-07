part of 'cskh_appointment_detail_bloc.dart';

/// Staff action currently running (drives the bottom action bar spinner).
enum CskhAppointmentAction { accept, release, takeover, confirm, cancel }

@freezed
abstract class CskhAppointmentDetailState with _$CskhAppointmentDetailState {
  const factory CskhAppointmentDetailState({
    /// Last known version; `null` until the first load when opened from a
    /// link. Kept while reloading or after an error.
    AppointmentModel? appointment,
    @Default(LoadStatus.initial) LoadStatus status,
    Failure? failure,

    /// Result of the last staff action (accept/confirm/cancel…).
    @Default(LoadStatus.initial) LoadStatus actionStatus,
    CskhAppointmentAction? pendingAction,
    Failure? actionFailure,
  }) = _CskhAppointmentDetailState;
}
