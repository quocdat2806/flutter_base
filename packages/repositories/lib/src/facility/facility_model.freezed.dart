// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'facility_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FacilityModel {

 int get id; String get name; String get address; String get phone; bool get active; String get imageUrl;/// MICOM facility code (`S006`…), value of `X-Facility-Code`.
 String? get code;/// Short name (`LTN`…).
 String? get shortName;/// Google Maps link of the facility.
 String? get location; bool? get linkAvailable; String? get linkUnavailableReason;
/// Create a copy of FacilityModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FacilityModelCopyWith<FacilityModel> get copyWith => _$FacilityModelCopyWithImpl<FacilityModel>(this as FacilityModel, _$identity);

  /// Serializes this FacilityModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FacilityModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FacilityModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.shortName, _this.shortName) || other.shortName == _this.shortName)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.linkAvailable, _this.linkAvailable) || other.linkAvailable == _this.linkAvailable)&&(identical(other.linkUnavailableReason, _this.linkUnavailableReason) || other.linkUnavailableReason == _this.linkUnavailableReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FacilityModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.address,_this.phone,_this.active,_this.imageUrl,_this.code,_this.shortName,_this.location,_this.linkAvailable,_this.linkUnavailableReason);
}

@override
String toString() {
  final _this = this as FacilityModel;
  return 'FacilityModel(id: ${_this.id}, name: ${_this.name}, address: ${_this.address}, phone: ${_this.phone}, active: ${_this.active}, imageUrl: ${_this.imageUrl}, code: ${_this.code}, shortName: ${_this.shortName}, location: ${_this.location}, linkAvailable: ${_this.linkAvailable}, linkUnavailableReason: ${_this.linkUnavailableReason})';
}


}

/// @nodoc
abstract mixin class $FacilityModelCopyWith<$Res>  {
  factory $FacilityModelCopyWith(FacilityModel value, $Res Function(FacilityModel) _then) = _$FacilityModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, String address, String phone, bool active, String imageUrl, String? code, String? shortName, String? location, bool? linkAvailable, String? linkUnavailableReason
});




}
/// @nodoc
class _$FacilityModelCopyWithImpl<$Res>
    implements $FacilityModelCopyWith<$Res> {
  _$FacilityModelCopyWithImpl(this._self, this._then);

  final FacilityModel _self;
  final $Res Function(FacilityModel) _then;

/// Create a copy of FacilityModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? address = null,Object? phone = null,Object? active = null,Object? imageUrl = null,Object? code = freezed,Object? shortName = freezed,Object? location = freezed,Object? linkAvailable = freezed,Object? linkUnavailableReason = freezed,}) {
  return _then(FacilityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,shortName: freezed == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,linkAvailable: freezed == linkAvailable ? _self.linkAvailable : linkAvailable // ignore: cast_nullable_to_non_nullable
as bool?,linkUnavailableReason: freezed == linkUnavailableReason ? _self.linkUnavailableReason : linkUnavailableReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FacilityModel].
extension FacilityModelPatterns on FacilityModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FacilityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FacilityModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FacilityModel value)  $default,){
final _that = this;
switch (_that) {
case _FacilityModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FacilityModel value)?  $default,){
final _that = this;
switch (_that) {
case _FacilityModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String address,  String phone,  bool active,  String imageUrl,  String? code,  String? shortName,  String? location,  bool? linkAvailable,  String? linkUnavailableReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FacilityModel() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.phone,_that.active,_that.imageUrl,_that.code,_that.shortName,_that.location,_that.linkAvailable,_that.linkUnavailableReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String address,  String phone,  bool active,  String imageUrl,  String? code,  String? shortName,  String? location,  bool? linkAvailable,  String? linkUnavailableReason)  $default,) {final _that = this;
switch (_that) {
case _FacilityModel():
return $default(_that.id,_that.name,_that.address,_that.phone,_that.active,_that.imageUrl,_that.code,_that.shortName,_that.location,_that.linkAvailable,_that.linkUnavailableReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String address,  String phone,  bool active,  String imageUrl,  String? code,  String? shortName,  String? location,  bool? linkAvailable,  String? linkUnavailableReason)?  $default,) {final _that = this;
switch (_that) {
case _FacilityModel() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.phone,_that.active,_that.imageUrl,_that.code,_that.shortName,_that.location,_that.linkAvailable,_that.linkUnavailableReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FacilityModel implements FacilityModel {
  const _FacilityModel({required this.id, this.name = '', this.address = '', this.phone = '', this.active = true, this.imageUrl = '', this.code, this.shortName, this.location, this.linkAvailable, this.linkUnavailableReason});
  factory _FacilityModel.fromJson(Map<String, dynamic> json) => _$FacilityModelFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String address;
@override@JsonKey() final  String phone;
@override@JsonKey() final  bool active;
@override@JsonKey() final  String imageUrl;
/// MICOM facility code (`S006`…), value of `X-Facility-Code`.
@override final  String? code;
/// Short name (`LTN`…).
@override final  String? shortName;
/// Google Maps link of the facility.
@override final  String? location;
@override final  bool? linkAvailable;
@override final  String? linkUnavailableReason;

/// Create a copy of FacilityModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FacilityModelCopyWith<_FacilityModel> get copyWith => __$FacilityModelCopyWithImpl<_FacilityModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FacilityModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FacilityModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.active, active) || other.active == active)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.code, code) || other.code == code)&&(identical(other.shortName, shortName) || other.shortName == shortName)&&(identical(other.location, location) || other.location == location)&&(identical(other.linkAvailable, linkAvailable) || other.linkAvailable == linkAvailable)&&(identical(other.linkUnavailableReason, linkUnavailableReason) || other.linkUnavailableReason == linkUnavailableReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,address,phone,active,imageUrl,code,shortName,location,linkAvailable,linkUnavailableReason);
}

@override
String toString() {
    return 'FacilityModel(id: $id, name: $name, address: $address, phone: $phone, active: $active, imageUrl: $imageUrl, code: $code, shortName: $shortName, location: $location, linkAvailable: $linkAvailable, linkUnavailableReason: $linkUnavailableReason)';
}


}

/// @nodoc
abstract mixin class _$FacilityModelCopyWith<$Res> implements $FacilityModelCopyWith<$Res> {
  factory _$FacilityModelCopyWith(_FacilityModel value, $Res Function(_FacilityModel) _then) = __$FacilityModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String address, String phone, bool active, String imageUrl, String? code, String? shortName, String? location, bool? linkAvailable, String? linkUnavailableReason
});




}
/// @nodoc
class __$FacilityModelCopyWithImpl<$Res>
    implements _$FacilityModelCopyWith<$Res> {
  __$FacilityModelCopyWithImpl(this._self, this._then);

  final _FacilityModel _self;
  final $Res Function(_FacilityModel) _then;

/// Create a copy of FacilityModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? address = null,Object? phone = null,Object? active = null,Object? imageUrl = null,Object? code = freezed,Object? shortName = freezed,Object? location = freezed,Object? linkAvailable = freezed,Object? linkUnavailableReason = freezed,}) {
  return _then(_FacilityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,shortName: freezed == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,linkAvailable: freezed == linkAvailable ? _self.linkAvailable : linkAvailable // ignore: cast_nullable_to_non_nullable
as bool?,linkUnavailableReason: freezed == linkUnavailableReason ? _self.linkUnavailableReason : linkUnavailableReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
