// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'facility_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FacilityModel _$FacilityModelFromJson(Map<String, dynamic> json) =>
    _FacilityModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      address: json['address'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      active: json['active'] as bool? ?? true,
      imageUrl: json['imageUrl'] as String? ?? '',
      code: json['code'] as String?,
      shortName: json['shortName'] as String?,
      location: json['location'] as String?,
      linkAvailable: json['linkAvailable'] as bool?,
      linkUnavailableReason: json['linkUnavailableReason'] as String?,
    );

Map<String, dynamic> _$FacilityModelToJson(_FacilityModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'phone': instance.phone,
      'active': instance.active,
      'imageUrl': instance.imageUrl,
      'code': instance.code,
      'shortName': instance.shortName,
      'location': instance.location,
      'linkAvailable': instance.linkAvailable,
      'linkUnavailableReason': instance.linkUnavailableReason,
    };
