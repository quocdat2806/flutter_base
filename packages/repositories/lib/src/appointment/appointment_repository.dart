import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import 'appointment_model.dart';
import 'appointment_requests.dart';
import 'appointment_status.dart';
import 'time_slot_model.dart';

/// Booking and the signed-in user's appointments.
abstract interface class AppointmentRepository {
  /// Slots of [date] in the open sessions of [facilityId], including the
  /// ones already started today (`past = true`, shown greyed out).
  AsyncResult<Paginated<TimeSlotModel>> getSlots({
    required DateTime date,
    required int facilityId,
    int page = 1,
    int size = 100,
  });

  /// Days between [from] and [to] where [facilityId] still has future
  /// slots, sorted.
  AsyncResult<List<DateTime>> getAvailableDates({
    required int facilityId,
    required DateTime from,
    required DateTime to,
  });

  /// `409 SLOT_CLOSED` / `SLOT_FULL`: see `AppointmentErrorCodes`.
  AsyncResult<AppointmentModel> createAppointment(
    CreateAppointmentRequest request,
  );

  /// `true` when the same person already has an appointment there.
  AsyncResult<bool> checkDuplicate(DuplicateAppointmentCheckRequest request);

  /// Filters by examination date ([dateFrom] / [dateTo], inclusive).
  AsyncResult<Paginated<AppointmentModel>> searchAppointments({
    int? facilityId,
    AppointmentStatus? status,
    DateTime? dateFrom,
    DateTime? dateTo,
    AppointmentPeriod? period,
    int page = 1,
    int size = 20,
    CancelToken? cancelToken,
  });

  /// Next appointment, `null` when there is none.
  AsyncResult<AppointmentModel?> getUpcomingAppointment();

  AsyncResult<AppointmentModel> getAppointment(int id);

  /// [reason] optional for patients (≤ 500 chars); blank ⇒ not sent.
  AsyncResult<Unit> cancelAppointment(int id, {String? reason});
}
