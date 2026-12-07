// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_option_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaffOptionModel _$StaffOptionModelFromJson(Map<String, dynamic> json) =>
    _StaffOptionModel(
      staffId: (json['staffId'] as num).toInt(),
      fullName: json['fullName'] as String? ?? '',
      role: json['role'] as String?,
      active: json['active'] == null
          ? true
          : const LenientBoolConverter().fromJson(json['active']),
    );

Map<String, dynamic> _$StaffOptionModelToJson(_StaffOptionModel instance) =>
    <String, dynamic>{
      'staffId': instance.staffId,
      'fullName': instance.fullName,
      'role': instance.role,
      'active': const LenientBoolConverter().toJson(instance.active),
    };
