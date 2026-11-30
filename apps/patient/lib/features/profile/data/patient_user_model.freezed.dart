// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'patient_user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PatientUserModel {

 UserModel get user; Object? get patientId; String get cccd; bool get isLinked; List<int> get linkedFacilities; List<FacilityLinkModel> get facilityLinks; List<FamilyLinkModel> get familyFacilityLinks;/// `true` ⇒ chưa đồng ý bản Chính sách bảo vệ dữ liệu cá nhân hiện hành
/// (06 §10.4): app đưa vào màn `/consent`. `null` / `false` ⇒ không chặn.
 bool? get consentRequired;
/// Create a copy of PatientUserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PatientUserModelCopyWith<PatientUserModel> get copyWith => _$PatientUserModelCopyWithImpl<PatientUserModel>(this as PatientUserModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PatientUserModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PatientUserModel&&(identical(other.user, _this.user) || other.user == _this.user)&&const DeepCollectionEquality().equals(other.patientId, _this.patientId)&&(identical(other.cccd, _this.cccd) || other.cccd == _this.cccd)&&(identical(other.isLinked, _this.isLinked) || other.isLinked == _this.isLinked)&&const DeepCollectionEquality().equals(other.linkedFacilities, _this.linkedFacilities)&&const DeepCollectionEquality().equals(other.facilityLinks, _this.facilityLinks)&&const DeepCollectionEquality().equals(other.familyFacilityLinks, _this.familyFacilityLinks)&&(identical(other.consentRequired, _this.consentRequired) || other.consentRequired == _this.consentRequired));
}


@override
int get hashCode {
  final _this = this as PatientUserModel;
  return Object.hash(runtimeType,_this.user,const DeepCollectionEquality().hash(_this.patientId),_this.cccd,_this.isLinked,const DeepCollectionEquality().hash(_this.linkedFacilities),const DeepCollectionEquality().hash(_this.facilityLinks),const DeepCollectionEquality().hash(_this.familyFacilityLinks),_this.consentRequired);
}

@override
String toString() {
  final _this = this as PatientUserModel;
  return 'PatientUserModel(user: ${_this.user}, patientId: ${_this.patientId}, cccd: ${_this.cccd}, isLinked: ${_this.isLinked}, linkedFacilities: ${_this.linkedFacilities}, facilityLinks: ${_this.facilityLinks}, familyFacilityLinks: ${_this.familyFacilityLinks}, consentRequired: ${_this.consentRequired})';
}


}

