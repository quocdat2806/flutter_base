// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'micom_candidate_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MicomCandidateModel {

/// PTNID, always at the appointment's facility.
 String get ptnid; String get fullName;/// `dd/MM/yyyy`; `01/01/yyyy` may mean only the year is known, so it is
/// kept as text.
 String? get dob;/// `MALE` | `FEMALE`; `null` when MICOM has something else.
 String? get gender; String? get phone; String? get address;/// `MULTIPLE_FULL_MATCH` | `PHONE_MATCH` | `NAME_DOB_MATCH`.
 String? get reason;
/// Create a copy of MicomCandidateModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MicomCandidateModelCopyWith<MicomCandidateModel> get copyWith => _$MicomCandidateModelCopyWithImpl<MicomCandidateModel>(this as MicomCandidateModel, _$identity);

  /// Serializes this MicomCandidateModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MicomCandidateModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MicomCandidateModel&&(identical(other.ptnid, _this.ptnid) || other.ptnid == _this.ptnid)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.dob, _this.dob) || other.dob == _this.dob)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MicomCandidateModel;
  return Object.hash(runtimeType,_this.ptnid,_this.fullName,_this.dob,_this.gender,_this.phone,_this.address,_this.reason);
}

@override
String toString() {
  final _this = this as MicomCandidateModel;
  return 'MicomCandidateModel(ptnid: ${_this.ptnid}, fullName: ${_this.fullName}, dob: ${_this.dob}, gender: ${_this.gender}, phone: ${_this.phone}, address: ${_this.address}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $MicomCandidateModelCopyWith<$Res>  {
  factory $MicomCandidateModelCopyWith(MicomCandidateModel value, $Res Function(MicomCandidateModel) _then) = _$MicomCandidateModelCopyWithImpl;
@useResult
$Res call({
 String ptnid, String fullName, String? dob, String? gender, String? phone, String? address, String? reason
});




}
/// @nodoc
class _$MicomCandidateModelCopyWithImpl<$Res>
    implements $MicomCandidateModelCopyWith<$Res> {
  _$MicomCandidateModelCopyWithImpl(this._self, this._then);

  final MicomCandidateModel _self;
  final $Res Function(MicomCandidateModel) _then;

/// Create a copy of MicomCandidateModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ptnid = null,Object? fullName = null,Object? dob = freezed,Object? gender = freezed,Object? phone = freezed,Object? address = freezed,Object? reason = freezed,}) {
  return _then(MicomCandidateModel(
ptnid: null == ptnid ? _self.ptnid : ptnid // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,dob: freezed == dob ? _self.dob : dob // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MicomCandidateModel].
extension MicomCandidateModelPatterns on MicomCandidateModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MicomCandidateModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MicomCandidateModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MicomCandidateModel value)  $default,){
final _that = this;
switch (_that) {
case _MicomCandidateModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MicomCandidateModel value)?  $default,){
final _that = this;
switch (_that) {
case _MicomCandidateModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ptnid,  String fullName,  String? dob,  String? gender,  String? phone,  String? address,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MicomCandidateModel() when $default != null:
return $default(_that.ptnid,_that.fullName,_that.dob,_that.gender,_that.phone,_that.address,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ptnid,  String fullName,  String? dob,  String? gender,  String? phone,  String? address,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _MicomCandidateModel():
return $default(_that.ptnid,_that.fullName,_that.dob,_that.gender,_that.phone,_that.address,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ptnid,  String fullName,  String? dob,  String? gender,  String? phone,  String? address,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _MicomCandidateModel() when $default != null:
return $default(_that.ptnid,_that.fullName,_that.dob,_that.gender,_that.phone,_that.address,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MicomCandidateModel implements MicomCandidateModel {
  const _MicomCandidateModel({required this.ptnid, this.fullName = '', this.dob, this.gender, this.phone, this.address, this.reason});
  factory _MicomCandidateModel.fromJson(Map<String, dynamic> json) => _$MicomCandidateModelFromJson(json);

/// PTNID, always at the appointment's facility.
@override final  String ptnid;
@override@JsonKey() final  String fullName;
/// `dd/MM/yyyy`; `01/01/yyyy` may mean only the year is known, so it is
/// kept as text.
@override final  String? dob;
/// `MALE` | `FEMALE`; `null` when MICOM has something else.
@override final  String? gender;
@override final  String? phone;
@override final  String? address;
/// `MULTIPLE_FULL_MATCH` | `PHONE_MATCH` | `NAME_DOB_MATCH`.
@override final  String? reason;

/// Create a copy of MicomCandidateModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MicomCandidateModelCopyWith<_MicomCandidateModel> get copyWith => __$MicomCandidateModelCopyWithImpl<_MicomCandidateModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MicomCandidateModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MicomCandidateModel&&(identical(other.ptnid, ptnid) || other.ptnid == ptnid)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.dob, dob) || other.dob == dob)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ptnid,fullName,dob,gender,phone,address,reason);
}

@override
String toString() {
    return 'MicomCandidateModel(ptnid: $ptnid, fullName: $fullName, dob: $dob, gender: $gender, phone: $phone, address: $address, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$MicomCandidateModelCopyWith<$Res> implements $MicomCandidateModelCopyWith<$Res> {
  factory _$MicomCandidateModelCopyWith(_MicomCandidateModel value, $Res Function(_MicomCandidateModel) _then) = __$MicomCandidateModelCopyWithImpl;
@override @useResult
$Res call({
 String ptnid, String fullName, String? dob, String? gender, String? phone, String? address, String? reason
});




}
/// @nodoc
class __$MicomCandidateModelCopyWithImpl<$Res>
    implements _$MicomCandidateModelCopyWith<$Res> {
  __$MicomCandidateModelCopyWithImpl(this._self, this._then);

  final _MicomCandidateModel _self;
  final $Res Function(_MicomCandidateModel) _then;

/// Create a copy of MicomCandidateModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ptnid = null,Object? fullName = null,Object? dob = freezed,Object? gender = freezed,Object? phone = freezed,Object? address = freezed,Object? reason = freezed,}) {
  return _then(_MicomCandidateModel(
ptnid: null == ptnid ? _self.ptnid : ptnid // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,dob: freezed == dob ? _self.dob : dob // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
