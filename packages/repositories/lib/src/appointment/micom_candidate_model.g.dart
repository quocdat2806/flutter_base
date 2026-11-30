// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'micom_candidate_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MicomCandidateModel _$MicomCandidateModelFromJson(Map<String, dynamic> json) =>
    _MicomCandidateModel(
      ptnid: json['ptnid'] as String,
      fullName: json['fullName'] as String? ?? '',
      dob: json['dob'] as String?,
      gender: json['gender'] as String?,
      phone: json['phone'] as String?,
      address: json['address'] as String?,
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$MicomCandidateModelToJson(
  _MicomCandidateModel instance,
) => <String, dynamic>{
  'ptnid': instance.ptnid,
  'fullName': instance.fullName,
  'dob': instance.dob,
  'gender': instance.gender,
  'phone': instance.phone,
  'address': instance.address,
  'reason': instance.reason,
};
