// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DoctorModel _$DoctorModelFromJson(Map<String, dynamic> json) => _DoctorModel(
  id: (json['id'] as num).toInt(),
  fullName: json['fullName'] as String? ?? '',
  active: json['active'] as bool? ?? true,
  specialty: json['specialty'] == null
      ? null
      : SpecialtyModel.fromJson(json['specialty'] as Map<String, dynamic>),
  title: json['title'] as String?,
  avatarUrl: json['avatarUrl'] as String?,
);

Map<String, dynamic> _$DoctorModelToJson(_DoctorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'active': instance.active,
      'specialty': instance.specialty,
      'title': instance.title,
      'avatarUrl': instance.avatarUrl,
    };
