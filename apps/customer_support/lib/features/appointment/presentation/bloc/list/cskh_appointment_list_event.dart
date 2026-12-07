part of 'cskh_appointment_list_bloc.dart';

@freezed
sealed class CskhAppointmentListEvent with _$CskhAppointmentListEvent {
  /// Loads the facilities and the first page.
  const factory CskhAppointmentListEvent.started() = CskhAppointmentListStarted;

  /// `null`: all facilities. A different facility drops the specialty,
  /// service and doctor of the filter. [filter], from the filter screen, is
  /// applied in the same load.
  const factory CskhAppointmentListEvent.facilitySelected(
    FacilityModel? facility, {
    CskhAppointmentFilter? filter,
  }) = CskhAppointmentListFacilitySelected;

  /// Status tab, filter screen or removing one chip.
  const factory CskhAppointmentListEvent.filterApplied(
    CskhAppointmentFilter filter,
  ) = CskhAppointmentListFilterApplied;

  /// Code, name or phone; blank clears the search. Debounced by the UI.
  const factory CskhAppointmentListEvent.searchChanged(String query) =
      CskhAppointmentListSearchChanged;

  const factory CskhAppointmentListEvent.refreshRequested() =
      CskhAppointmentListRefreshRequested;

  /// Next page, when scrolled near the end (or retry after it failed).
  const factory CskhAppointmentListEvent.moreRequested() =
      CskhAppointmentListMoreRequested;
}
