import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:repositories/appointment.dart';
import 'package:repositories/facility.dart';

part 'cskh_appointment_filter.freezed.dart';

/// `sort` of `GET cskh/appointments`; an unknown value is a 400.
enum CskhAppointmentSort {
  /// Nearest visit first: the default, `sort` is not sent.
  appointmentTime(null),

  /// Newest bookings first.
  createdDesc('CREATED_DESC');

  const CskhAppointmentSort(this.apiValue);

  final String? apiValue;
}

/// Which date [CskhAppointmentFilter.fromDate] / `toDate` apply to.
enum CskhDateType { appointment, created }

/// Filter of the staff appointment list (status tabs, filter screen, chips).
/// Facility and search text live next to it in the list state.
@freezed
abstract class CskhAppointmentFilter with _$CskhAppointmentFilter {
  const factory CskhAppointmentFilter({
    /// `null`: every status (the "All" tab).
    AppointmentStatus? status,

    /// Inclusive range. Neither set and not [allDates] ⇒ from today on.
    DateTime? fromDate,
    DateTime? toDate,
    @Default(false) bool allDates,
    @Default(CskhDateType.appointment) CskhDateType dateType,

    /// Belong to the selected facility; dropped when it changes.
    SpecialtyModel? specialty,
    MedicalServiceModel? service,
    DoctorModel? doctor,

    /// Staff who accepted the appointment (any status), name for the chip.
    int? acceptedById,
    String? acceptedByName,
    @Default(CskhAppointmentSort.appointmentTime) CskhAppointmentSort sort,
  }) = _CskhAppointmentFilter;

  const CskhAppointmentFilter._();

  CskhAppointmentFilter withoutFacilityItems() =>
      copyWith(specialty: null, service: null, doctor: null);
}
