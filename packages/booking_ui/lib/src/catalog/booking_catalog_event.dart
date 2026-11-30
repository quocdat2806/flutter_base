part of 'booking_catalog_bloc.dart';

@freezed
sealed class BookingCatalogEvent with _$BookingCatalogEvent {
  /// Loads the facilities; [initialFacilityId] is selected once found.
  const factory BookingCatalogEvent.started({int? initialFacilityId}) =
      BookingCatalogStarted;

  /// Page 1 of [list] again (retry after an error, refresh slots after a
  /// `SLOT_FULL`).
  const factory BookingCatalogEvent.reloadRequested(BookingList list) =
      BookingCatalogReloadRequested;

  /// Next page of [list] (infinite scroll in pickers).
  const factory BookingCatalogEvent.moreRequested(BookingList list) =
      BookingCatalogMoreRequested;

  const factory BookingCatalogEvent.facilitySelected(FacilityModel? facility) =
      BookingCatalogFacilitySelected;

  const factory BookingCatalogEvent.specialtySelected(
    SpecialtyModel? specialty,
  ) = BookingCatalogSpecialtySelected;

  /// Server-side service search; blank clears it.
  const factory BookingCatalogEvent.serviceSearchChanged(String query) =
      BookingCatalogServiceSearchChanged;

  const factory BookingCatalogEvent.serviceSelected(
    MedicalServiceModel? service,
  ) = BookingCatalogServiceSelected;

  const factory BookingCatalogEvent.doctorSelected(DoctorModel? doctor) =
      BookingCatalogDoctorSelected;

  const factory BookingCatalogEvent.dateSelected(DateTime? date) =
      BookingCatalogDateSelected;

  const factory BookingCatalogEvent.slotSelected(TimeSlotModel? slot) =
      BookingCatalogSlotSelected;
}
