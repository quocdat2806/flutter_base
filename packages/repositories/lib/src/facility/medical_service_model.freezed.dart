// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medical_service_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MedicalServiceModel {

 int get id; String get name; num get price; int get durationMinutes; SpecialtyModel? get specialty;
/// Create a copy of MedicalServiceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MedicalServiceModelCopyWith<MedicalServiceModel> get copyWith => _$MedicalServiceModelCopyWithImpl<MedicalServiceModel>(this as MedicalServiceModel, _$identity);

  /// Serializes this MedicalServiceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MedicalServiceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MedicalServiceModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.specialty, _this.specialty) || other.specialty == _this.specialty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MedicalServiceModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.price,_this.durationMinutes,_this.specialty);
}

@override
String toString() {
  final _this = this as MedicalServiceModel;
  return 'MedicalServiceModel(id: ${_this.id}, name: ${_this.name}, price: ${_this.price}, durationMinutes: ${_this.durationMinutes}, specialty: ${_this.specialty})';
}


}

/// @nodoc
abstract mixin class $MedicalServiceModelCopyWith<$Res>  {
  factory $MedicalServiceModelCopyWith(MedicalServiceModel value, $Res Function(MedicalServiceModel) _then) = _$MedicalServiceModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, num price, int durationMinutes, SpecialtyModel? specialty
});


$SpecialtyModelCopyWith<$Res>? get specialty;

}
/// @nodoc
class _$MedicalServiceModelCopyWithImpl<$Res>
    implements $MedicalServiceModelCopyWith<$Res> {
  _$MedicalServiceModelCopyWithImpl(this._self, this._then);

  final MedicalServiceModel _self;
  final $Res Function(MedicalServiceModel) _then;

/// Create a copy of MedicalServiceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? price = null,Object? durationMinutes = null,Object? specialty = freezed,}) {
  return _then(MedicalServiceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as SpecialtyModel?,
  ));
}
/// Create a copy of MedicalServiceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpecialtyModelCopyWith<$Res>? get specialty {
    if (_self.specialty == null) {
    return null;
  }

  return $SpecialtyModelCopyWith<$Res>(_self.specialty!, (value) {
    return _then(_self.copyWith(specialty: value));
  });
}
}


/// Adds pattern-matching-related methods to [MedicalServiceModel].
extension MedicalServiceModelPatterns on MedicalServiceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MedicalServiceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MedicalServiceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MedicalServiceModel value)  $default,){
final _that = this;
switch (_that) {
case _MedicalServiceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MedicalServiceModel value)?  $default,){
final _that = this;
switch (_that) {
case _MedicalServiceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  num price,  int durationMinutes,  SpecialtyModel? specialty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MedicalServiceModel() when $default != null:
return $default(_that.id,_that.name,_that.price,_that.durationMinutes,_that.specialty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  num price,  int durationMinutes,  SpecialtyModel? specialty)  $default,) {final _that = this;
switch (_that) {
case _MedicalServiceModel():
return $default(_that.id,_that.name,_that.price,_that.durationMinutes,_that.specialty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  num price,  int durationMinutes,  SpecialtyModel? specialty)?  $default,) {final _that = this;
switch (_that) {
case _MedicalServiceModel() when $default != null:
return $default(_that.id,_that.name,_that.price,_that.durationMinutes,_that.specialty);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MedicalServiceModel implements MedicalServiceModel {
  const _MedicalServiceModel({required this.id, this.name = '', this.price = 0, this.durationMinutes = 0, this.specialty});
  factory _MedicalServiceModel.fromJson(Map<String, dynamic> json) => _$MedicalServiceModelFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey() final  num price;
@override@JsonKey() final  int durationMinutes;
@override final  SpecialtyModel? specialty;

/// Create a copy of MedicalServiceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MedicalServiceModelCopyWith<_MedicalServiceModel> get copyWith => __$MedicalServiceModelCopyWithImpl<_MedicalServiceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MedicalServiceModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MedicalServiceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.specialty, specialty) || other.specialty == specialty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,price,durationMinutes,specialty);
}

@override
String toString() {
    return 'MedicalServiceModel(id: $id, name: $name, price: $price, durationMinutes: $durationMinutes, specialty: $specialty)';
}


}

/// @nodoc
abstract mixin class _$MedicalServiceModelCopyWith<$Res> implements $MedicalServiceModelCopyWith<$Res> {
  factory _$MedicalServiceModelCopyWith(_MedicalServiceModel value, $Res Function(_MedicalServiceModel) _then) = __$MedicalServiceModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, num price, int durationMinutes, SpecialtyModel? specialty
});


@override $SpecialtyModelCopyWith<$Res>? get specialty;

}
/// @nodoc
class __$MedicalServiceModelCopyWithImpl<$Res>
    implements _$MedicalServiceModelCopyWith<$Res> {
  __$MedicalServiceModelCopyWithImpl(this._self, this._then);

  final _MedicalServiceModel _self;
  final $Res Function(_MedicalServiceModel) _then;

/// Create a copy of MedicalServiceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? price = null,Object? durationMinutes = null,Object? specialty = freezed,}) {
  return _then(_MedicalServiceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as SpecialtyModel?,
  ));
}

/// Create a copy of MedicalServiceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpecialtyModelCopyWith<$Res>? get specialty {
    if (_self.specialty == null) {
    return null;
  }

  return $SpecialtyModelCopyWith<$Res>(_self.specialty!, (value) {
    return _then(_self.copyWith(specialty: value));
  });
}
}

// dart format on
