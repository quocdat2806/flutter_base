// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {

/// Backend id as a string, whether it arrives as `7` or `"7"`.
@JsonKey(fromJson: _idFromJson) String? get id;/// Staff id when the account is a CSKH/staff account.
@LenientIntConverter() int? get staffId; String? get keycloakUserId; String? get username; String? get userType; String? get role; String get fullName; String get phone; String get email; String get avatar; String get gender; String get status;@LenientDateTimeConverter() DateTime? get dob;@LenientDateTimeConverter() DateTime? get createdAt; bool? get active;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&(identical(other.keycloakUserId, _this.keycloakUserId) || other.keycloakUserId == _this.keycloakUserId)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.userType, _this.userType) || other.userType == _this.userType)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.avatar, _this.avatar) || other.avatar == _this.avatar)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.dob, _this.dob) || other.dob == _this.dob)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserModel;
  return Object.hash(runtimeType,_this.id,_this.staffId,_this.keycloakUserId,_this.username,_this.userType,_this.role,_this.fullName,_this.phone,_this.email,_this.avatar,_this.gender,_this.status,_this.dob,_this.createdAt,_this.active);
}

@override
String toString() {
  final _this = this as UserModel;
  return 'UserModel(id: ${_this.id}, staffId: ${_this.staffId}, keycloakUserId: ${_this.keycloakUserId}, username: ${_this.username}, userType: ${_this.userType}, role: ${_this.role}, fullName: ${_this.fullName}, phone: ${_this.phone}, email: ${_this.email}, avatar: ${_this.avatar}, gender: ${_this.gender}, status: ${_this.status}, dob: ${_this.dob}, createdAt: ${_this.createdAt}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _idFromJson) String? id,@LenientIntConverter() int? staffId, String? keycloakUserId, String? username, String? userType, String? role, String fullName, String phone, String email, String avatar, String gender, String status,@LenientDateTimeConverter() DateTime? dob,@LenientDateTimeConverter() DateTime? createdAt, bool? active
});




}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? staffId = freezed,Object? keycloakUserId = freezed,Object? username = freezed,Object? userType = freezed,Object? role = freezed,Object? fullName = null,Object? phone = null,Object? email = null,Object? avatar = null,Object? gender = null,Object? status = null,Object? dob = freezed,Object? createdAt = freezed,Object? active = freezed,}) {
  return _then(UserModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,keycloakUserId: freezed == keycloakUserId ? _self.keycloakUserId : keycloakUserId // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,userType: freezed == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dob: freezed == dob ? _self.dob : dob // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _idFromJson)  String? id, @LenientIntConverter()  int? staffId,  String? keycloakUserId,  String? username,  String? userType,  String? role,  String fullName,  String phone,  String email,  String avatar,  String gender,  String status, @LenientDateTimeConverter()  DateTime? dob, @LenientDateTimeConverter()  DateTime? createdAt,  bool? active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.staffId,_that.keycloakUserId,_that.username,_that.userType,_that.role,_that.fullName,_that.phone,_that.email,_that.avatar,_that.gender,_that.status,_that.dob,_that.createdAt,_that.active);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _idFromJson)  String? id, @LenientIntConverter()  int? staffId,  String? keycloakUserId,  String? username,  String? userType,  String? role,  String fullName,  String phone,  String email,  String avatar,  String gender,  String status, @LenientDateTimeConverter()  DateTime? dob, @LenientDateTimeConverter()  DateTime? createdAt,  bool? active)  $default,) {final _that = this;
switch (_that) {
case _UserModel():
return $default(_that.id,_that.staffId,_that.keycloakUserId,_that.username,_that.userType,_that.role,_that.fullName,_that.phone,_that.email,_that.avatar,_that.gender,_that.status,_that.dob,_that.createdAt,_that.active);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _idFromJson)  String? id, @LenientIntConverter()  int? staffId,  String? keycloakUserId,  String? username,  String? userType,  String? role,  String fullName,  String phone,  String email,  String avatar,  String gender,  String status, @LenientDateTimeConverter()  DateTime? dob, @LenientDateTimeConverter()  DateTime? createdAt,  bool? active)?  $default,) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.staffId,_that.keycloakUserId,_that.username,_that.userType,_that.role,_that.fullName,_that.phone,_that.email,_that.avatar,_that.gender,_that.status,_that.dob,_that.createdAt,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel implements UserModel {
  const _UserModel({@JsonKey(fromJson: _idFromJson) this.id, @LenientIntConverter() this.staffId, this.keycloakUserId, this.username, this.userType, this.role, this.fullName = '', this.phone = '', this.email = '', this.avatar = '', this.gender = '', this.status = '', @LenientDateTimeConverter() this.dob, @LenientDateTimeConverter() this.createdAt, this.active});
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

/// Backend id as a string, whether it arrives as `7` or `"7"`.
@override@JsonKey(fromJson: _idFromJson) final  String? id;
/// Staff id when the account is a CSKH/staff account.
@override@LenientIntConverter() final  int? staffId;
@override final  String? keycloakUserId;
@override final  String? username;
@override final  String? userType;
@override final  String? role;
@override@JsonKey() final  String fullName;
@override@JsonKey() final  String phone;
@override@JsonKey() final  String email;
@override@JsonKey() final  String avatar;
@override@JsonKey() final  String gender;
@override@JsonKey() final  String status;
@override@LenientDateTimeConverter() final  DateTime? dob;
@override@LenientDateTimeConverter() final  DateTime? createdAt;
@override final  bool? active;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.staffId, staffId) || other.staffId == staffId)&&(identical(other.keycloakUserId, keycloakUserId) || other.keycloakUserId == keycloakUserId)&&(identical(other.username, username) || other.username == username)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.role, role) || other.role == role)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.status, status) || other.status == status)&&(identical(other.dob, dob) || other.dob == dob)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,staffId,keycloakUserId,username,userType,role,fullName,phone,email,avatar,gender,status,dob,createdAt,active);
}

@override
String toString() {
    return 'UserModel(id: $id, staffId: $staffId, keycloakUserId: $keycloakUserId, username: $username, userType: $userType, role: $role, fullName: $fullName, phone: $phone, email: $email, avatar: $avatar, gender: $gender, status: $status, dob: $dob, createdAt: $createdAt, active: $active)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _idFromJson) String? id,@LenientIntConverter() int? staffId, String? keycloakUserId, String? username, String? userType, String? role, String fullName, String phone, String email, String avatar, String gender, String status,@LenientDateTimeConverter() DateTime? dob,@LenientDateTimeConverter() DateTime? createdAt, bool? active
});




}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? staffId = freezed,Object? keycloakUserId = freezed,Object? username = freezed,Object? userType = freezed,Object? role = freezed,Object? fullName = null,Object? phone = null,Object? email = null,Object? avatar = null,Object? gender = null,Object? status = null,Object? dob = freezed,Object? createdAt = freezed,Object? active = freezed,}) {
  return _then(_UserModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,keycloakUserId: freezed == keycloakUserId ? _self.keycloakUserId : keycloakUserId // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,userType: freezed == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dob: freezed == dob ? _self.dob : dob // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
