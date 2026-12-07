part of 'cskh_filter_options_bloc.dart';

@freezed
sealed class CskhFilterOptionsEvent with _$CskhFilterOptionsEvent {
  /// Loads the three lists of [facilityId]; `null` clears them.
  const factory CskhFilterOptionsEvent.facilityChanged(int? facilityId) =
      CskhFilterOptionsFacilityChanged;

  /// First page again (retry after an error).
  const factory CskhFilterOptionsEvent.reloadRequested(FilterOptionList list) =
      CskhFilterOptionsReloadRequested;

  const factory CskhFilterOptionsEvent.moreRequested(FilterOptionList list) =
      CskhFilterOptionsMoreRequested;

  /// Loads the staff once (again after an error).
  const factory CskhFilterOptionsEvent.staffRequested() =
      CskhFilterOptionsStaffRequested;
}
