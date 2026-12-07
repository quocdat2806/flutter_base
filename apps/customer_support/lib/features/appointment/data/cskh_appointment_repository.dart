import 'package:core/core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:repositories/appointment.dart';

import '../../home/data/appointment_summary_model.dart';
import 'cskh_appointment_filter.dart';
import 'staff_option_model.dart';

/// Staff-side appointment APIs (`cskh/*`). The detail of one appointment is
/// the shared `AppointmentRepository.getAppointment`.
abstract interface class CskhAppointmentRepository {
  /// [search] matches code, name or phone. [facilityId] `null`: all.
  AsyncResult<Paginated<AppointmentModel>> getAppointments({
    int? facilityId,
    CskhAppointmentFilter filter = const CskhAppointmentFilter(),
    String? search,
    int page = 1,
    int size = 20,
  });

  /// Every staff account (locked ones too), for the "accepted by" filter.
  AsyncResult<List<StaffOptionModel>> getStaff();

  /// Tổng quan lịch của ngày [date] (`null` = hôm nay giờ VN); [facilityId]
  /// `null` = mọi cơ sở.
  AsyncResult<AppointmentSummaryModel> getAppointmentSummary({
    int? facilityId,
    DateTime? date,
    DateTime? dateTo,
  });

  /// "Nhận hỗ trợ": `BOOKED` ⇒ `ACCEPTED` của mình (`PUT cskh/appointments/{id}/accept`).
  AsyncResult<Unit> acceptAppointment(int id);

  /// "Bỏ nhận": `ACCEPTED` ⇒ `BOOKED` (`PUT cskh/appointments/{id}/release`).
  AsyncResult<Unit> releaseAppointment(int id);

  /// "Nhận lại" — CSKH quản lý (`PUT cskh/appointments/{id}/takeover`).
  AsyncResult<Unit> takeoverAppointment(int id);

  /// Xác nhận lịch (`PUT cskh/appointments/{id}/confirm`).
  AsyncResult<Unit> confirmAppointment(int id);

  /// Đổi lịch (`PUT cskh/appointments/{id}/reschedule`).
  AsyncResult<Unit> rescheduleAppointment(
    int id, {
    required int facilityId,
    required int slotId,
    required String appointmentDate,
    int? doctorId,
    int? specialtyId,
    int? serviceId,
    String? reason,
  });
}
