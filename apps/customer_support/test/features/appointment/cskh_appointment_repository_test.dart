import 'package:customer_support/features/appointment/data/cskh_appointment_filter.dart';
import 'package:customer_support/features/appointment/data/cskh_appointment_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repositories/repositories.dart';
import 'package:repositories/testing.dart';

void main() {
  final today = DateTime(2026, 12, 3, 9);

  (CskhAppointmentRepositoryImpl, JsonAdapter) setUpRepo(Object? body) {
    final adapter = JsonAdapter((_) => body);
    return (
      CskhAppointmentRepositoryImpl(apiWith(adapter), now: () => today),
      adapter,
    );
  }

  test('no date picked ⇒ from today, page query, parses items', () async {
    final (repo, adapter) = setUpRepo(
      ok(
        page([
          {'id': 1, 'status': 'booked', 'acceptedById': '5'},
        ], total: 30),
      ),
    );
    final result = await repo.getAppointments(facilityId: 2, search: '  ');

    final p = result.getOrElse((f) => throw f);
    expect(p.items.single.status, AppointmentStatus.booked);
    expect(p.items.single.acceptedById, 5);
    expect(p.hasMore, isTrue);
    expect(adapter.requests.single.uri.path, '/v1/cskh/appointments');
    expect(adapter.requests.single.queryParameters, {
      'facilityId': 2,
      'date': '2026-12-03',
      'page': 1,
      'size': 20,
    });
  });

  test('filter ⇒ created range, status, catalog ids, staff, sort', () async {
    final (repo, adapter) = setUpRepo(ok(page([])));
    await repo.getAppointments(
      search: ' 0912 ',
      filter: CskhAppointmentFilter(
        status: AppointmentStatus.waitingForExam,
        dateType: CskhDateType.created,
        fromDate: DateTime(2026, 11, 1),
        toDate: DateTime(2026, 11, 30),
        specialty: const SpecialtyModel(id: 3, name: 'Nội'),
        doctor: const DoctorModel(id: 9, fullName: 'A'),
        acceptedById: 7,
        sort: CskhAppointmentSort.createdDesc,
      ),
      page: 2,
    );
    expect(adapter.requests.single.queryParameters, {
      'createdDateFrom': '2026-11-01',
      'createdDateTo': '2026-11-30',
      'sort': 'CREATED_DESC',
      'status': 'WAITING_FOR_EXAM',
      'specialtyId': 3,
      'doctorId': 9,
      'acceptedById': 7,
      'search': '0912',
      'page': 2,
      'size': 20,
    });
  });

  test('all dates or only an end date ⇒ no implicit today', () async {
    final (repo, adapter) = setUpRepo(ok(page([])));
    await repo.getAppointments(
      filter: const CskhAppointmentFilter(allDates: true),
    );
    await repo.getAppointments(
      filter: CskhAppointmentFilter(toDate: DateTime(2026, 12, 10)),
    );
    expect(adapter.requests[0].queryParameters['allDates'], true);
    expect(adapter.requests[0].queryParameters.containsKey('date'), isFalse);
    expect(adapter.requests[1].queryParameters['dateTo'], '2026-12-10');
    expect(adapter.requests[1].queryParameters.containsKey('date'), isFalse);
  });

  test('staff options', () async {
    final (repo, _) = setUpRepo(
      ok([
        {'staffId': 4, 'fullName': 'Lan', 'role': 'CSKH', 'active': true},
      ]),
    );
    final staff = (await repo.getStaff()).getOrElse((f) => throw f);
    expect(staff.single.staffId, 4);
    expect(staff.single.fullName, 'Lan');
  });

  test('summary: date range query + parse', () async {
    final (repo, adapter) = setUpRepo(
      ok({
        'date': '03/12/2026',
        'total': 9,
        'booked': 2,
        'accepted': 3,
        'confirmed': 4,
      }),
    );
    final summary = (await repo.getAppointmentSummary(
      facilityId: 2,
      date: DateTime(2026, 12, 3),
      dateTo: DateTime(2026, 12, 10),
    )).getOrElse((f) => throw f);

    expect(summary.total, 9);
    expect(summary.booked, 2);
    expect(adapter.requests.single.uri.path, '/v1/cskh/appointments/summary');
    expect(adapter.requests.single.queryParameters, {
      'facilityId': 2,
      'date': '2026-12-03',
      'dateTo': '2026-12-10',
    });
  });

  test('summary: no date ⇒ only facility, no date params', () async {
    final (repo, adapter) = setUpRepo(ok({'total': 0}));
    await repo.getAppointmentSummary();
    expect(adapter.requests.single.queryParameters, isEmpty);
  });
}
