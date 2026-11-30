// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CreateAppointmentRequestToJson(
  _CreateAppointmentRequest instance,
) => <String, dynamic>{
  'facilityId': instance.facilityId,
  'slotId': instance.slotId,
  'fullName': instance.fullName,
  'phone': instance.phone,
  'reason': instance.reason,
  'doctorId': ?instance.doctorId,
  'specialtyId': ?instance.specialtyId,
  'serviceId': ?instance.serviceId,
  'familyMemberId': ?instance.familyMemberId,
  'patientDob': _dmy(instance.patientDob),
  'patientGender': instance.patientGender,
};

Map<String, dynamic> _$DuplicateAppointmentCheckRequestToJson(
  _DuplicateAppointmentCheckRequest instance,
) => <String, dynamic>{
  'facilityId': instance.facilityId,
  'slotId': instance.slotId,
  'doctorId': instance.doctorId,
  'specialtyId': instance.specialtyId,
  'serviceId': instance.serviceId,
  'familyMemberId': instance.familyMemberId,
};
