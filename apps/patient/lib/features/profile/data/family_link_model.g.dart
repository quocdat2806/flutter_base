// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'family_link_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FamilyLinkModel _$FamilyLinkModelFromJson(Map<String, dynamic> json) =>
    _FamilyLinkModel(
      familyMemberId: (json['familyMemberId'] as num).toInt(),
      patientName: json['patientName'] as String,
      facilityId: (json['facilityId'] as num).toInt(),
      facilityCode: json['facilityCode'] as String,
      facilityName: json['facilityName'] as String?,
      micomPatientId: json['micomPatientId'] as String?,
      contactPhone: json['contactPhone'] as String?,
      verifiedAt: json['verifiedAt'] as String?,
      canViewResults: json['canViewResults'] == null
          ? false
          : _isTrue(json['canViewResults']),
    );

Map<String, dynamic> _$FamilyLinkModelToJson(_FamilyLinkModel instance) =>
    <String, dynamic>{
      'familyMemberId': instance.familyMemberId,
      'patientName': instance.patientName,
      'facilityId': instance.facilityId,
      'facilityCode': instance.facilityCode,
      'facilityName': instance.facilityName,
      'micomPatientId': instance.micomPatientId,
      'contactPhone': instance.contactPhone,
      'verifiedAt': instance.verifiedAt,
      'canViewResults': instance.canViewResults,
    };
