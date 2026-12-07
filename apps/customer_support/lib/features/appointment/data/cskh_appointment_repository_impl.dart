import 'package:api_client/api_client.dart';
import 'package:core/core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:repositories/repositories.dart';
import 'package:utils/utils.dart';

import '../../home/data/appointment_summary_model.dart';
import 'cskh_appointment_filter.dart';
import 'cskh_appointment_repository.dart';
import 'staff_option_model.dart';

final class CskhAppointmentEndpoints {
  const CskhAppointmentEndpoints({
    this.list = 'cskh/appointments',
    this.staff = 'cskh/staff',
    this.summary = 'cskh/appointments/summary',
    this.accept = 'cskh/appointments/{id}/accept',
    this.release = 'cskh/appointments/{id}/release',
    this.takeover = 'cskh/appointments/{id}/takeover',
    this.confirm = 'cskh/appointments/{id}/confirm',
    this.reschedule = 'cskh/appointments/{id}/reschedule',
  });

  final String list;
  final String staff;
  final String summary;
  final String accept;
  final String release;
  final String takeover;
  final String confirm;
  final String reschedule;
}

final class CskhAppointmentRepositoryImpl
    with RepositoryMixin
    implements CskhAppointmentRepository {
  CskhAppointmentRepositoryImpl(
    this._api, {
    this.endpoints = const CskhAppointmentEndpoints(),
    this.shape = backendShape,
    DateTime Function() now = DateTime.now,
  }) : _now = now;

  final ApiClient _api;
  final CskhAppointmentEndpoints endpoints;
  final ResponseShape shape;
  final DateTime Function() _now;

  @override
  AsyncResult<Paginated<AppointmentModel>> getAppointments({
    int? facilityId,
    CskhAppointmentFilter filter = const CskhAppointmentFilter(),
    String? search,
    int page = 1,
    int size = 20,
  }) => safeCall(
    () => _api.get(
      endpoints.list,
      query: {
        'facilityId': ?facilityId,
        ..._dateQuery(filter),
        if (filter.allDates) 'allDates': true,
        'sort': ?filter.sort.apiValue,
        'status': ?filter.status?.apiValue,
        'specialtyId': ?filter.specialty?.id,
        'serviceId': ?filter.service?.id,
        'doctorId': ?filter.doctor?.id,
        'acceptedById': ?filter.acceptedById,
        if (search?.trim() case final s? when s.isNotEmpty) 'search': s,
        ...shape.pageQuery(page: page, size: size),
      },
      decoder: shape.page(AppointmentModel.fromJson),
    ),
  );

  /// No date picked (and not "all dates") ⇒ from today on, no end date.
  Map<String, String> _dateQuery(CskhAppointmentFilter f) {
    final from = f.fromDate ?? (f.allDates || f.toDate != null ? null : _now());
    final created = f.dateType == CskhDateType.created;
    return {
      if (from != null)
        created ? 'createdDateFrom' : 'date': DateFormatter.apiDate(from),
      if (f.toDate case final to?)
        created ? 'createdDateTo' : 'dateTo': DateFormatter.apiDate(to),
    };
  }

  @override
  AsyncResult<List<StaffOptionModel>> getStaff() => safeCall(
    () => _api.get(
      endpoints.staff,
      decoder: shape.list(StaffOptionModel.fromJson),
    ),
  );

  @override
  AsyncResult<AppointmentSummaryModel> getAppointmentSummary({
    int? facilityId,
    DateTime? date,
    DateTime? dateTo,
  }) => safeCall(
    () => _api.get(
      endpoints.summary,
      query: {
        'facilityId': ?facilityId,
        if (date != null) 'date': DateFormatter.apiDate(date),
        if (dateTo != null) 'dateTo': DateFormatter.apiDate(dateTo),
      },
      decoder: shape.object(AppointmentSummaryModel.fromJson),
    ),
  );

  @override
  AsyncResult<Unit> acceptAppointment(int id) => _action(endpoints.accept, id);

  @override
  AsyncResult<Unit> releaseAppointment(int id) =>
      _action(endpoints.release, id);

  @override
  AsyncResult<Unit> takeoverAppointment(int id) =>
      _action(endpoints.takeover, id);

  @override
  AsyncResult<Unit> confirmAppointment(int id) =>
      _action(endpoints.confirm, id);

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
  }) => safeCall(() async {
    await _api.put<void>(
      endpoints.reschedule.replaceAll('{id}', '$id'),
      data: {
        'facilityId': facilityId,
        'slotId': slotId,
        'appointmentDate': appointmentDate,
        'doctorId': ?doctorId,
        'specialtyId': ?specialtyId,
        'serviceId': ?serviceId,
        if (reason?.trim() case final r? when r.isNotEmpty) 'reason': r,
      },
      decoder: Decoders.none,
    );
    return unit;
  });

  AsyncResult<Unit> _action(String template, int id) => safeCall(() async {
    await _api.put<void>(
      template.replaceAll('{id}', '$id'),
      decoder: Decoders.none,
    );
    return unit;
  });
}
