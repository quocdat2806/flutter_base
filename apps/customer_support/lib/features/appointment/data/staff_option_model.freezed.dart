// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_option_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StaffOptionModel {

 int get staffId; String get fullName; String? get role;@LenientBoolConverter() bool get active;
/// Create a copy of StaffOptionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffOptionModelCopyWith<StaffOptionModel> get copyWith => _$StaffOptionModelCopyWithImpl<StaffOptionModel>(this as StaffOptionModel, _$identity);

  /// Serializes this StaffOptionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffOptionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffOptionModel&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffOptionModel;
  return Object.hash(runtimeType,_this.staffId,_this.fullName,_this.role,_this.active);
}

@override
String toString() {
  final _this = this as StaffOptionModel;
  return 'StaffOptionModel(staffId: ${_this.staffId}, fullName: ${_this.fullName}, role: ${_this.role}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $StaffOptionModelCopyWith<$Res>  {
  factory $StaffOptionModelCopyWith(StaffOptionModel value, $Res Function(StaffOptionModel) _then) = _$StaffOptionModelCopyWithImpl;
@useResult
$Res call({
 int staffId, String fullName, String? role,@LenientBoolConverter() bool active
});




}
/// @nodoc
class _$StaffOptionModelCopyWithImpl<$Res>
    implements $StaffOptionModelCopyWith<$Res> {
  _$StaffOptionModelCopyWithImpl(this._self, this._then);

  final StaffOptionModel _self;
  final $Res Function(StaffOptionModel) _then;

/// Create a copy of StaffOptionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? staffId = null,Object? fullName = null,Object? role = freezed,Object? active = null,}) {
  return _then(StaffOptionModel(
staffId: null == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffOptionModel].
extension StaffOptionModelPatterns on StaffOptionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffOptionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffOptionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffOptionModel value)  $default,){
final _that = this;
switch (_that) {
case _StaffOptionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffOptionModel value)?  $default,){
final _that = this;
switch (_that) {
case _StaffOptionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int staffId,  String fullName,  String? role, @LenientBoolConverter()  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffOptionModel() when $default != null:
return $default(_that.staffId,_that.fullName,_that.role,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int staffId,  String fullName,  String? role, @LenientBoolConverter()  bool active)  $default,) {final _that = this;
switch (_that) {
case _StaffOptionModel():
return $default(_that.staffId,_that.fullName,_that.role,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int staffId,  String fullName,  String? role, @LenientBoolConverter()  bool active)?  $default,) {final _that = this;
switch (_that) {
case _StaffOptionModel() when $default != null:
return $default(_that.staffId,_that.fullName,_that.role,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffOptionModel implements StaffOptionModel {
  const _StaffOptionModel({required this.staffId, this.fullName = '', this.role, @LenientBoolConverter() this.active = true});
  factory _StaffOptionModel.fromJson(Map<String, dynamic> json) => _$StaffOptionModelFromJson(json);

@override final  int staffId;
@override@JsonKey() final  String fullName;
@override final  String? role;
@override@JsonKey()@LenientBoolConverter() final  bool active;

/// Create a copy of StaffOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffOptionModelCopyWith<_StaffOptionModel> get copyWith => __$StaffOptionModelCopyWithImpl<_StaffOptionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffOptionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffOptionModel&&(identical(other.staffId, staffId) || other.staffId == staffId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.role, role) || other.role == role)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,staffId,fullName,role,active);
}

@override
String toString() {
    return 'StaffOptionModel(staffId: $staffId, fullName: $fullName, role: $role, active: $active)';
}


}

/// @nodoc
abstract mixin class _$StaffOptionModelCopyWith<$Res> implements $StaffOptionModelCopyWith<$Res> {
  factory _$StaffOptionModelCopyWith(_StaffOptionModel value, $Res Function(_StaffOptionModel) _then) = __$StaffOptionModelCopyWithImpl;
@override @useResult
$Res call({
 int staffId, String fullName, String? role,@LenientBoolConverter() bool active
});




}
/// @nodoc
class __$StaffOptionModelCopyWithImpl<$Res>
    implements _$StaffOptionModelCopyWith<$Res> {
  __$StaffOptionModelCopyWithImpl(this._self, this._then);

  final _StaffOptionModel _self;
  final $Res Function(_StaffOptionModel) _then;

/// Create a copy of StaffOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? staffId = null,Object? fullName = null,Object? role = freezed,Object? active = null,}) {
  return _then(_StaffOptionModel(
staffId: null == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
