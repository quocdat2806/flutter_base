// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'facility_link_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FacilityLinkModel _$FacilityLinkModelFromJson(Map<String, dynamic> json) =>
    _FacilityLinkModel(
      facilityId: (json['facilityId'] as num?)?.toInt(),
      facilityCode: json['facilityCode'] as String?,
      facilityName: json['facilityName'] as String? ?? '',
      micomPatientId: json['micomPatientId'] as String?,
      linkedBy: json['linkedBy'] as String?,
      linkedAt: json['linkedAt'] as String?,
      isPrimary: json['isPrimary'] == null
          ? false
          : _parseBool(json['isPrimary']),
      canViewResults: json['canViewResults'] == null
          ? false
          : _parseBool(json['canViewResults']),
      verifiedBy: json['verifiedBy'] as String?,
      verifiedAt: json['verifiedAt'] as String?,
      contactPhone: json['contactPhone'] as String?,
    );

Map<String, dynamic> _$FacilityLinkModelToJson(_FacilityLinkModel instance) =>
    <String, dynamic>{
      'facilityId': instance.facilityId,
      'facilityCode': instance.facilityCode,
      'facilityName': instance.facilityName,
      'micomPatientId': instance.micomPatientId,
      'linkedBy': instance.linkedBy,
      'linkedAt': instance.linkedAt,
      'isPrimary': instance.isPrimary,
      'canViewResults': instance.canViewResults,
      'verifiedBy': instance.verifiedBy,
      'verifiedAt': instance.verifiedAt,
      'contactPhone': instance.contactPhone,
    };
