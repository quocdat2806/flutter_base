// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: _idFromJson(json['id']),
  staffId: const LenientIntConverter().fromJson(json['staffId']),
  keycloakUserId: json['keycloakUserId'] as String?,
  username: json['username'] as String?,
  userType: json['userType'] as String?,
  role: json['role'] as String?,
  fullName: json['fullName'] as String? ?? '',
  phone: json['phone'] as String? ?? '',
  email: json['email'] as String? ?? '',
  avatar: json['avatar'] as String? ?? '',
  gender: json['gender'] as String? ?? '',
  status: json['status'] as String? ?? '',
  dob: const LenientDateTimeConverter().fromJson(json['dob']),
  createdAt: const LenientDateTimeConverter().fromJson(json['createdAt']),
  active: json['active'] as bool?,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'staffId': const LenientIntConverter().toJson(instance.staffId),
      'keycloakUserId': instance.keycloakUserId,
      'username': instance.username,
      'userType': instance.userType,
      'role': instance.role,
      'fullName': instance.fullName,
      'phone': instance.phone,
      'email': instance.email,
      'avatar': instance.avatar,
      'gender': instance.gender,
      'status': instance.status,
      'dob': const LenientDateTimeConverter().toJson(instance.dob),
      'createdAt': const LenientDateTimeConverter().toJson(instance.createdAt),
      'active': instance.active,
    };
