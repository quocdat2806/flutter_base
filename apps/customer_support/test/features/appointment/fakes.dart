import 'dart:async';

import 'package:core/core.dart';
import 'package:customer_support/features/appointment/data/cskh_appointment_filter.dart';
import 'package:customer_support/features/appointment/data/cskh_appointment_repository.dart';
import 'package:customer_support/features/appointment/data/staff_option_model.dart';
import 'package:customer_support/features/home/data/appointment_summary_model.dart';
import 'package:customer_support/features/notification/data/notification_repository.dart';
import 'package:customer_support/features/notification/data/staff_notification_model.dart';
import 'package:fpdart/fpdart.dart';
import 'package:repositories/repositories.dart';

Paginated<T> pageOf<T>(List<T> items, {int page = 1, bool more = false}) =>
    Paginated(items: items, page: page, pageSize: 20, knownHasMore: more);

AppointmentModel appt(int id) => AppointmentModel(
  id: id,
  appointmentCode: 'LH$id',
  patientFullName: 'Bệnh nhân $id',
  patientPhone: '0912345678',
  facilityName: 'Cơ sở HN',
  startTime: '08:30:00',
  appointmentDate: DateTime(2026, 12, 3),
  status: AppointmentStatus.booked,
  acceptedByName: 'Lan',
);

class Calls {
  final List<
    ({int? facilityId, CskhAppointmentFilter filter, String? search, int page})
  >
  list = [];
  int staff = 0;
}

class FakeCskhRepo implements CskhAppointmentRepository {
  FakeCskhRepo(this.calls);
  final Calls calls;

  /// Answer per call; default: one item, more pages.
  Completer<Either<Failure, Paginated<AppointmentModel>>>? hold;

  int acceptCalls = 0;

  @override
  AsyncResult<Paginated<AppointmentModel>> getAppointments({
    int? facilityId,
    CskhAppointmentFilter filter = const CskhAppointmentFilter(),
    String? search,
    int page = 1,
    int size = 20,
  }) async {
    calls.list.add((
      facilityId: facilityId,
      filter: filter,
      search: search,
      page: page,
    ));
    final h = hold;
    if (h != null) return h.future;
    return Right(pageOf([appt(page * 10)], page: page, more: page < 2));
  }

  @override
  AsyncResult<List<StaffOptionModel>> getStaff() async {
    calls.staff++;
    return const Right([StaffOptionModel(staffId: 1, fullName: 'Lan')]);
  }

  @override
  AsyncResult<AppointmentSummaryModel> getAppointmentSummary({
    int? facilityId,
    DateTime? date,
    DateTime? dateTo,
  }) async => const Right(AppointmentSummaryModel());

  @override
  AsyncResult<Unit> acceptAppointment(int id) async {
    acceptCalls++;
    return Right(unit);
  }

  @override
  AsyncResult<Unit> releaseAppointment(int id) async => Right(unit);

  @override
  AsyncResult<Unit> takeoverAppointment(int id) async => Right(unit);

  @override
  AsyncResult<Unit> confirmAppointment(int id) async => Right(unit);

  @override
  AsyncResult<Unit> rescheduleAppointment(
    int id, {
    required int facilityId,
    required int slotId,
    required String appointmentDate,
    int? doctorId,
    int? specialtyId,
    int? serviceId,
    String? reason,
  }) async => Right(unit);
}

class FakeFacilityRepo implements FacilityRepository {
  final requested = <String>[];

  @override
  AsyncResult<Paginated<FacilityModel>> getFacilities({
    int page = 1,
    int size = 20,
  }) async => Right(pageOf([const FacilityModel(id: 1, name: 'HN')]));

  @override
  AsyncResult<Paginated<SpecialtyModel>> getSpecialties({
    required int facilityId,
    int page = 1,
    int size = 20,
  }) async {
    requested.add('specialties:$facilityId:$page');
    return Right(
      pageOf(
        [SpecialtyModel(id: page, name: 'S$page')],
        page: page,
        more: true,
      ),
    );
  }

  @override
  AsyncResult<Paginated<MedicalServiceModel>> getServices({
    required int facilityId,
    int? specialtyId,
    String? search,
    int page = 1,
    int size = 20,
  }) async {
    requested.add('services:$facilityId');
    return Right(pageOf(const [MedicalServiceModel(id: 1, name: 'DV')]));
  }

  @override
  AsyncResult<Paginated<DoctorModel>> getDoctors({
    required int facilityId,
    int? specialtyId,
    int page = 1,
    int size = 20,
  }) async {
    requested.add('doctors:$facilityId');
    return const Left(NetworkFailure());
  }
}

class FakeAppointmentRepo implements AppointmentRepository {
  Either<Failure, AppointmentModel> answer = Right(
    appt(1).copyWith(cskhNote: 'full'),
  );

  final requestedIds = <int>[];

  @override
  AsyncResult<AppointmentModel> getAppointment(int id) async {
    requestedIds.add(id);
    return answer;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Quiet notification repo: no items, no unread — for the shell / badge.
class FakeNotificationRepo implements NotificationRepository {
  @override
  AsyncResult<Paginated<StaffNotificationModel>> getNotifications({
    bool unreadOnly = false,
    int? facilityId,
    int page = 1,
    int size = 20,
  }) async => Right(pageOf([]));

  @override
  AsyncResult<int> getUnreadCount({int? facilityId}) async => const Right(0);

  @override
  AsyncResult<void> markRead(int id) async => const Right(null);

  @override
  AsyncResult<void> resolve(int id) async => const Right(null);

  @override
  AsyncResult<void> markAllRead({int? facilityId}) async => const Right(null);
}
