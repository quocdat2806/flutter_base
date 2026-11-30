import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:utils/utils.dart';

part 'appointment_requests.freezed.dart';
part 'appointment_requests.g.dart';

// ignore_for_file: invalid_annotation_target

/// Body of `POST appointments`. The date and time come from [slotId].
@Freezed(fromJson: false, toJson: true)
abstract class CreateAppointmentRequest with _$CreateAppointmentRequest {
  @JsonSerializable(createFactory: false, includeIfNull: false)
  const factory CreateAppointmentRequest({
    required int facilityId,
    required int slotId,

    /// Name and phone of the person examined.
    required String fullName,
    required String phone,

    /// Required, ≤ 1000 chars.
    required String reason,
    int? doctorId,
    int? specialtyId,
    int? serviceId,

    /// Family member id when booking for someone else; `null` for oneself.
    int? familyMemberId,

    /// Date of birth and `MALE`|`FEMALE`|`OTHER` of the person examined
    /// (required for the new apps); the backend keeps this snapshot for the
    /// MICOM push.
    @JsonKey(toJson: _dmy) required DateTime patientDob,
    required String patientGender,
  }) = _CreateAppointmentRequest;
}

/// Body of `POST appointments/duplicate-check`.
@Freezed(fromJson: false, toJson: true)
abstract class DuplicateAppointmentCheckRequest
    with _$DuplicateAppointmentCheckRequest {
  @JsonSerializable(createFactory: false)
  const factory DuplicateAppointmentCheckRequest({
    required int facilityId,
    required int slotId,
    int? doctorId,
    int? specialtyId,
    int? serviceId,
    int? familyMemberId,
  }) = _DuplicateAppointmentCheckRequest;
}

String _dmy(DateTime d) => DateFormatter.date(d);