/// @nodoc
abstract mixin class $PatientUserModelCopyWith<$Res>  {
  factory $PatientUserModelCopyWith(PatientUserModel value, $Res Function(PatientUserModel) _then) = _$PatientUserModelCopyWithImpl;
@useResult
$Res call({
 UserModel user, Object? patientId, String cccd, bool isLinked, List<int> linkedFacilities, List<FacilityLinkModel> facilityLinks, List<FamilyLinkModel> familyFacilityLinks, bool? consentRequired
});


$UserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$PatientUserModelCopyWithImpl<$Res>
    implements $PatientUserModelCopyWith<$Res> {
  _$PatientUserModelCopyWithImpl(this._self, this._then);

  final PatientUserModel _self;
  final $Res Function(PatientUserModel) _then;

/// Create a copy of PatientUserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? patientId = freezed,Object? cccd = null,Object? isLinked = null,Object? linkedFacilities = null,Object? facilityLinks = null,Object? familyFacilityLinks = null,Object? consentRequired = freezed,}) {
  return _then(PatientUserModel(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,patientId: freezed == patientId ? _self.patientId : patientId ,cccd: null == cccd ? _self.cccd : cccd // ignore: cast_nullable_to_non_nullable
as String,isLinked: null == isLinked ? _self.isLinked : isLinked // ignore: cast_nullable_to_non_nullable
as bool,linkedFacilities: null == linkedFacilities ? _self.linkedFacilities : linkedFacilities // ignore: cast_nullable_to_non_nullable
as List<int>,facilityLinks: null == facilityLinks ? _self.facilityLinks : facilityLinks // ignore: cast_nullable_to_non_nullable
as List<FacilityLinkModel>,familyFacilityLinks: null == familyFacilityLinks ? _self.familyFacilityLinks : familyFacilityLinks // ignore: cast_nullable_to_non_nullable
as List<FamilyLinkModel>,consentRequired: freezed == consentRequired ? _self.consentRequired : consentRequired // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of PatientUserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [PatientUserModel].
extension PatientUserModelPatterns on PatientUserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PatientUserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PatientUserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PatientUserModel value)  $default,){
final _that = this;
switch (_that) {
case _PatientUserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PatientUserModel value)?  $default,){
final _that = this;
switch (_that) {
case _PatientUserModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserModel user,  Object? patientId,  String cccd,  bool isLinked,  List<int> linkedFacilities,  List<FacilityLinkModel> facilityLinks,  List<FamilyLinkModel> familyFacilityLinks,  bool? consentRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PatientUserModel() when $default != null:
return $default(_that.user,_that.patientId,_that.cccd,_that.isLinked,_that.linkedFacilities,_that.facilityLinks,_that.familyFacilityLinks,_that.consentRequired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserModel user,  Object? patientId,  String cccd,  bool isLinked,  List<int> linkedFacilities,  List<FacilityLinkModel> facilityLinks,  List<FamilyLinkModel> familyFacilityLinks,  bool? consentRequired)  $default,) {final _that = this;
switch (_that) {
case _PatientUserModel():
return $default(_that.user,_that.patientId,_that.cccd,_that.isLinked,_that.linkedFacilities,_that.facilityLinks,_that.familyFacilityLinks,_that.consentRequired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserModel user,  Object? patientId,  String cccd,  bool isLinked,  List<int> linkedFacilities,  List<FacilityLinkModel> facilityLinks,  List<FamilyLinkModel> familyFacilityLinks,  bool? consentRequired)?  $default,) {final _that = this;
switch (_that) {
case _PatientUserModel() when $default != null:
return $default(_that.user,_that.patientId,_that.cccd,_that.isLinked,_that.linkedFacilities,_that.facilityLinks,_that.familyFacilityLinks,_that.consentRequired);case _:
  return null;

}
}

}

/// @nodoc


class _PatientUserModel extends PatientUserModel {
  const _PatientUserModel({required this.user, this.patientId, this.cccd = '', this.isLinked = false,  List<int> linkedFacilities = const [],  List<FacilityLinkModel> facilityLinks = const [],  List<FamilyLinkModel> familyFacilityLinks = const [], this.consentRequired}): _linkedFacilities = linkedFacilities,_facilityLinks = facilityLinks,_familyFacilityLinks = familyFacilityLinks,super._();
  

@override final  UserModel user;
@override final  Object? patientId;
@override@JsonKey() final  String cccd;
@override@JsonKey() final  bool isLinked;
 final  List<int> _linkedFacilities;
@override@JsonKey() List<int> get linkedFacilities {
  if (_linkedFacilities is EqualUnmodifiableListView) return _linkedFacilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_linkedFacilities);
}

 final  List<FacilityLinkModel> _facilityLinks;
@override@JsonKey() List<FacilityLinkModel> get facilityLinks {
  if (_facilityLinks is EqualUnmodifiableListView) return _facilityLinks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_facilityLinks);
}

 final  List<FamilyLinkModel> _familyFacilityLinks;
@override@JsonKey() List<FamilyLinkModel> get familyFacilityLinks {
  if (_familyFacilityLinks is EqualUnmodifiableListView) return _familyFacilityLinks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_familyFacilityLinks);
}

/// `true` ⇒ chưa đồng ý bản Chính sách bảo vệ dữ liệu cá nhân hiện hành
/// (06 §10.4): app đưa vào màn `/consent`. `null` / `false` ⇒ không chặn.
@override final  bool? consentRequired;

/// Create a copy of PatientUserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PatientUserModelCopyWith<_PatientUserModel> get copyWith => __$PatientUserModelCopyWithImpl<_PatientUserModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PatientUserModel&&(identical(other.user, user) || other.user == user)&&const DeepCollectionEquality().equals(other.patientId, patientId)&&(identical(other.cccd, cccd) || other.cccd == cccd)&&(identical(other.isLinked, isLinked) || other.isLinked == isLinked)&&const DeepCollectionEquality().equals(other.linkedFacilities, _linkedFacilities)&&const DeepCollectionEquality().equals(other.facilityLinks, _facilityLinks)&&const DeepCollectionEquality().equals(other.familyFacilityLinks, _familyFacilityLinks)&&(identical(other.consentRequired, consentRequired) || other.consentRequired == consentRequired));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user,const DeepCollectionEquality().hash(patientId),cccd,isLinked,const DeepCollectionEquality().hash(_linkedFacilities),const DeepCollectionEquality().hash(_facilityLinks),const DeepCollectionEquality().hash(_familyFacilityLinks),consentRequired);
}

@override
String toString() {
    return 'PatientUserModel(user: $user, patientId: $patientId, cccd: $cccd, isLinked: $isLinked, linkedFacilities: $linkedFacilities, facilityLinks: $facilityLinks, familyFacilityLinks: $familyFacilityLinks, consentRequired: $consentRequired)';
}


}

/// @nodoc
abstract mixin class _$PatientUserModelCopyWith<$Res> implements $PatientUserModelCopyWith<$Res> {
  factory _$PatientUserModelCopyWith(_PatientUserModel value, $Res Function(_PatientUserModel) _then) = __$PatientUserModelCopyWithImpl;
@override @useResult
$Res call({
 UserModel user, Object? patientId, String cccd, bool isLinked, List<int> linkedFacilities, List<FacilityLinkModel> facilityLinks, List<FamilyLinkModel> familyFacilityLinks, bool? consentRequired
});


@override $UserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$PatientUserModelCopyWithImpl<$Res>
    implements _$PatientUserModelCopyWith<$Res> {
  __$PatientUserModelCopyWithImpl(this._self, this._then);

  final _PatientUserModel _self;
  final $Res Function(_PatientUserModel) _then;

/// Create a copy of PatientUserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? patientId = freezed,Object? cccd = null,Object? isLinked = null,Object? linkedFacilities = null,Object? facilityLinks = null,Object? familyFacilityLinks = null,Object? consentRequired = freezed,}) {
  return _then(_PatientUserModel(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,patientId: freezed == patientId ? _self.patientId : patientId ,cccd: null == cccd ? _self.cccd : cccd // ignore: cast_nullable_to_non_nullable
as String,isLinked: null == isLinked ? _self.isLinked : isLinked // ignore: cast_nullable_to_non_nullable
as bool,linkedFacilities: null == linkedFacilities ? _self._linkedFacilities : linkedFacilities // ignore: cast_nullable_to_non_nullable
as List<int>,facilityLinks: null == facilityLinks ? _self._facilityLinks : facilityLinks // ignore: cast_nullable_to_non_nullable
as List<FacilityLinkModel>,familyFacilityLinks: null == familyFacilityLinks ? _self._familyFacilityLinks : familyFacilityLinks // ignore: cast_nullable_to_non_nullable
as List<FamilyLinkModel>,consentRequired: freezed == consentRequired ? _self.consentRequired : consentRequired // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of PatientUserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
