part of 'booking_catalog_bloc.dart';

@freezed
abstract class BookingCatalogState with _$BookingCatalogState {
  const factory BookingCatalogState({
    @Default(PageLoadState<FacilityModel>())
    PageLoadState<FacilityModel> facilities,
    @Default(PageLoadState<SpecialtyModel>())
    PageLoadState<SpecialtyModel> specialties,
    @Default(PageLoadState<MedicalServiceModel>())
    PageLoadState<MedicalServiceModel> services,
    @Default(PageLoadState<DoctorModel>()) PageLoadState<DoctorModel> doctors,
    @Default(PageLoadState<TimeSlotModel>()) PageLoadState<TimeSlotModel> slots,
    FacilityModel? facility,
    SpecialtyModel? specialty,
    MedicalServiceModel? service,
    DoctorModel? doctor,

    /// Day whose slots are shown (local date, no time).
    DateTime? date,
    TimeSlotModel? slot,

    /// Days the facility still takes bookings; `null` = unknown, don't limit
    /// the date picker.
    List<DateTime>? availableDates,

    /// Specialty the loaded doctors / services are filtered by.
    int? doctorFilterSpecialtyId,
    int? serviceFilterSpecialtyId,

    /// Keyword of the service search; `null` = none.
    String? serviceSearch,
  }) = _BookingCatalogState;

  const BookingCatalogState._();

  /// Slots grouped by session for [TimeSlotSelector].
  List<SlotPeriodGroup> get slotGroups => SlotPeriodGroup.group(slots.items);
}
