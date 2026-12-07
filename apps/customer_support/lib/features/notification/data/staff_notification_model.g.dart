// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaffNotificationModel _$StaffNotificationModelFromJson(
  Map<String, dynamic> json,
) => _StaffNotificationModel(
  id: (json['id'] as num?)?.toInt() ?? 0,
  facilityId: (json['facilityId'] as num?)?.toInt(),
  appointmentId: (json['appointmentId'] as num?)?.toInt(),
  type: json['type'] as String?,
  message: json['message'] as String? ?? '',
  patientName: json['patientName'] as String?,
  patientPhone: json['patientPhone'] as String?,
  appointmentCode: json['appointmentCode'] as String?,
  appointmentDate: json['appointmentDate'] as String?,
  startTime: json['startTime'] as String?,
  endTime: json['endTime'] as String?,
  read: json['read'] == null ? false : _parseBool(json['read']),
  createdAt: json['createdAt'] as String?,
  micomPtnid: json['micomPtnid'] as String?,
  overCapacity: json['overCapacity'] == null
      ? false
      : _parseBool(json['overCapacity']),
  micomRelid: json['micomRelid'] as String?,
  chatConversationId: (json['chatConversationId'] as num?)?.toInt(),
);

Map<String, dynamic> _$StaffNotificationModelToJson(
  _StaffNotificationModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'facilityId': instance.facilityId,
  'appointmentId': instance.appointmentId,
  'type': instance.type,
  'message': instance.message,
  'patientName': instance.patientName,
  'patientPhone': instance.patientPhone,
  'appointmentCode': instance.appointmentCode,
  'appointmentDate': instance.appointmentDate,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'read': instance.read,
  'createdAt': instance.createdAt,
  'micomPtnid': instance.micomPtnid,
  'overCapacity': instance.overCapacity,
  'micomRelid': instance.micomRelid,
  'chatConversationId': instance.chatConversationId,
};
