// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'family_link_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FamilyLinkModel {

 int get familyMemberId; String get patientName; int get facilityId; String get facilityCode; String? get facilityName; String? get micomPatientId; String? get contactPhone; String? get verifiedAt;@JsonKey(fromJson: _isTrue) bool get canViewResults;
/// Create a copy of FamilyLinkModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FamilyLinkModelCopyWith<FamilyLinkModel> get copyWith => _$FamilyLinkModelCopyWithImpl<FamilyLinkModel>(this as FamilyLinkModel, _$identity);

  /// Serializes this FamilyLinkModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FamilyLinkModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FamilyLinkModel&&(identical(other.familyMemberId, _this.familyMemberId) || other.familyMemberId == _this.familyMemberId)&&(identical(other.patientName, _this.patientName) || other.patientName == _this.patientName)&&(identical(other.facilityId, _this.facilityId) || other.facilityId == _this.facilityId)&&(identical(other.facilityCode, _this.facilityCode) || other.facilityCode == _this.facilityCode)&&(identical(other.facilityName, _this.facilityName) || other.facilityName == _this.facilityName)&&(identical(other.micomPatientId, _this.micomPatientId) || other.micomPatientId == _this.micomPatientId)&&(identical(other.contactPhone, _this.contactPhone) || other.contactPhone == _this.contactPhone)&&(identical(other.verifiedAt, _this.verifiedAt) || other.verifiedAt == _this.verifiedAt)&&(identical(other.canViewResults, _this.canViewResults) || other.canViewResults == _this.canViewResults));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FamilyLinkModel;
  return Object.hash(runtimeType,_this.familyMemberId,_this.patientName,_this.facilityId,_this.facilityCode,_this.facilityName,_this.micomPatientId,_this.contactPhone,_this.verifiedAt,_this.canViewResults);
}

@override
String toString() {
  final _this = this as FamilyLinkModel;
  return 'FamilyLinkModel(familyMemberId: ${_this.familyMemberId}, patientName: ${_this.patientName}, facilityId: ${_this.facilityId}, facilityCode: ${_this.facilityCode}, facilityName: ${_this.facilityName}, micomPatientId: ${_this.micomPatientId}, contactPhone: ${_this.contactPhone}, verifiedAt: ${_this.verifiedAt}, canViewResults: ${_this.canViewResults})';
}


}

