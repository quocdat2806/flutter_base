// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment_requests.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateAppointmentRequest {

 int get facilityId; int get slotId;/// Name and phone of the person examined.
 String get fullName; String get phone;/// Required, ≤ 1000 chars.
 String get reason; int? get doctorId; int? get specialtyId; int? get serviceId;/// Family member id when booking for someone else; `null` for oneself.
 int? get familyMemberId;/// Date of birth and `MALE`|`FEMALE`|`OTHER` of the person examined
/// (required for the new apps); the backend keeps this snapshot for the
/// MICOM push.
@JsonKey(toJson: _dmy) DateTime get patientDob; String get patientGender;
/// Create a copy of CreateAppointmentRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateAppointmentRequestCopyWith<CreateAppointmentRequest> get copyWith => _$CreateAppointmentRequestCopyWithImpl<CreateAppointmentRequest>(this as CreateAppointmentRequest, _$identity);

  /// Serializes this CreateAppointmentRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateAppointmentRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateAppointmentRequest&&(identical(other.facilityId, _this.facilityId) || other.facilityId == _this.facilityId)&&(identical(other.slotId, _this.slotId) || other.slotId == _this.slotId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.doctorId, _this.doctorId) || other.doctorId == _this.doctorId)&&(identical(other.specialtyId, _this.specialtyId) || other.specialtyId == _this.specialtyId)&&(identical(other.serviceId, _this.serviceId) || other.serviceId == _this.serviceId)&&(identical(other.familyMemberId, _this.familyMemberId) || other.familyMemberId == _this.familyMemberId)&&(identical(other.patientDob, _this.patientDob) || other.patientDob == _this.patientDob)&&(identical(other.patientGender, _this.patientGender) || other.patientGender == _this.patientGender));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateAppointmentRequest;
  return Object.hash(runtimeType,_this.facilityId,_this.slotId,_this.fullName,_this.phone,_this.reason,_this.doctorId,_this.specialtyId,_this.serviceId,_this.familyMemberId,_this.patientDob,_this.patientGender);
}

@override
String toString() {
  final _this = this as CreateAppointmentRequest;
  return 'CreateAppointmentRequest(facilityId: ${_this.facilityId}, slotId: ${_this.slotId}, fullName: ${_this.fullName}, phone: ${_this.phone}, reason: ${_this.reason}, doctorId: ${_this.doctorId}, specialtyId: ${_this.specialtyId}, serviceId: ${_this.serviceId}, familyMemberId: ${_this.familyMemberId}, patientDob: ${_this.patientDob}, patientGender: ${_this.patientGender})';
}


}

