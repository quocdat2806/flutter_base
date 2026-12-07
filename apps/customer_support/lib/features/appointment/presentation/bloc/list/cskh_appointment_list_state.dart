part of 'cskh_appointment_list_bloc.dart';

@freezed
abstract class CskhAppointmentListState with _$CskhAppointmentListState {
  const factory CskhAppointmentListState({
    @Default(PageLoadState<FacilityModel>())
    PageLoadState<FacilityModel> facilities,

    /// `null`: all facilities.
    FacilityModel? facility,
    @Default(CskhAppointmentFilter()) CskhAppointmentFilter filter,
    @Default('') String search,
    @Default(PageLoadState<AppointmentModel>())
    PageLoadState<AppointmentModel> appointments,
  }) = _CskhAppointmentListState;
}
