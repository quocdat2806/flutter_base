part of 'cskh_appointment_detail_bloc.dart';

@freezed
sealed class CskhAppointmentDetailEvent with _$CskhAppointmentDetailEvent {
  /// Loads the full record (on open and on pull-to-refresh).
  const factory CskhAppointmentDetailEvent.refreshRequested() =
      CskhAppointmentDetailRefreshRequested;

  /// "Nhận hỗ trợ".
  const factory CskhAppointmentDetailEvent.acceptRequested() =
      CskhAppointmentDetailAcceptRequested;

  /// "Bỏ nhận".
  const factory CskhAppointmentDetailEvent.releaseRequested() =
      CskhAppointmentDetailReleaseRequested;

  /// "Nhận lại" (quản lý).
  const factory CskhAppointmentDetailEvent.takeoverRequested() =
      CskhAppointmentDetailTakeoverRequested;

  /// Xác nhận lịch.
  const factory CskhAppointmentDetailEvent.confirmRequested() =
      CskhAppointmentDetailConfirmRequested;

  /// Huỷ lịch; [reason] bắt buộc.
  const factory CskhAppointmentDetailEvent.cancelRequested(String reason) =
      CskhAppointmentDetailCancelRequested;
}