/// @nodoc
abstract mixin class $CreateAppointmentRequestCopyWith<$Res>  {
  factory $CreateAppointmentRequestCopyWith(CreateAppointmentRequest value, $Res Function(CreateAppointmentRequest) _then) = _$CreateAppointmentRequestCopyWithImpl;
@useResult
$Res call({
 int facilityId, int slotId, String fullName, String phone, String reason, int? doctorId, int? specialtyId, int? serviceId, int? familyMemberId,@JsonKey(toJson: _dmy) DateTime patientDob, String patientGender
});




}
/// @nodoc
class _$CreateAppointmentRequestCopyWithImpl<$Res>
    implements $CreateAppointmentRequestCopyWith<$Res> {
  _$CreateAppointmentRequestCopyWithImpl(this._self, this._then);

  final CreateAppointmentRequest _self;
  final $Res Function(CreateAppointmentRequest) _then;

/// Create a copy of CreateAppointmentRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? facilityId = null,Object? slotId = null,Object? fullName = null,Object? phone = null,Object? reason = null,Object? doctorId = freezed,Object? specialtyId = freezed,Object? serviceId = freezed,Object? familyMemberId = freezed,Object? patientDob = null,Object? patientGender = null,}) {
  return _then(CreateAppointmentRequest(
facilityId: null == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int,slotId: null == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,doctorId: freezed == doctorId ? _self.doctorId : doctorId // ignore: cast_nullable_to_non_nullable
as int?,specialtyId: freezed == specialtyId ? _self.specialtyId : specialtyId // ignore: cast_nullable_to_non_nullable
as int?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as int?,familyMemberId: freezed == familyMemberId ? _self.familyMemberId : familyMemberId // ignore: cast_nullable_to_non_nullable
as int?,patientDob: null == patientDob ? _self.patientDob : patientDob // ignore: cast_nullable_to_non_nullable
as DateTime,patientGender: null == patientGender ? _self.patientGender : patientGender // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateAppointmentRequest].
extension CreateAppointmentRequestPatterns on CreateAppointmentRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateAppointmentRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateAppointmentRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateAppointmentRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateAppointmentRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateAppointmentRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateAppointmentRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int facilityId,  int slotId,  String fullName,  String phone,  String reason,  int? doctorId,  int? specialtyId,  int? serviceId,  int? familyMemberId, @JsonKey(toJson: _dmy)  DateTime patientDob,  String patientGender)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateAppointmentRequest() when $default != null:
return $default(_that.facilityId,_that.slotId,_that.fullName,_that.phone,_that.reason,_that.doctorId,_that.specialtyId,_that.serviceId,_that.familyMemberId,_that.patientDob,_that.patientGender);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int facilityId,  int slotId,  String fullName,  String phone,  String reason,  int? doctorId,  int? specialtyId,  int? serviceId,  int? familyMemberId, @JsonKey(toJson: _dmy)  DateTime patientDob,  String patientGender)  $default,) {final _that = this;
switch (_that) {
case _CreateAppointmentRequest():
return $default(_that.facilityId,_that.slotId,_that.fullName,_that.phone,_that.reason,_that.doctorId,_that.specialtyId,_that.serviceId,_that.familyMemberId,_that.patientDob,_that.patientGender);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int facilityId,  int slotId,  String fullName,  String phone,  String reason,  int? doctorId,  int? specialtyId,  int? serviceId,  int? familyMemberId, @JsonKey(toJson: _dmy)  DateTime patientDob,  String patientGender)?  $default,) {final _that = this;
switch (_that) {
case _CreateAppointmentRequest() when $default != null:
return $default(_that.facilityId,_that.slotId,_that.fullName,_that.phone,_that.reason,_that.doctorId,_that.specialtyId,_that.serviceId,_that.familyMemberId,_that.patientDob,_that.patientGender);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(createFactory: false, includeIfNull: false)
class _CreateAppointmentRequest implements CreateAppointmentRequest {
  const _CreateAppointmentRequest({required this.facilityId, required this.slotId, required this.fullName, required this.phone, required this.reason, this.doctorId, this.specialtyId, this.serviceId, this.familyMemberId, @JsonKey(toJson: _dmy) required this.patientDob, required this.patientGender});
  

@override final  int facilityId;
@override final  int slotId;
/// Name and phone of the person examined.
@override final  String fullName;
@override final  String phone;
/// Required, ≤ 1000 chars.
@override final  String reason;
@override final  int? doctorId;
@override final  int? specialtyId;
@override final  int? serviceId;
/// Family member id when booking for someone else; `null` for oneself.
@override final  int? familyMemberId;
/// Date of birth and `MALE`|`FEMALE`|`OTHER` of the person examined
/// (required for the new apps); the backend keeps this snapshot for the
/// MICOM push.
@override@JsonKey(toJson: _dmy) final  DateTime patientDob;
@override final  String patientGender;

/// Create a copy of CreateAppointmentRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateAppointmentRequestCopyWith<_CreateAppointmentRequest> get copyWith => __$CreateAppointmentRequestCopyWithImpl<_CreateAppointmentRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateAppointmentRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateAppointmentRequest&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId)&&(identical(other.slotId, slotId) || other.slotId == slotId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.doctorId, doctorId) || other.doctorId == doctorId)&&(identical(other.specialtyId, specialtyId) || other.specialtyId == specialtyId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.familyMemberId, familyMemberId) || other.familyMemberId == familyMemberId)&&(identical(other.patientDob, patientDob) || other.patientDob == patientDob)&&(identical(other.patientGender, patientGender) || other.patientGender == patientGender));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,facilityId,slotId,fullName,phone,reason,doctorId,specialtyId,serviceId,familyMemberId,patientDob,patientGender);
}

@override
String toString() {
    return 'CreateAppointmentRequest(facilityId: $facilityId, slotId: $slotId, fullName: $fullName, phone: $phone, reason: $reason, doctorId: $doctorId, specialtyId: $specialtyId, serviceId: $serviceId, familyMemberId: $familyMemberId, patientDob: $patientDob, patientGender: $patientGender)';
}


}

/// @nodoc
abstract mixin class _$CreateAppointmentRequestCopyWith<$Res> implements $CreateAppointmentRequestCopyWith<$Res> {
  factory _$CreateAppointmentRequestCopyWith(_CreateAppointmentRequest value, $Res Function(_CreateAppointmentRequest) _then) = __$CreateAppointmentRequestCopyWithImpl;
@override @useResult
$Res call({
 int facilityId, int slotId, String fullName, String phone, String reason, int? doctorId, int? specialtyId, int? serviceId, int? familyMemberId,@JsonKey(toJson: _dmy) DateTime patientDob, String patientGender
});




}
/// @nodoc
class __$CreateAppointmentRequestCopyWithImpl<$Res>
    implements _$CreateAppointmentRequestCopyWith<$Res> {
  __$CreateAppointmentRequestCopyWithImpl(this._self, this._then);

  final _CreateAppointmentRequest _self;
  final $Res Function(_CreateAppointmentRequest) _then;

/// Create a copy of CreateAppointmentRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? facilityId = null,Object? slotId = null,Object? fullName = null,Object? phone = null,Object? reason = null,Object? doctorId = freezed,Object? specialtyId = freezed,Object? serviceId = freezed,Object? familyMemberId = freezed,Object? patientDob = null,Object? patientGender = null,}) {
  return _then(_CreateAppointmentRequest(
facilityId: null == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int,slotId: null == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,doctorId: freezed == doctorId ? _self.doctorId : doctorId // ignore: cast_nullable_to_non_nullable
as int?,specialtyId: freezed == specialtyId ? _self.specialtyId : specialtyId // ignore: cast_nullable_to_non_nullable
as int?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as int?,familyMemberId: freezed == familyMemberId ? _self.familyMemberId : familyMemberId // ignore: cast_nullable_to_non_nullable
as int?,patientDob: null == patientDob ? _self.patientDob : patientDob // ignore: cast_nullable_to_non_nullable
as DateTime,patientGender: null == patientGender ? _self.patientGender : patientGender // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$DuplicateAppointmentCheckRequest {

 int get facilityId; int get slotId; int? get doctorId; int? get specialtyId; int? get serviceId; int? get familyMemberId;
/// Create a copy of DuplicateAppointmentCheckRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DuplicateAppointmentCheckRequestCopyWith<DuplicateAppointmentCheckRequest> get copyWith => _$DuplicateAppointmentCheckRequestCopyWithImpl<DuplicateAppointmentCheckRequest>(this as DuplicateAppointmentCheckRequest, _$identity);

  /// Serializes this DuplicateAppointmentCheckRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DuplicateAppointmentCheckRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DuplicateAppointmentCheckRequest&&(identical(other.facilityId, _this.facilityId) || other.facilityId == _this.facilityId)&&(identical(other.slotId, _this.slotId) || other.slotId == _this.slotId)&&(identical(other.doctorId, _this.doctorId) || other.doctorId == _this.doctorId)&&(identical(other.specialtyId, _this.specialtyId) || other.specialtyId == _this.specialtyId)&&(identical(other.serviceId, _this.serviceId) || other.serviceId == _this.serviceId)&&(identical(other.familyMemberId, _this.familyMemberId) || other.familyMemberId == _this.familyMemberId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DuplicateAppointmentCheckRequest;
  return Object.hash(runtimeType,_this.facilityId,_this.slotId,_this.doctorId,_this.specialtyId,_this.serviceId,_this.familyMemberId);
}

@override
String toString() {
  final _this = this as DuplicateAppointmentCheckRequest;
  return 'DuplicateAppointmentCheckRequest(facilityId: ${_this.facilityId}, slotId: ${_this.slotId}, doctorId: ${_this.doctorId}, specialtyId: ${_this.specialtyId}, serviceId: ${_this.serviceId}, familyMemberId: ${_this.familyMemberId})';
}


}

/// @nodoc
abstract mixin class $DuplicateAppointmentCheckRequestCopyWith<$Res>  {
  factory $DuplicateAppointmentCheckRequestCopyWith(DuplicateAppointmentCheckRequest value, $Res Function(DuplicateAppointmentCheckRequest) _then) = _$DuplicateAppointmentCheckRequestCopyWithImpl;
@useResult
$Res call({
 int facilityId, int slotId, int? doctorId, int? specialtyId, int? serviceId, int? familyMemberId
});




}
/// @nodoc
class _$DuplicateAppointmentCheckRequestCopyWithImpl<$Res>
    implements $DuplicateAppointmentCheckRequestCopyWith<$Res> {
  _$DuplicateAppointmentCheckRequestCopyWithImpl(this._self, this._then);

  final DuplicateAppointmentCheckRequest _self;
  final $Res Function(DuplicateAppointmentCheckRequest) _then;

/// Create a copy of DuplicateAppointmentCheckRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? facilityId = null,Object? slotId = null,Object? doctorId = freezed,Object? specialtyId = freezed,Object? serviceId = freezed,Object? familyMemberId = freezed,}) {
  return _then(DuplicateAppointmentCheckRequest(
facilityId: null == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int,slotId: null == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as int,doctorId: freezed == doctorId ? _self.doctorId : doctorId // ignore: cast_nullable_to_non_nullable
as int?,specialtyId: freezed == specialtyId ? _self.specialtyId : specialtyId // ignore: cast_nullable_to_non_nullable
as int?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as int?,familyMemberId: freezed == familyMemberId ? _self.familyMemberId : familyMemberId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DuplicateAppointmentCheckRequest].
extension DuplicateAppointmentCheckRequestPatterns on DuplicateAppointmentCheckRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DuplicateAppointmentCheckRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DuplicateAppointmentCheckRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DuplicateAppointmentCheckRequest value)  $default,){
final _that = this;
switch (_that) {
case _DuplicateAppointmentCheckRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DuplicateAppointmentCheckRequest value)?  $default,){
final _that = this;
switch (_that) {
case _DuplicateAppointmentCheckRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int facilityId,  int slotId,  int? doctorId,  int? specialtyId,  int? serviceId,  int? familyMemberId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DuplicateAppointmentCheckRequest() when $default != null:
return $default(_that.facilityId,_that.slotId,_that.doctorId,_that.specialtyId,_that.serviceId,_that.familyMemberId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int facilityId,  int slotId,  int? doctorId,  int? specialtyId,  int? serviceId,  int? familyMemberId)  $default,) {final _that = this;
switch (_that) {
case _DuplicateAppointmentCheckRequest():
return $default(_that.facilityId,_that.slotId,_that.doctorId,_that.specialtyId,_that.serviceId,_that.familyMemberId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int facilityId,  int slotId,  int? doctorId,  int? specialtyId,  int? serviceId,  int? familyMemberId)?  $default,) {final _that = this;
switch (_that) {
case _DuplicateAppointmentCheckRequest() when $default != null:
return $default(_that.facilityId,_that.slotId,_that.doctorId,_that.specialtyId,_that.serviceId,_that.familyMemberId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(createFactory: false)
class _DuplicateAppointmentCheckRequest implements DuplicateAppointmentCheckRequest {
  const _DuplicateAppointmentCheckRequest({required this.facilityId, required this.slotId, this.doctorId, this.specialtyId, this.serviceId, this.familyMemberId});
  

@override final  int facilityId;
@override final  int slotId;
@override final  int? doctorId;
@override final  int? specialtyId;
@override final  int? serviceId;
@override final  int? familyMemberId;

/// Create a copy of DuplicateAppointmentCheckRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DuplicateAppointmentCheckRequestCopyWith<_DuplicateAppointmentCheckRequest> get copyWith => __$DuplicateAppointmentCheckRequestCopyWithImpl<_DuplicateAppointmentCheckRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DuplicateAppointmentCheckRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DuplicateAppointmentCheckRequest&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId)&&(identical(other.slotId, slotId) || other.slotId == slotId)&&(identical(other.doctorId, doctorId) || other.doctorId == doctorId)&&(identical(other.specialtyId, specialtyId) || other.specialtyId == specialtyId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.familyMemberId, familyMemberId) || other.familyMemberId == familyMemberId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,facilityId,slotId,doctorId,specialtyId,serviceId,familyMemberId);
}

@override
String toString() {
    return 'DuplicateAppointmentCheckRequest(facilityId: $facilityId, slotId: $slotId, doctorId: $doctorId, specialtyId: $specialtyId, serviceId: $serviceId, familyMemberId: $familyMemberId)';
}


}

/// @nodoc
abstract mixin class _$DuplicateAppointmentCheckRequestCopyWith<$Res> implements $DuplicateAppointmentCheckRequestCopyWith<$Res> {
  factory _$DuplicateAppointmentCheckRequestCopyWith(_DuplicateAppointmentCheckRequest value, $Res Function(_DuplicateAppointmentCheckRequest) _then) = __$DuplicateAppointmentCheckRequestCopyWithImpl;
@override @useResult
$Res call({
 int facilityId, int slotId, int? doctorId, int? specialtyId, int? serviceId, int? familyMemberId
});




}
/// @nodoc
class __$DuplicateAppointmentCheckRequestCopyWithImpl<$Res>
    implements _$DuplicateAppointmentCheckRequestCopyWith<$Res> {
  __$DuplicateAppointmentCheckRequestCopyWithImpl(this._self, this._then);

  final _DuplicateAppointmentCheckRequest _self;
  final $Res Function(_DuplicateAppointmentCheckRequest) _then;

/// Create a copy of DuplicateAppointmentCheckRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? facilityId = null,Object? slotId = null,Object? doctorId = freezed,Object? specialtyId = freezed,Object? serviceId = freezed,Object? familyMemberId = freezed,}) {
  return _then(_DuplicateAppointmentCheckRequest(
facilityId: null == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int,slotId: null == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as int,doctorId: freezed == doctorId ? _self.doctorId : doctorId // ignore: cast_nullable_to_non_nullable
as int?,specialtyId: freezed == specialtyId ? _self.specialtyId : specialtyId // ignore: cast_nullable_to_non_nullable
as int?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as int?,familyMemberId: freezed == familyMemberId ? _self.familyMemberId : familyMemberId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
