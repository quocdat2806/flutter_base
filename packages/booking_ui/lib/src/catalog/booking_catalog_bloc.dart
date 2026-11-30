import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:repositories/appointment.dart';
import 'package:repositories/facility.dart';

import '../slot_period_group.dart';

part 'booking_catalog_bloc.freezed.dart';
part 'booking_catalog_event.dart';
part 'booking_catalog_state.dart';

/// Lists of the booking catalog, for [BookingCatalogEvent.reloadRequested]
/// and [BookingCatalogEvent.moreRequested].
enum BookingList { facilities, specialties, services, doctors, slots }

/// Picking where and when to book, shared by the patient booking flow and
/// the staff create / reschedule screens: facility → specialty, service,
/// doctor (paginated, the last two filtered by specialty) → date (limited to
/// the facility's open days) → slot.
///
/// Submitting the appointment is not here: each app's own bloc reads the
/// selection from this state.
final class BookingCatalogBloc
    extends Bloc<BookingCatalogEvent, BookingCatalogState> {
  BookingCatalogBloc(
    this._facilityRepo,
    this._appointmentRepo, {
    DateTime Function() now = DateTime.now,
  }) : _now = now,
       super(BookingCatalogState(date: _day(now()))) {
    on<BookingCatalogStarted>(_onStarted);
    on<BookingCatalogFacilitySelected>(_onFacilitySelected);
    on<BookingCatalogSpecialtySelected>(_onSpecialtySelected);
    on<BookingCatalogServiceSearchChanged>(_onServiceSearchChanged);
    on<BookingCatalogServiceSelected>(
      (e, emit) => emit(state.copyWith(service: e.service)),
    );
    on<BookingCatalogDoctorSelected>(
      (e, emit) => emit(state.copyWith(doctor: e.doctor)),
    );
    on<BookingCatalogDateSelected>(_onDateSelected);
    on<BookingCatalogSlotSelected>(
      (e, emit) => emit(state.copyWith(slot: e.slot)),
    );
    on<BookingCatalogReloadRequested>((e, emit) => _load(e.list, emit));
    on<BookingCatalogMoreRequested>(
      (e, emit) => _load(e.list, emit, more: true),
    );
  }

  final FacilityRepository _facilityRepo;
  final AppointmentRepository _appointmentRepo;
  final DateTime Function() _now;

  /// Days the date picker allows: today + 89.
  static const bookingWindowDays = 90;

  /// Bumped when a list must be reloaded from page 1 (facility, specialty,
  /// search or date changed): a response of an older generation is dropped.
  final _generation = {for (final l in BookingList.values) l: 0};
  int _datesGeneration = 0;

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  Future<void> _onStarted(
    BookingCatalogStarted event,
    Emitter<BookingCatalogState> emit,
  ) async {
    await _load(BookingList.facilities, emit);
    final wanted = event.initialFacilityId;
    if (wanted == null) return;
    // Pre-select (e.g. reschedule): page through until found or exhausted.
    while (state.facility == null) {
      final match = state.facilities.items.where((f) => f.id == wanted);
      if (match.isNotEmpty) {
        return _selectFacility(match.first, emit);
      }
      if (!state.facilities.canLoadMore) return;
      await _load(BookingList.facilities, emit, more: true);
      if (state.facilities.status == LoadStatus.error) return;
    }
  }

  Future<void> _onFacilitySelected(
    BookingCatalogFacilitySelected event,
    Emitter<BookingCatalogState> emit,
  ) => _selectFacility(event.facility, emit);

  Future<void> _selectFacility(
    FacilityModel? facility,
    Emitter<BookingCatalogState> emit,
  ) async {
    for (final l in BookingList.values) {
      if (l != BookingList.facilities) _generation[l] = _generation[l]! + 1;
    }
    ++_datesGeneration;
    // Everything below depends on the facility: start over.
    emit(
      BookingCatalogState(
        date: state.date,
        facilities: state.facilities,
        facility: facility,
      ),
    );
    if (facility == null) return;
    await Future.wait([
      _load(BookingList.specialties, emit),
      _load(BookingList.services, emit),
      _load(BookingList.doctors, emit),
      _load(BookingList.slots, emit),
      _loadAvailableDates(emit),
    ]);
  }

  Future<void> _onSpecialtySelected(
    BookingCatalogSpecialtySelected event,
    Emitter<BookingCatalogState> emit,
  ) async {
    final id = event.specialty?.id;
    bool mismatched(int? itemSpecialty) => id != null && itemSpecialty != id;
    final doctor = state.doctor;
    final service = state.service;
    emit(
      state.copyWith(
        specialty: event.specialty,
        // Shown at once, before the filtered reload arrives.
        doctors: _keepOnly(state.doctors, (d) => !mismatched(d.specialty?.id)),
        services: _keepOnly(
          state.services,
          (s) => !mismatched(s.specialty?.id),
        ),
        // A doctor of unknown specialty stays (prefilled when rescheduling);
        // a service without specialty does not belong to the new choice.
        doctor:
            doctor?.specialty?.id != null && mismatched(doctor?.specialty?.id)
            ? null
            : doctor,
        service: mismatched(service?.specialty?.id) ? null : service,
      ),
    );
    if (state.facility == null) return;
    await Future.wait([
      if (state.doctorFilterSpecialtyId != id || state.doctors.data == null)
        _load(BookingList.doctors, emit),
      if (state.serviceFilterSpecialtyId != id || state.services.data == null)
        _load(BookingList.services, emit),
    ]);
  }

  Future<void> _onServiceSearchChanged(
    BookingCatalogServiceSearchChanged event,
    Emitter<BookingCatalogState> emit,
  ) {
    final keyword = event.query.trim();
    emit(state.copyWith(serviceSearch: keyword.isEmpty ? null : keyword));
    return _load(BookingList.services, emit);
  }

  Future<void> _onDateSelected(
    BookingCatalogDateSelected event,
    Emitter<BookingCatalogState> emit,
  ) async {
    _generation[BookingList.slots] = _generation[BookingList.slots]! + 1;
    emit(
      state.copyWith(
        date: event.date,
        slots: const PageLoadState(),
        slot: null,
      ),
    );
    if (event.date != null) await _load(BookingList.slots, emit);
  }

  /// Loads page 1 of [list] (or the next page with [more]) with the current
  /// facility / specialty / search / date, and drops the response if any of
  /// them changed meanwhile.
  Future<void> _load(
    BookingList list,
    Emitter<BookingCatalogState> emit, {
    bool more = false,
  }) {
    final facilityId = state.facility?.id;
    final specialtyId = state.specialty?.id;
    final search = state.serviceSearch;
    final date = state.date;
    bool keepSpecialty(int? id) => specialtyId == null || id == specialtyId;

    return switch (list) {
      BookingList.facilities => _loadPage(
        list,
        emit,
        more: more,
        read: (s) => s.facilities,
        write: (s, v) => s.copyWith(facilities: v),
        fetch: (page) => _facilityRepo.getFacilities(page: page),
      ),
      _ when facilityId == null => Future.value(),
      BookingList.specialties => _loadPage(
        list,
        emit,
        more: more,
        read: (s) => s.specialties,
        write: (s, v) => s.copyWith(specialties: v),
        fetch: (page) =>
            _facilityRepo.getSpecialties(facilityId: facilityId, page: page),
      ),
      BookingList.services => _loadPage(
        list,
        emit,
        more: more,
        read: (s) => s.services,
        write: (s, v) => s.copyWith(
          services: v,
          serviceFilterSpecialtyId: v.status == LoadStatus.success
              ? specialtyId
              : s.serviceFilterSpecialtyId,
        ),
        // The backend may answer with another specialty's cached catalog.
        keep: (s) => keepSpecialty(s.specialty?.id),
        fetch: (page) => _facilityRepo.getServices(
          facilityId: facilityId,
          specialtyId: specialtyId,
          search: search,
          page: page,
        ),
      ),
      BookingList.doctors => _loadPage(
        list,
        emit,
        more: more,
        read: (s) => s.doctors,
        write: (s, v) => s.copyWith(
          doctors: v,
          doctorFilterSpecialtyId: v.status == LoadStatus.success
              ? specialtyId
              : s.doctorFilterSpecialtyId,
        ),
        keep: (d) => keepSpecialty(d.specialty?.id),
        fetch: (page) => _facilityRepo.getDoctors(
          facilityId: facilityId,
          specialtyId: specialtyId,
          page: page,
        ),
      ),
      BookingList.slots when date == null || more => Future.value(),
      BookingList.slots => _loadPage(
        list,
        emit,
        read: (s) => s.slots,
        // A slot that passed or whose session filled up is unselected.
        write: (s, v) => s.copyWith(
          slots: v,
          slot: v.status == LoadStatus.success
              ? v.items
                    .where((x) => x.id == s.slot?.id && x.isSelectable)
                    .firstOrNull
              : s.slot,
        ),
        fetch: (page) => _appointmentRepo.getSlots(
          date: date!,
          facilityId: facilityId,
          page: page,
        ),
      ),
    };
  }

  Future<void> _loadPage<T>(
    BookingList list,
    Emitter<BookingCatalogState> emit, {
    required PageLoadState<T> Function(BookingCatalogState) read,
    required BookingCatalogState Function(BookingCatalogState, PageLoadState<T>)
    write,
    required AsyncResult<Paginated<T>> Function(int page) fetch,
    bool Function(T)? keep,
    bool more = false,
  }) async {
    final current = read(state);
    if (more && !current.canLoadMore) return;
    final generation = more
        ? _generation[list]!
        : (_generation[list] = _generation[list]! + 1);
    emit(write(state, more ? current.loadingMore() : current.loading()));

    final result = await fetch(more ? current.nextPage : 1);
    if (emit.isDone || generation != _generation[list]) return;

    result.match((failure) => emit(write(state, read(state).failed(failure))), (
      page,
    ) {
      final kept = keep == null ? page : _filter(page, keep);
      final now = read(state);
      emit(write(state, more ? now.appended(kept) : now.loaded(kept)));
    });
  }

  Future<void> _loadAvailableDates(Emitter<BookingCatalogState> emit) async {
    final generation = ++_datesGeneration;
    final today = _day(_now());
    final result = await _appointmentRepo.getAvailableDates(
      facilityId: state.facility!.id,
      from: today,
      to: today.add(const Duration(days: bookingWindowDays - 1)),
    );
    if (emit.isDone || generation != _datesGeneration) return;
    // Unknown (failed) ⇒ no restriction; the slot grid is still per facility.
    emit(state.copyWith(availableDates: result.toNullable()));
  }

  /// Drops items failing [keep] but keeps whether more pages exist.
  static Paginated<T> _filter<T>(Paginated<T> page, bool Function(T) keep) =>
      page.copyWith(
        items: page.items.where(keep).toList(growable: false),
        knownHasMore: page.hasMore,
      );

  static PageLoadState<T> _keepOnly<T>(
    PageLoadState<T> list,
    bool Function(T) keep,
  ) {
    final data = list.data;
    return data == null ? list : list.copyWith(data: _filter(data, keep));
  }
}
