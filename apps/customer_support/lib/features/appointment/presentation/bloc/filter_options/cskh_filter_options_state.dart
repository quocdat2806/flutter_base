part of 'cskh_filter_options_bloc.dart';

@freezed
abstract class CskhFilterOptionsState with _$CskhFilterOptionsState {
  const factory CskhFilterOptionsState({
    int? facilityId,
    @Default(PageLoadState<SpecialtyModel>())
    PageLoadState<SpecialtyModel> specialties,
    @Default(PageLoadState<MedicalServiceModel>())
    PageLoadState<MedicalServiceModel> services,
    @Default(PageLoadState<DoctorModel>()) PageLoadState<DoctorModel> doctors,
    @Default(LoadStatus.initial) LoadStatus staffStatus,
    @Default([]) List<StaffOptionModel> staff,
    Failure? staffFailure,
  }) = _CskhFilterOptionsState;
}
