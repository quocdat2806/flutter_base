// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppointmentModel _$AppointmentModelFromJson(
  Map<String, dynamic> json,
) => _AppointmentModel(
  id: (json['id'] as num).toInt(),
  appointmentCode: json['appointmentCode'] as String? ?? '',
  patientFullName: json['patientFullName'] as String? ?? '',
  patientPhone: json['patientPhone'] as String? ?? '',
  patientDob: const LenientDateTimeConverter().fromJson(json['patientDob']),
  patientGender: json['patientGender'] as String?,
  userDeleteAt: json['userDeleteAt'] as String?,
  facilityName: json['facilityName'] as String? ?? '',
  doctorName: json['doctorName'] as String?,
  specialtyName: json['specialtyName'] as String?,
  serviceName: json['serviceName'] as String?,
  appointmentDate: const LenientDateTimeConverter().fromJson(
    json['appointmentDate'],
  ),
  startTime: json['startTime'] as String? ?? '',
  endTime: json['endTime'] as String? ?? '',
  reason: json['reason'] as String?,
  status: json['status'] == null
      ? AppointmentStatus.unknown
      : AppointmentStatus.fromJson(json['status']),
  waitingStatus: WaitingStatus.fromJson(json['waitingStatus']),
  displayStatus: json['displayStatus'] as String? ?? '',
  canCancel: json['canCancel'] == null
      ? false
      : const LenientBoolConverter().fromJson(json['canCancel']),
  cskhNote: json['cskhNote'] as String?,
  createdAt: const LenientDateTimeConverter().fromJson(json['createdAt']),
  familyMemberId: const LenientIntConverter().fromJson(json['familyMemberId']),
  relationship: json['relationship'],
  facilityId: const LenientIntConverter().fromJson(json['facilityId']),
  doctorId: const LenientIntConverter().fromJson(json['doctorId']),
  specialtyId: const LenientIntConverter().fromJson(json['specialtyId']),
  serviceId: const LenientIntConverter().fromJson(json['serviceId']),
  slotId: const LenientIntConverter().fromJson(json['slotId']),
  patientId: _asString(json['patientId']),
  micomPushStatus: MicomPushStatus.fromJson(json['micomPushStatus']),
  micomRelid: json['micomRelid'] as String?,
  micomCandidates: json['micomCandidates'] == null
      ? const []
      : parseMicomCandidates(json['micomCandidates']),
  micomPushReason: json['micomPushReason'] as String?,
  statusSource: json['statusSource'] as String?,
  micomFixRequired: json['micomFixRequired'] == null
      ? false
      : const LenientBoolConverter().fromJson(json['micomFixRequired']),
  canStaffCancelUnpushed: json['canStaffCancelUnpushed'] == null
      ? false
      : const LenientBoolConverter().fromJson(json['canStaffCancelUnpushed']),
  acceptedById: const LenientIntConverter().fromJson(json['acceptedById']),
  acceptedByName: json['acceptedByName'] as String?,
  acceptedByMe: json['acceptedByMe'] == null
      ? false
      : const LenientBoolConverter().fromJson(json['acceptedByMe']),
  micomRegid: json['micomRegid'] as String?,
  facilityCode: json['facilityCode'] as String?,
  acceptedAt: const LenientDateTimeConverter().fromJson(json['acceptedAt']),
  confirmedAt: const LenientDateTimeConverter().fromJson(json['confirmedAt']),
  checkedInAt: const LenientDateTimeConverter().fromJson(json['checkedInAt']),
  missedAt: const LenientDateTimeConverter().fromJson(json['missedAt']),
  cancelledAt: const LenientDateTimeConverter().fromJson(json['cancelledAt']),
  updatedAt: const LenientDateTimeConverter().fromJson(json['updatedAt']),
  cancelReason: json['cancelReason'] as String?,
  bookedBy: json['bookedBy'] as String?,
);

