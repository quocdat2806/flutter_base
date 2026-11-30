import 'dart:async';

import 'package:booking_ui/booking_ui.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:repositories/appointment.dart';
import 'package:repositories/facility.dart';

Paginated<T> _page<T>(List<T> items, {int page = 1, int pages = 1}) =>
    Paginated(
      items: items,
      page: page,
      pageSize: 20,
      knownHasMore: page < pages,
    );

/// Catalog keyed by page; records every call.
final class _Facilities implements FacilityRepository {
  final facilityPages = <int, Paginated<FacilityModel>>{
    1: _page(const [FacilityModel(id: 2, code: 'S006')]),
  };
  List<SpecialtyModel> specialties = const [SpecialtyModel(id: 7)];
  final pendingSpecialties =
      <int, Completer<Result<Paginated<SpecialtyModel>>>>{};
  final doctorPages = <int, Paginated<DoctorModel>>{};
  final servicePages = <int, Paginated<MedicalServiceModel>>{};
  Failure? doctorFailure;
  final doctorCalls = <({int? specialty, int page})>[];
  final serviceCalls = <({int? specialty, String? search, int page})>[];
  final facilityCalls = <int>[];

  @override
  AsyncResult<Paginated<FacilityModel>> getFacilities({
    int page = 1,
    int size = 20,
  }) async {
    facilityCalls.add(page);
    return Right(facilityPages[page]!);
  }

  @override
  AsyncResult<Paginated<SpecialtyModel>> getSpecialties({
    required int facilityId,
    int page = 1,
    int size = 20,
  }) async =>
      pendingSpecialties[facilityId]?.future ?? Right(_page(specialties));

  @override
  AsyncResult<Paginated<MedicalServiceModel>> getServices({
    required int facilityId,
    int? specialtyId,
    String? search,
    int page = 1,
    int size = 20,
  }) async {
    serviceCalls.add((specialty: specialtyId, search: search, page: page));
    return Right(
      servicePages[page] ??
          _page([
            MedicalServiceModel(
              id: specialtyId == null ? 100 : 200 + specialtyId,
              specialty: specialtyId == null
                  ? null
                  : SpecialtyModel(id: specialtyId),
            ),
          ]),
    );
  }

  @override
  AsyncResult<Paginated<DoctorModel>> getDoctors({
    required int facilityId,
    int? specialtyId,
    int page = 1,
    int size = 20,
  }) async {
    doctorCalls.add((specialty: specialtyId, page: page));
    final failure = doctorFailure;
    if (failure != null) return Left(failure);
    return Right(
      doctorPages[page] ??
          _page([
            DoctorModel(
              id: specialtyId == null ? 10 : 20 + specialtyId,
              specialty: specialtyId == null
                  ? null
                  : SpecialtyModel(id: specialtyId),
            ),
          ]),
    );
  }
}

final class _Appointments implements AppointmentRepository {
  final slotCalls = <({DateTime date, int facility})>[];
  final pendingSlots = <int, Completer<Result<Paginated<TimeSlotModel>>>>{};
  List<TimeSlotModel> slots = const [TimeSlotModel(id: 1, startTime: '07:30')];
  Result<List<DateTime>> dates = Right([DateTime(2026, 12, 2)]);

  @override
  AsyncResult<Paginated<TimeSlotModel>> getSlots({
    required DateTime date,
    required int facilityId,
    int page = 1,
    int size = 100,
  }) async {
    slotCalls.add((date: date, facility: facilityId));
    return pendingSlots[facilityId]?.future ?? Right(_page(slots));
  }

