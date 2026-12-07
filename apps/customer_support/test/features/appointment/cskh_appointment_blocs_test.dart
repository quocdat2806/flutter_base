import 'dart:async';

import 'package:core/core.dart';
import 'package:customer_support/features/appointment/data/cskh_appointment_filter.dart';
import 'package:customer_support/features/appointment/presentation/bloc/detail/cskh_appointment_detail_bloc.dart';
import 'package:customer_support/features/appointment/presentation/bloc/filter_options/cskh_filter_options_bloc.dart';
import 'package:customer_support/features/appointment/presentation/bloc/list/cskh_appointment_list_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:repositories/repositories.dart';

import 'fakes.dart';

void main() {
  group('CskhAppointmentListBloc', () {
    late Calls calls;
    late FakeCskhRepo repo;
    late CskhAppointmentListBloc bloc;

    setUp(() {
      calls = Calls();
      repo = FakeCskhRepo(calls);
      bloc = CskhAppointmentListBloc(repo, FakeFacilityRepo());
    });
    tearDown(() => bloc.close());

    test('started loads facilities and the first page; more appends', () async {
      bloc.add(const CskhAppointmentListEvent.started());
      await pumpEventQueue();
      expect(bloc.state.facilities.items.single.name, 'HN');
      expect(bloc.state.appointments.items.map((a) => a.id), [10]);

      bloc.add(const CskhAppointmentListEvent.moreRequested());
      await pumpEventQueue();
      expect(bloc.state.appointments.items.map((a) => a.id), [10, 20]);
      expect(calls.list.last.page, 2);

      // Last page reached: no more request.
      bloc.add(const CskhAppointmentListEvent.moreRequested());
      await pumpEventQueue();
      expect(calls.list, hasLength(2));
    });

    test('another facility drops specialty/service/doctor', () async {
      const specialty = SpecialtyModel(id: 3, name: 'Nội');
      bloc.add(
        const CskhAppointmentListEvent.filterApplied(
          CskhAppointmentFilter(
            specialty: specialty,
            status: AppointmentStatus.booked,
          ),
        ),
      );
      await pumpEventQueue();
      bloc.add(
        const CskhAppointmentListEvent.facilitySelected(
          FacilityModel(id: 2, name: 'HCM'),
        ),
      );
      await pumpEventQueue();
      expect(bloc.state.filter.specialty, isNull);
      expect(bloc.state.filter.status, AppointmentStatus.booked);
      expect(calls.list.last.facilityId, 2);
    });

    test('search is trimmed, unchanged search does not reload', () async {
      bloc.add(const CskhAppointmentListEvent.searchChanged(' An '));
      await pumpEventQueue();
      bloc.add(const CskhAppointmentListEvent.searchChanged('An'));
      await pumpEventQueue();
      expect(calls.list.map((c) => c.search), ['An']);
    });

    test('a slower, older response is dropped', () async {
      final first = Completer<Either<Failure, Paginated<AppointmentModel>>>();
      repo.hold = first;
      bloc.add(const CskhAppointmentListEvent.searchChanged('old'));
      await pumpEventQueue();
      repo.hold = null;
      bloc.add(const CskhAppointmentListEvent.searchChanged('new'));
      await pumpEventQueue();
      first.complete(Right(pageOf([appt(99)])));
      await pumpEventQueue();
      expect(bloc.state.search, 'new');
      expect(bloc.state.appointments.items.map((a) => a.id), [10]);
    });

    test('error keeps the failure for the retry UI', () async {
      final h = Completer<Either<Failure, Paginated<AppointmentModel>>>()
        ..complete(const Left(NetworkFailure()));
      repo.hold = h;
      bloc.add(const CskhAppointmentListEvent.refreshRequested());
      await pumpEventQueue();
      expect(bloc.state.appointments.status, LoadStatus.error);
      expect(bloc.state.appointments.failure, isA<NetworkFailure>());
    });
  });

  group('CskhFilterOptionsBloc', () {
    test('facility loads the three lists; more pages; staff once', () async {
      final facilities = FakeFacilityRepo();
      final calls = Calls();
      final bloc = CskhFilterOptionsBloc(facilities, FakeCskhRepo(calls));
      addTearDown(bloc.close);

      bloc.add(const CskhFilterOptionsEvent.facilityChanged(5));
      await pumpEventQueue();
      expect(facilities.requested, [
        'specialties:5:1',
        'services:5',
        'doctors:5',
      ]);
      expect(bloc.state.specialties.items.single.id, 1);
      expect(bloc.state.services.items, hasLength(1));
      expect(bloc.state.doctors.status, LoadStatus.error);

      bloc.add(
        const CskhFilterOptionsEvent.moreRequested(
          FilterOptionList.specialties,
        ),
      );
      await pumpEventQueue();
      expect(bloc.state.specialties.items.map((s) => s.id), [1, 2]);

      bloc
        ..add(const CskhFilterOptionsEvent.staffRequested())
        ..add(const CskhFilterOptionsEvent.staffRequested());
      await pumpEventQueue();
      expect(calls.staff, 1);
      expect(bloc.state.staff.single.fullName, 'Lan');

      bloc.add(const CskhFilterOptionsEvent.facilityChanged(null));
      await pumpEventQueue();
      expect(bloc.state.specialties.items, isEmpty);
      expect(bloc.state.staff, hasLength(1));
    });
  });

  group('CskhAppointmentDetailBloc', () {
    test('shows the list row, then the full record; error keeps it', () async {
      final repo = FakeAppointmentRepo();
      final bloc = CskhAppointmentDetailBloc(repo, FakeCskhRepo(Calls()), 1, initial: appt(1));
      addTearDown(bloc.close);
      expect(bloc.state.appointment?.id, 1);

      bloc.add(const CskhAppointmentDetailEvent.refreshRequested());
      await pumpEventQueue();
      expect(bloc.state.appointment?.cskhNote, 'full');

      repo.answer = const Left(NetworkFailure());
      bloc.add(const CskhAppointmentDetailEvent.refreshRequested());
      await pumpEventQueue();
      expect(bloc.state.status, LoadStatus.error);
      expect(bloc.state.appointment?.cskhNote, 'full');
    });

    test('opened from a link: nothing, then the record by id', () async {
      final bloc = CskhAppointmentDetailBloc(FakeAppointmentRepo(), FakeCskhRepo(Calls()), 1);
      addTearDown(bloc.close);
      expect(bloc.state.appointment, isNull);
      bloc.add(const CskhAppointmentDetailEvent.refreshRequested());
      await pumpEventQueue();
      expect(bloc.state.appointment?.cskhNote, 'full');
    });

    test('accept calls the repo then reloads the record', () async {
      final cskh = FakeCskhRepo(Calls());
      final bloc = CskhAppointmentDetailBloc(
        FakeAppointmentRepo(),
        cskh,
        1,
        initial: appt(1),
      );
      addTearDown(bloc.close);

      bloc.add(const CskhAppointmentDetailEvent.acceptRequested());
      await pumpEventQueue();

      expect(cskh.acceptCalls, 1);
      expect(bloc.state.appointment?.cskhNote, 'full');
      expect(bloc.state.pendingAction, isNull);
    });
  });
}
