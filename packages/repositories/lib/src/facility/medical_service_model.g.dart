// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medical_service_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MedicalServiceModel _$MedicalServiceModelFromJson(Map<String, dynamic> json) =>
    _MedicalServiceModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      price: json['price'] as num? ?? 0,
      durationMinutes: (json['durationMinutes'] as num?)?.toInt() ?? 0,
      specialty: json['specialty'] == null
          ? null
          : SpecialtyModel.fromJson(json['specialty'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MedicalServiceModelToJson(
  _MedicalServiceModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price,
  'durationMinutes': instance.durationMinutes,
  'specialty': instance.specialty,
};