  @override
  AsyncResult<List<DateTime>> getAvailableDates({
    required int facilityId,
    required DateTime from,
    required DateTime to,
  }) async => dates;

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

const _ltn = FacilityModel(id: 2, code: 'S006');
const _other = FacilityModel(id: 3, code: 'S003');

void main() {
  late _Facilities catalog;
  late _Appointments appointments;
  BookingCatalogBloc build() => BookingCatalogBloc(
    catalog,
    appointments,
    now: () => DateTime(2026, 12, 1, 9, 30),
  );

  setUp(() {
    catalog = _Facilities();
    appointments = _Appointments();
  });

  group('facility and slots', () {
    test('nothing below the facility loads before one is chosen', () async {
      final bloc = build()..add(const BookingCatalogEvent.started());
      addTearDown(bloc.close);
      await pumpEventQueue();
      expect(bloc.state.facilities.items.single.id, 2);
      expect(bloc.state.date, DateTime(2026, 12));
      expect(appointments.slotCalls, isEmpty);
      expect(catalog.doctorCalls, isEmpty);
    });

    test(
      'choosing a facility loads its catalog, slots and open days',
      () async {
        final bloc = build()
          ..add(const BookingCatalogEvent.facilitySelected(_ltn));
        addTearDown(bloc.close);
        await pumpEventQueue();
        expect(bloc.state.specialties.items.single.id, 7);
        expect(bloc.state.doctors.items.single.id, 10);
        expect(bloc.state.services.items.single.id, 100);
        expect(appointments.slotCalls.single, (
          date: DateTime(2026, 12),
          facility: 2,
        ));
        expect(bloc.state.slotGroups.single.slots.single.id, 1);
        expect(bloc.state.availableDates, [DateTime(2026, 12, 2)]);
      },
    );

    test('open days unknown when they fail to load', () async {
      appointments.dates = const Left(NetworkFailure());
      final bloc = build()
        ..add(const BookingCatalogEvent.facilitySelected(_ltn));
      addTearDown(bloc.close);
      await pumpEventQueue();
      expect(bloc.state.availableDates, isNull);
    });

    test('late responses of the previous facility are dropped', () async {
      appointments.pendingSlots[2] = Completer();
      catalog.pendingSpecialties[2] = Completer();
      final bloc = build()
        ..add(const BookingCatalogEvent.facilitySelected(_ltn));
      addTearDown(bloc.close);
      await pumpEventQueue();
      bloc.add(const BookingCatalogEvent.facilitySelected(_other));
      await pumpEventQueue();
      expect(bloc.state.specialties.items.single.id, 7);
      expect(bloc.state.slots.items.single.id, 1);

      catalog.pendingSpecialties[2]!.complete(
        Right(_page(const [SpecialtyModel(id: 99)])),
      );
      appointments.pendingSlots[2]!.complete(
        Right(_page(const [TimeSlotModel(id: 99)])),
      );
      await pumpEventQueue();
      expect(bloc.state.facility, _other);
      expect(bloc.state.specialties.items.single.id, 7);
      expect(bloc.state.slots.items.single.id, 1);
    });

    test(
      'a reload keeps the selected slot only while it can be picked',
      () async {
        final bloc = build()
          ..add(const BookingCatalogEvent.facilitySelected(_ltn));
        addTearDown(bloc.close);
        await pumpEventQueue();
        bloc.add(
          BookingCatalogEvent.slotSelected(bloc.state.slots.items.first),
        );
        await pumpEventQueue();

        bloc.add(const BookingCatalogEvent.reloadRequested(BookingList.slots));
        await pumpEventQueue();
        expect(bloc.state.slot?.id, 1);

        appointments.slots = const [
          TimeSlotModel(
            id: 1,
            session: SlotSessionModel(capacity: 1, booked: 1, hardLimit: true),
          ),
        ];
        bloc.add(const BookingCatalogEvent.reloadRequested(BookingList.slots));
        await pumpEventQueue();
        expect(bloc.state.slot, isNull, reason: 'session became full');
      },
    );

    test('changing the date reloads slots and clears the slot', () async {
      final bloc = build()
        ..add(const BookingCatalogEvent.facilitySelected(_ltn));
      addTearDown(bloc.close);
      await pumpEventQueue();
      bloc.add(BookingCatalogEvent.slotSelected(bloc.state.slots.items.first));
      bloc.add(BookingCatalogEvent.dateSelected(DateTime(2026, 12, 5)));
      await pumpEventQueue();
      expect(bloc.state.slot, isNull);
      expect(appointments.slotCalls.last.date, DateTime(2026, 12, 5));
    });

    test('initial facility is found on a later page', () async {
      catalog.facilityPages
        ..[1] = _page(const [FacilityModel(id: 1)], pages: 2)
        ..[2] = _page(const [_other], page: 2, pages: 2);
      final bloc = build()
        ..add(const BookingCatalogEvent.started(initialFacilityId: 3));
      addTearDown(bloc.close);
      await pumpEventQueue();
      expect(catalog.facilityCalls, [1, 2]);
      expect(bloc.state.facility, _other);
      expect(bloc.state.facilities.items.map((f) => f.id), [1, 3]);
    });
  });

  group('specialty filter', () {
    test(
      'reloads doctors and services with ?specialtyId=, back when null',
      () async {
        final bloc = build()
          ..add(const BookingCatalogEvent.facilitySelected(_ltn));
        addTearDown(bloc.close);
        await pumpEventQueue();
        bloc.add(
          const BookingCatalogEvent.specialtySelected(SpecialtyModel(id: 7)),
        );
        await pumpEventQueue();
        expect(catalog.doctorCalls.last.specialty, 7);
        expect(catalog.serviceCalls.last.specialty, 7);
        expect(bloc.state.doctors.items.single.id, 27);
        expect(bloc.state.doctorFilterSpecialtyId, 7);

        bloc.add(const BookingCatalogEvent.specialtySelected(null));
        await pumpEventQueue();
        expect(catalog.doctorCalls.last.specialty, isNull);
        expect(bloc.state.doctorFilterSpecialtyId, isNull);
        expect(bloc.state.doctors.items.single.id, 10);
      },
    );

    test(
      'service without specialty is cleared; doctor of unknown specialty stays',
      () async {
        final bloc = build()
          ..add(const BookingCatalogEvent.facilitySelected(_ltn));
        addTearDown(bloc.close);
        await pumpEventQueue();
        bloc
          ..add(
            const BookingCatalogEvent.serviceSelected(
              MedicalServiceModel(id: 1),
            ),
          )
          ..add(const BookingCatalogEvent.doctorSelected(DoctorModel(id: 5)))
          ..add(
            const BookingCatalogEvent.specialtySelected(SpecialtyModel(id: 7)),
          );
        await pumpEventQueue();
        expect(bloc.state.service, isNull);
        expect(bloc.state.doctor?.id, 5, reason: 'prefilled when rescheduling');

        bloc
          ..add(
            const BookingCatalogEvent.doctorSelected(
              DoctorModel(id: 6, specialty: SpecialtyModel(id: 3)),
            ),
          )
          ..add(
            const BookingCatalogEvent.specialtySelected(SpecialtyModel(id: 8)),
          );
        await pumpEventQueue();
        expect(bloc.state.doctor, isNull, reason: 'other specialty ⇒ 400');
      },
    );

    test('mixed cached pages are filtered on every page', () async {
      for (var p = 1; p <= 3; p++) {
        catalog.doctorPages[p] = _page(
          [
            if (p != 2)
              DoctorModel(id: p, specialty: const SpecialtyModel(id: 7)),
            DoctorModel(id: 10 + p, specialty: const SpecialtyModel(id: 8)),
            DoctorModel(id: 20 + p),
          ],
          page: p,
          pages: 3,
        );
      }
      final bloc = build()
        ..add(const BookingCatalogEvent.facilitySelected(_ltn));
      addTearDown(bloc.close);
      await pumpEventQueue();
      expect(bloc.state.doctors.items, hasLength(3));

      bloc.add(
        const BookingCatalogEvent.specialtySelected(SpecialtyModel(id: 7)),
      );
      await pumpEventQueue();
      expect(bloc.state.doctors.items.map((d) => d.id), [1]);

      // Page 2 has no match but paging must still move on.
      for (var p = 2; p <= 3; p++) {
        bloc.add(const BookingCatalogEvent.moreRequested(BookingList.doctors));
        await pumpEventQueue();
        expect(bloc.state.doctors.data?.page, p);
        expect(bloc.state.doctors.hasMore, p < 3);
      }
      expect(bloc.state.doctors.items.map((d) => d.id), [1, 3]);
      expect(catalog.doctorCalls.map((c) => c.specialty), [null, 7, 7, 7]);
    });
  });

  group('paging and errors', () {
    test(
      'service search: page 1 with keyword, kept on more, blank clears',
      () async {
        catalog.servicePages
          ..[1] = _page(const [MedicalServiceModel(id: 1)], pages: 2)
          ..[2] = _page(const [MedicalServiceModel(id: 2)], page: 2, pages: 2);
        final bloc = build()
          ..add(const BookingCatalogEvent.facilitySelected(_ltn));
        addTearDown(bloc.close);
        await pumpEventQueue();

        bloc.add(
          const BookingCatalogEvent.serviceSearchChanged('  xét nghiệm '),
        );
        await pumpEventQueue();
        expect(catalog.serviceCalls.last, (
          specialty: null,
          search: 'xét nghiệm',
          page: 1,
        ));

        bloc.add(const BookingCatalogEvent.moreRequested(BookingList.services));
        await pumpEventQueue();
        expect(catalog.serviceCalls.last.search, 'xét nghiệm');
        expect(catalog.serviceCalls.last.page, 2);
        expect(bloc.state.services.items.map((s) => s.id), [1, 2]);

        bloc.add(const BookingCatalogEvent.moreRequested(BookingList.services));
        await pumpEventQueue();
        expect(catalog.serviceCalls.last.page, 2, reason: 'exhausted');

        bloc.add(const BookingCatalogEvent.serviceSearchChanged(''));
        await pumpEventQueue();
        expect(catalog.serviceCalls.last.search, isNull);
        expect(bloc.state.serviceSearch, isNull);
      },
    );

    test('doctor list error is kept in state; reload retries', () async {
      catalog.doctorFailure = const NetworkFailure();
      final bloc = build()
        ..add(const BookingCatalogEvent.facilitySelected(_ltn));
      addTearDown(bloc.close);
      await pumpEventQueue();
      expect(bloc.state.doctors.status, LoadStatus.error);
      expect(bloc.state.doctors.failure, isA<NetworkFailure>());

      catalog.doctorFailure = null;
      bloc.add(const BookingCatalogEvent.reloadRequested(BookingList.doctors));
      await pumpEventQueue();
      expect(bloc.state.doctors.status, LoadStatus.success);
      expect(bloc.state.doctors.items.single.id, 10);
    });
  });
}
