import 'package:freezed_annotation/freezed_annotation.dart';

import '../base/json_converters.dart';
import '../facility/facility_code_interceptor.dart';
import 'appointment_status.dart';
import 'micom_candidate_model.dart';

part 'appointment_model.freezed.dart';
part 'appointment_model.g.dart';

/// An appointment (`AppointmentDto`), as returned to both patients and
/// staff. Staff-only fields (`micom*`, `accepted*`, `cskhNote`) are empty
/// for patients. List endpoints (`appointments/search`, `upcoming`) return
/// `AppointmentListDto`, a subset of these fields: the rest reads as null /
/// default.
// ignore_for_file: invalid_annotation_target
@freezed
abstract class AppointmentModel with _$AppointmentModel {
  const AppointmentModel._();

  const factory AppointmentModel({
    required int id,
    @Default('') String appointmentCode,
    @Default('') String patientFullName,
    @Default('') String patientPhone,
    @LenientDateTimeConverter() DateTime? patientDob,
    String? patientGender,

    /// Set when the account was deleted: hide identifying data.
    String? userDeleteAt,
    @Default('') String facilityName,
    String? doctorName,
    String? specialtyName,
    String? serviceName,
    @LenientDateTimeConverter() DateTime? appointmentDate,

    /// `HH:mm:ss` (time of day).
    @Default('') String startTime,
    @Default('') String endTime,
    String? reason,
    @JsonKey(fromJson: AppointmentStatus.fromJson)
    @Default(AppointmentStatus.unknown)
    AppointmentStatus status,

    @JsonKey(fromJson: WaitingStatus.fromJson) WaitingStatus? waitingStatus,

    /// Vietnamese status label from the backend (one per status).
    @Default('') String displayStatus,

    /// Patient may cancel (decided by the backend).
    @LenientBoolConverter() @Default(false) bool canCancel,
    String? cskhNote,
    @LenientDateTimeConverter() DateTime? createdAt,

    /// Set when booked for a family member.
    @LenientIntConverter() int? familyMemberId,
    Object? relationship,
    @LenientIntConverter() int? facilityId,
    @LenientIntConverter() int? doctorId,
    @LenientIntConverter() int? specialtyId,
    @LenientIntConverter() int? serviceId,
    @LenientIntConverter() int? slotId,
    @JsonKey(fromJson: _asString) String? patientId,

    @JsonKey(fromJson: MicomPushStatus.fromJson)
    MicomPushStatus? micomPushStatus,

    /// MICOM booking id (REL001) once pushed.
    String? micomRelid,
    @JsonKey(fromJson: parseMicomCandidates)
    @Default([])
    List<MicomCandidateModel> micomCandidates,

    /// Why staff must pick the record (`WAITING_PATIENT`) or why the push
    /// failed.
    String? micomPushReason,

    /// `APP`, `CSKH` or `JOB`.
    String? statusSource,

    /// Only in cancel / reschedule responses of a pushed appointment: staff
    /// must fix [micomRelid] in MICOM by hand; the envelope `message` says
    /// what to do.
    @LenientBoolConverter() @Default(false) bool micomFixRequired,

    /// Staff can cancel without fixing MICOM (not pushed yet).
    @LenientBoolConverter() @Default(false) bool canStaffCancelUnpushed,

    /// Staff member handling the appointment.
    @LenientIntConverter() int? acceptedById,
    String? acceptedByName,
    @LenientBoolConverter() @Default(false) bool acceptedByMe,

    /// MICOM visit id (REG001.REGID) matched when the patient came.
    String? micomRegid,

    /// MICOM facility code of the appointment (`S006`…).
    String? facilityCode,
    @LenientDateTimeConverter() DateTime? acceptedAt,
    @LenientDateTimeConverter() DateTime? confirmedAt,
    @LenientDateTimeConverter() DateTime? checkedInAt,
    @LenientDateTimeConverter() DateTime? missedAt,
    @LenientDateTimeConverter() DateTime? cancelledAt,
    @LenientDateTimeConverter() DateTime? updatedAt,
    String? cancelReason,

    /// Staff account that booked it; `null` = booked by the patient.
    String? bookedBy,
  }) = _AppointmentModel;

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);

  bool get isBookedByStaff => (bookedBy ?? '').trim().isNotEmpty;

  bool get isUserDeleted => userDeleteAt?.trim().isNotEmpty ?? false;

  bool get isMissed => waitingStatus == WaitingStatus.missed;

  /// Start time `HH:mm`.
  String get formattedTime => hhmm(startTime);

  bool get isWaitingMicomPatient =>
      micomPushStatus == MicomPushStatus.waitingPatient;

  /// Written to MICOM (REL001): later cancel / reschedule happens only in
  /// the app and staff fix MICOM by hand.
  bool get isPushedToMicom => micomPushStatus == MicomPushStatus.sent;

  /// Cancelling / rescheduling needs a manual MICOM fix.
  bool get cancelNeedsMicomFix =>
      status == AppointmentStatus.confirmed && isPushedToMicom;

  /// Matched MICOM visit id (trimmed), `null` when not matched yet.
  String? get visitRegid {
    final value = micomRegid?.trim();
    return (value == null || value.isEmpty) ? null : value;
  }

  /// Facility code to open the visit's results: [facilityCode], else the
  /// [micomRegid] prefix (`S006BA…` ⇒ `S006`).
  String? get visitFacilityCode =>
      FacilityCodeInterceptor.forRegserid(facilityCode, visitRegid);
}

/// `HH:mm` from `HH:mm[:ss]`.
String hhmm(String time) {
  final t = time.trim();
  return t.length >= 5 ? t.substring(0, 5) : t;
}

String? _asString(Object? json) => json?.toString();
