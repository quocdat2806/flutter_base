import 'package:api_client/api_client.dart';
import 'package:core/core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:utils/utils.dart';

import '../base/backend_format.dart';
import '../base/json_converters.dart';
import '../base/repository_mixin.dart';
import 'appointment_model.dart';
import 'appointment_repository.dart';
import 'appointment_requests.dart';
import 'appointment_status.dart';
import 'time_slot_model.dart';

/// Paths of [AppointmentRepositoryImpl]; `{id}` is the appointment or
/// facility id.
final class AppointmentEndpoints {
  const AppointmentEndpoints({
    this.slots = 'slots',
    this.availableDates = 'facilities/{id}/available-dates',
    this.create = 'appointments',
    this.duplicateCheck = 'appointments/duplicate-check',
    this.search = 'appointments/search',
    this.upcoming = 'appointments/upcoming',
    this.detail = 'appointments/{id}',
    this.cancel = 'appointments/{id}/cancel',
  });

  final String slots;
  final String availableDates;
  final String create;
  final String duplicateCheck;
  final String search;
  final String upcoming;
  final String detail;
  final String cancel;
}

final class AppointmentRepositoryImpl
    with RepositoryMixin
    implements AppointmentRepository {
  const AppointmentRepositoryImpl(
    this._api, {
    this.endpoints = const AppointmentEndpoints(),
    this.shape = backendShape,
  });

  final ApiClient _api;
  final AppointmentEndpoints endpoints;

  /// Response format; [backendShape] unless the app's backend differs.
  final ResponseShape shape;

  static const _datesPageSize = 100;

  /// Stops runaway paging (3 pages cover the 90-day date picker).
  static const _maxDatePages = 5;

  @override
  AsyncResult<Paginated<TimeSlotModel>> getSlots({
    required DateTime date,
    required int facilityId,
    int page = 1,
    int size = 100,
  }) => safeCall(
    () => _api.get(
      endpoints.slots,
      query: {
        'date': DateFormatter.apiDate(date),
        'facilityId': facilityId,
        'includePast': true,
        ...shape.pageQuery(page: page, size: size),
      },
      decoder: shape.page(TimeSlotModel.fromJson),
    ),
  );

  @override
  AsyncResult<List<DateTime>> getAvailableDates({
    required int facilityId,
    required DateTime from,
    required DateTime to,
  }) => safeCall(() async {
    final dates = <DateTime>{};
    for (var page = 1; page <= _maxDatePages; page++) {
      final result = await _api.get(
        _path(endpoints.availableDates, facilityId),
        query: {
          'from': DateFormatter.apiDate(from),
          'to': DateFormatter.apiDate(to),
          ...shape.pageQuery(page: page, size: _datesPageSize),
        },
        decoder: shape.pageOf(parseApiDate),
      );
      dates.addAll(result.items.whereType<DateTime>());
      if (!result.hasMore || result.items.isEmpty) break;
    }
    return dates.toList()..sort();
  });

  @override
  AsyncResult<AppointmentModel> createAppointment(
    CreateAppointmentRequest request,
  ) => safeCall(
    () => _api.post(
      endpoints.create,
      data: request.toJson(),
      decoder: shape.object(AppointmentModel.fromJson),
    ),
  );

  @override
  AsyncResult<bool> checkDuplicate(DuplicateAppointmentCheckRequest request) =>
      safeCall(
        () => _api.post(
          endpoints.duplicateCheck,
          data: request.toJson(),
          decoder: shape.object((json) => json['duplicate'] == true),
        ),
      );

  @override
  AsyncResult<Paginated<AppointmentModel>> searchAppointments({
    int? facilityId,
    AppointmentStatus? status,
    DateTime? dateFrom,
    DateTime? dateTo,
    AppointmentPeriod? period,
    int page = 1,
    int size = 20,
    CancelToken? cancelToken,
  }) => safeCall(
    () => _api.post(
      endpoints.search,
      data: {
        'facilityId': ?facilityId,
        'status': ?status?.apiValue,
        'appointmentDateFrom': ?_dmy(dateFrom),
        'appointmentDateTo': ?_dmy(dateTo),
        'period': ?period?.apiValue,
        ...shape.pageQuery(page: page, size: size),
      },
      cancelToken: cancelToken,
      decoder: shape.page(AppointmentModel.fromJson),
    ),
  );

  @override
  AsyncResult<AppointmentModel?> getUpcomingAppointment() => safeCall(
    () => _api.get(
      endpoints.upcoming,
      decoder: shape.nullable(AppointmentModel.fromJson),
    ),
  );

  @override
  AsyncResult<AppointmentModel> getAppointment(int id) => safeCall(
    () => _api.get(
      _path(endpoints.detail, id),
      decoder: shape.object(AppointmentModel.fromJson),
    ),
  );

  @override
  AsyncResult<Unit> cancelAppointment(int id, {String? reason}) {
    final text = reason?.trim() ?? '';
    return safeCall(() async {
      await _api.put<void>(
        _path(endpoints.cancel, id),
        data: {if (text.isNotEmpty) 'reason': text},
        decoder: Decoders.none,
      );
      return unit;
    });
  }

  static String _path(String template, int id) =>
      template.replaceAll('{id}', '$id');

  static String? _dmy(DateTime? d) => d == null ? null : DateFormatter.date(d);

  /// A day from the API: `yyyy-MM-dd`, `yyyy/MM/dd`, `dd/MM/yyyy`, ISO or
  /// `[y, m, d]`; anything else ⇒ `null`.
  static DateTime? parseApiDate(Object? raw) {
    if (raw is List && raw.length >= 3 && raw.take(3).every((e) => e is num)) {
      return DateTime(
        (raw[0] as num).toInt(),
        (raw[1] as num).toInt(),
        (raw[2] as num).toInt(),
      );
    }
    if (raw is String) {
      final slash = RegExp(
        r'^(\d{4})/(\d{1,2})/(\d{1,2})$',
      ).firstMatch(raw.trim());
      final parsed = slash != null
          ? DateTime(
              int.parse(slash[1]!),
              int.parse(slash[2]!),
              int.parse(slash[3]!),
            )
          : const LenientDateTimeConverter().fromJson(raw);
      return parsed == null
          ? null
          : DateTime(parsed.year, parsed.month, parsed.day);
    }
    return null;
  }
}