/// @nodoc
abstract mixin class $FamilyLinkModelCopyWith<$Res>  {
  factory $FamilyLinkModelCopyWith(FamilyLinkModel value, $Res Function(FamilyLinkModel) _then) = _$FamilyLinkModelCopyWithImpl;
@useResult
$Res call({
 int familyMemberId, String patientName, int facilityId, String facilityCode, String? facilityName, String? micomPatientId, String? contactPhone, String? verifiedAt,@JsonKey(fromJson: _isTrue) bool canViewResults
});




}
/// @nodoc
class _$FamilyLinkModelCopyWithImpl<$Res>
    implements $FamilyLinkModelCopyWith<$Res> {
  _$FamilyLinkModelCopyWithImpl(this._self, this._then);

  final FamilyLinkModel _self;
  final $Res Function(FamilyLinkModel) _then;

/// Create a copy of FamilyLinkModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? familyMemberId = null,Object? patientName = null,Object? facilityId = null,Object? facilityCode = null,Object? facilityName = freezed,Object? micomPatientId = freezed,Object? contactPhone = freezed,Object? verifiedAt = freezed,Object? canViewResults = null,}) {
  return _then(FamilyLinkModel(
familyMemberId: null == familyMemberId ? _self.familyMemberId : familyMemberId // ignore: cast_nullable_to_non_nullable
as int,patientName: null == patientName ? _self.patientName : patientName // ignore: cast_nullable_to_non_nullable
as String,facilityId: null == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int,facilityCode: null == facilityCode ? _self.facilityCode : facilityCode // ignore: cast_nullable_to_non_nullable
as String,facilityName: freezed == facilityName ? _self.facilityName : facilityName // ignore: cast_nullable_to_non_nullable
as String?,micomPatientId: freezed == micomPatientId ? _self.micomPatientId : micomPatientId // ignore: cast_nullable_to_non_nullable
as String?,contactPhone: freezed == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String?,verifiedAt: freezed == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as String?,canViewResults: null == canViewResults ? _self.canViewResults : canViewResults // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FamilyLinkModel].
extension FamilyLinkModelPatterns on FamilyLinkModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FamilyLinkModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FamilyLinkModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FamilyLinkModel value)  $default,){
final _that = this;
switch (_that) {
case _FamilyLinkModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FamilyLinkModel value)?  $default,){
final _that = this;
switch (_that) {
case _FamilyLinkModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int familyMemberId,  String patientName,  int facilityId,  String facilityCode,  String? facilityName,  String? micomPatientId,  String? contactPhone,  String? verifiedAt, @JsonKey(fromJson: _isTrue)  bool canViewResults)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FamilyLinkModel() when $default != null:
return $default(_that.familyMemberId,_that.patientName,_that.facilityId,_that.facilityCode,_that.facilityName,_that.micomPatientId,_that.contactPhone,_that.verifiedAt,_that.canViewResults);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int familyMemberId,  String patientName,  int facilityId,  String facilityCode,  String? facilityName,  String? micomPatientId,  String? contactPhone,  String? verifiedAt, @JsonKey(fromJson: _isTrue)  bool canViewResults)  $default,) {final _that = this;
switch (_that) {
case _FamilyLinkModel():
return $default(_that.familyMemberId,_that.patientName,_that.facilityId,_that.facilityCode,_that.facilityName,_that.micomPatientId,_that.contactPhone,_that.verifiedAt,_that.canViewResults);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int familyMemberId,  String patientName,  int facilityId,  String facilityCode,  String? facilityName,  String? micomPatientId,  String? contactPhone,  String? verifiedAt, @JsonKey(fromJson: _isTrue)  bool canViewResults)?  $default,) {final _that = this;
switch (_that) {
case _FamilyLinkModel() when $default != null:
return $default(_that.familyMemberId,_that.patientName,_that.facilityId,_that.facilityCode,_that.facilityName,_that.micomPatientId,_that.contactPhone,_that.verifiedAt,_that.canViewResults);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FamilyLinkModel implements FamilyLinkModel {
  const _FamilyLinkModel({required this.familyMemberId, required this.patientName, required this.facilityId, required this.facilityCode, this.facilityName, this.micomPatientId, this.contactPhone, this.verifiedAt, @JsonKey(fromJson: _isTrue) this.canViewResults = false});
  factory _FamilyLinkModel.fromJson(Map<String, dynamic> json) => _$FamilyLinkModelFromJson(json);

@override final  int familyMemberId;
@override final  String patientName;
@override final  int facilityId;
@override final  String facilityCode;
@override final  String? facilityName;
@override final  String? micomPatientId;
@override final  String? contactPhone;
@override final  String? verifiedAt;
@override@JsonKey(fromJson: _isTrue) final  bool canViewResults;

/// Create a copy of FamilyLinkModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FamilyLinkModelCopyWith<_FamilyLinkModel> get copyWith => __$FamilyLinkModelCopyWithImpl<_FamilyLinkModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FamilyLinkModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FamilyLinkModel&&(identical(other.familyMemberId, familyMemberId) || other.familyMemberId == familyMemberId)&&(identical(other.patientName, patientName) || other.patientName == patientName)&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId)&&(identical(other.facilityCode, facilityCode) || other.facilityCode == facilityCode)&&(identical(other.facilityName, facilityName) || other.facilityName == facilityName)&&(identical(other.micomPatientId, micomPatientId) || other.micomPatientId == micomPatientId)&&(identical(other.contactPhone, contactPhone) || other.contactPhone == contactPhone)&&(identical(other.verifiedAt, verifiedAt) || other.verifiedAt == verifiedAt)&&(identical(other.canViewResults, canViewResults) || other.canViewResults == canViewResults));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,familyMemberId,patientName,facilityId,facilityCode,facilityName,micomPatientId,contactPhone,verifiedAt,canViewResults);
}

@override
String toString() {
    return 'FamilyLinkModel(familyMemberId: $familyMemberId, patientName: $patientName, facilityId: $facilityId, facilityCode: $facilityCode, facilityName: $facilityName, micomPatientId: $micomPatientId, contactPhone: $contactPhone, verifiedAt: $verifiedAt, canViewResults: $canViewResults)';
}


}

/// @nodoc
abstract mixin class _$FamilyLinkModelCopyWith<$Res> implements $FamilyLinkModelCopyWith<$Res> {
  factory _$FamilyLinkModelCopyWith(_FamilyLinkModel value, $Res Function(_FamilyLinkModel) _then) = __$FamilyLinkModelCopyWithImpl;
@override @useResult
$Res call({
 int familyMemberId, String patientName, int facilityId, String facilityCode, String? facilityName, String? micomPatientId, String? contactPhone, String? verifiedAt,@JsonKey(fromJson: _isTrue) bool canViewResults
});




}
/// @nodoc
class __$FamilyLinkModelCopyWithImpl<$Res>
    implements _$FamilyLinkModelCopyWith<$Res> {
  __$FamilyLinkModelCopyWithImpl(this._self, this._then);

  final _FamilyLinkModel _self;
  final $Res Function(_FamilyLinkModel) _then;

/// Create a copy of FamilyLinkModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? familyMemberId = null,Object? patientName = null,Object? facilityId = null,Object? facilityCode = null,Object? facilityName = freezed,Object? micomPatientId = freezed,Object? contactPhone = freezed,Object? verifiedAt = freezed,Object? canViewResults = null,}) {
  return _then(_FamilyLinkModel(
familyMemberId: null == familyMemberId ? _self.familyMemberId : familyMemberId // ignore: cast_nullable_to_non_nullable
as int,patientName: null == patientName ? _self.patientName : patientName // ignore: cast_nullable_to_non_nullable
as String,facilityId: null == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int,facilityCode: null == facilityCode ? _self.facilityCode : facilityCode // ignore: cast_nullable_to_non_nullable
as String,facilityName: freezed == facilityName ? _self.facilityName : facilityName // ignore: cast_nullable_to_non_nullable
as String?,micomPatientId: freezed == micomPatientId ? _self.micomPatientId : micomPatientId // ignore: cast_nullable_to_non_nullable
as String?,contactPhone: freezed == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String?,verifiedAt: freezed == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as String?,canViewResults: null == canViewResults ? _self.canViewResults : canViewResults // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