Map<String, dynamic> _$AppointmentModelToJson(
  _AppointmentModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'appointmentCode': instance.appointmentCode,
  'patientFullName': instance.patientFullName,
  'patientPhone': instance.patientPhone,
  'patientDob': const LenientDateTimeConverter().toJson(instance.patientDob),
  'patientGender': instance.patientGender,
  'userDeleteAt': instance.userDeleteAt,
  'facilityName': instance.facilityName,
  'doctorName': instance.doctorName,
  'specialtyName': instance.specialtyName,
  'serviceName': instance.serviceName,
  'appointmentDate': const LenientDateTimeConverter().toJson(
    instance.appointmentDate,
  ),
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'reason': instance.reason,
  'status': _$AppointmentStatusEnumMap[instance.status]!,
  'waitingStatus': _$WaitingStatusEnumMap[instance.waitingStatus],
  'displayStatus': instance.displayStatus,
  'canCancel': const LenientBoolConverter().toJson(instance.canCancel),
  'cskhNote': instance.cskhNote,
  'createdAt': const LenientDateTimeConverter().toJson(instance.createdAt),
  'familyMemberId': const LenientIntConverter().toJson(instance.familyMemberId),
  'relationship': instance.relationship,
  'facilityId': const LenientIntConverter().toJson(instance.facilityId),
  'doctorId': const LenientIntConverter().toJson(instance.doctorId),
  'specialtyId': const LenientIntConverter().toJson(instance.specialtyId),
  'serviceId': const LenientIntConverter().toJson(instance.serviceId),
  'slotId': const LenientIntConverter().toJson(instance.slotId),
  'patientId': instance.patientId,
  'micomPushStatus': _$MicomPushStatusEnumMap[instance.micomPushStatus],
  'micomRelid': instance.micomRelid,
  'micomCandidates': instance.micomCandidates,
  'micomPushReason': instance.micomPushReason,
  'statusSource': instance.statusSource,
  'micomFixRequired': const LenientBoolConverter().toJson(
    instance.micomFixRequired,
  ),
  'canStaffCancelUnpushed': const LenientBoolConverter().toJson(
    instance.canStaffCancelUnpushed,
  ),
  'acceptedById': const LenientIntConverter().toJson(instance.acceptedById),
  'acceptedByName': instance.acceptedByName,
  'acceptedByMe': const LenientBoolConverter().toJson(instance.acceptedByMe),
  'micomRegid': instance.micomRegid,
  'facilityCode': instance.facilityCode,
  'acceptedAt': const LenientDateTimeConverter().toJson(instance.acceptedAt),
  'confirmedAt': const LenientDateTimeConverter().toJson(instance.confirmedAt),
  'checkedInAt': const LenientDateTimeConverter().toJson(instance.checkedInAt),
  'missedAt': const LenientDateTimeConverter().toJson(instance.missedAt),
  'cancelledAt': const LenientDateTimeConverter().toJson(instance.cancelledAt),
  'updatedAt': const LenientDateTimeConverter().toJson(instance.updatedAt),
  'cancelReason': instance.cancelReason,
  'bookedBy': instance.bookedBy,
};

const _$AppointmentStatusEnumMap = {
  AppointmentStatus.booked: 'booked',
  AppointmentStatus.accepted: 'accepted',
  AppointmentStatus.confirmed: 'confirmed',
  AppointmentStatus.waitingForExam: 'waitingForExam',
  AppointmentStatus.cancelled: 'cancelled',
  AppointmentStatus.unknown: 'unknown',
};

const _$WaitingStatusEnumMap = {
  WaitingStatus.waiting: 'waiting',
  WaitingStatus.missed: 'missed',
  WaitingStatus.cancelled: 'cancelled',
  WaitingStatus.unknown: 'unknown',
};

const _$MicomPushStatusEnumMap = {
  MicomPushStatus.pending: 'pending',
  MicomPushStatus.sent: 'sent',
  MicomPushStatus.waitingPatient: 'waitingPatient',
  MicomPushStatus.failed: 'failed',
  MicomPushStatus.skippedCancelled: 'skippedCancelled',
  MicomPushStatus.unknown: 'unknown',
};
