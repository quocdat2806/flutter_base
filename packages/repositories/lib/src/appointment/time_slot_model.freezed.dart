// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'time_slot_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SlotSessionModel {

 int? get id;/// [morning] | [afternoon] | [evening].
 String get code;/// Opening hours of the session (`HH:mm[:ss]`), shown next to its name.
 String get startTime; String get endTime;/// `null` = unlimited.
 int? get capacity; int get booked;/// `max(capacity − booked, 0)`; `null` when unlimited.
 int? get remaining;/// `true` ⇒ full means blocked (409 `SLOT_FULL`), else only a warning.
 bool get hardLimit;
/// Create a copy of SlotSessionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlotSessionModelCopyWith<SlotSessionModel> get copyWith => _$SlotSessionModelCopyWithImpl<SlotSessionModel>(this as SlotSessionModel, _$identity);

  /// Serializes this SlotSessionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SlotSessionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SlotSessionModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.booked, _this.booked) || other.booked == _this.booked)&&(identical(other.remaining, _this.remaining) || other.remaining == _this.remaining)&&(identical(other.hardLimit, _this.hardLimit) || other.hardLimit == _this.hardLimit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SlotSessionModel;
  return Object.hash(runtimeType,_this.id,_this.code,_this.startTime,_this.endTime,_this.capacity,_this.booked,_this.remaining,_this.hardLimit);
}

@override
String toString() {
  final _this = this as SlotSessionModel;
  return 'SlotSessionModel(id: ${_this.id}, code: ${_this.code}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, capacity: ${_this.capacity}, booked: ${_this.booked}, remaining: ${_this.remaining}, hardLimit: ${_this.hardLimit})';
}


}

/// @nodoc
abstract mixin class $SlotSessionModelCopyWith<$Res>  {
  factory $SlotSessionModelCopyWith(SlotSessionModel value, $Res Function(SlotSessionModel) _then) = _$SlotSessionModelCopyWithImpl;
@useResult
$Res call({
 int? id, String code, String startTime, String endTime, int? capacity, int booked, int? remaining, bool hardLimit
});




}
/// @nodoc
class _$SlotSessionModelCopyWithImpl<$Res>
    implements $SlotSessionModelCopyWith<$Res> {
  _$SlotSessionModelCopyWithImpl(this._self, this._then);

  final SlotSessionModel _self;
  final $Res Function(SlotSessionModel) _then;

/// Create a copy of SlotSessionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? code = null,Object? startTime = null,Object? endTime = null,Object? capacity = freezed,Object? booked = null,Object? remaining = freezed,Object? hardLimit = null,}) {
  return _then(SlotSessionModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,booked: null == booked ? _self.booked : booked // ignore: cast_nullable_to_non_nullable
as int,remaining: freezed == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int?,hardLimit: null == hardLimit ? _self.hardLimit : hardLimit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SlotSessionModel].
extension SlotSessionModelPatterns on SlotSessionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SlotSessionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SlotSessionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SlotSessionModel value)  $default,){
final _that = this;
switch (_that) {
case _SlotSessionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SlotSessionModel value)?  $default,){
final _that = this;
switch (_that) {
case _SlotSessionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String code,  String startTime,  String endTime,  int? capacity,  int booked,  int? remaining,  bool hardLimit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SlotSessionModel() when $default != null:
return $default(_that.id,_that.code,_that.startTime,_that.endTime,_that.capacity,_that.booked,_that.remaining,_that.hardLimit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String code,  String startTime,  String endTime,  int? capacity,  int booked,  int? remaining,  bool hardLimit)  $default,) {final _that = this;
switch (_that) {
case _SlotSessionModel():
return $default(_that.id,_that.code,_that.startTime,_that.endTime,_that.capacity,_that.booked,_that.remaining,_that.hardLimit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String code,  String startTime,  String endTime,  int? capacity,  int booked,  int? remaining,  bool hardLimit)?  $default,) {final _that = this;
switch (_that) {
case _SlotSessionModel() when $default != null:
return $default(_that.id,_that.code,_that.startTime,_that.endTime,_that.capacity,_that.booked,_that.remaining,_that.hardLimit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SlotSessionModel extends SlotSessionModel {
  const _SlotSessionModel({this.id, this.code = '', this.startTime = '', this.endTime = '', this.capacity, this.booked = 0, this.remaining, this.hardLimit = false}): super._();
  factory _SlotSessionModel.fromJson(Map<String, dynamic> json) => _$SlotSessionModelFromJson(json);

@override final  int? id;
/// [morning] | [afternoon] | [evening].
@override@JsonKey() final  String code;
/// Opening hours of the session (`HH:mm[:ss]`), shown next to its name.
@override@JsonKey() final  String startTime;
@override@JsonKey() final  String endTime;
/// `null` = unlimited.
@override final  int? capacity;
@override@JsonKey() final  int booked;
/// `max(capacity − booked, 0)`; `null` when unlimited.
@override final  int? remaining;
/// `true` ⇒ full means blocked (409 `SLOT_FULL`), else only a warning.
@override@JsonKey() final  bool hardLimit;

/// Create a copy of SlotSessionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotSessionModelCopyWith<_SlotSessionModel> get copyWith => __$SlotSessionModelCopyWithImpl<_SlotSessionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SlotSessionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SlotSessionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.booked, booked) || other.booked == booked)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.hardLimit, hardLimit) || other.hardLimit == hardLimit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,code,startTime,endTime,capacity,booked,remaining,hardLimit);
}

@override
String toString() {
    return 'SlotSessionModel(id: $id, code: $code, startTime: $startTime, endTime: $endTime, capacity: $capacity, booked: $booked, remaining: $remaining, hardLimit: $hardLimit)';
}


}

/// @nodoc
abstract mixin class _$SlotSessionModelCopyWith<$Res> implements $SlotSessionModelCopyWith<$Res> {
  factory _$SlotSessionModelCopyWith(_SlotSessionModel value, $Res Function(_SlotSessionModel) _then) = __$SlotSessionModelCopyWithImpl;
@override @useResult
$Res call({
 int? id, String code, String startTime, String endTime, int? capacity, int booked, int? remaining, bool hardLimit
});




}
/// @nodoc
class __$SlotSessionModelCopyWithImpl<$Res>
    implements _$SlotSessionModelCopyWith<$Res> {
  __$SlotSessionModelCopyWithImpl(this._self, this._then);

  final _SlotSessionModel _self;
  final $Res Function(_SlotSessionModel) _then;

/// Create a copy of SlotSessionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? code = null,Object? startTime = null,Object? endTime = null,Object? capacity = freezed,Object? booked = null,Object? remaining = freezed,Object? hardLimit = null,}) {
  return _then(_SlotSessionModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,booked: null == booked ? _self.booked : booked // ignore: cast_nullable_to_non_nullable
as int,remaining: freezed == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int?,hardLimit: null == hardLimit ? _self.hardLimit : hardLimit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$TimeSlotModel {

 int get id;@LenientDateTimeConverter() DateTime? get date; String get startTime; String get endTime; SlotSessionModel? get session;/// App bookings in this slot (display only; capacity is per session).
 int get bookedCount;/// Already started today: shown greyed out, not selectable.
 bool get past;
/// Create a copy of TimeSlotModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeSlotModelCopyWith<TimeSlotModel> get copyWith => _$TimeSlotModelCopyWithImpl<TimeSlotModel>(this as TimeSlotModel, _$identity);

  /// Serializes this TimeSlotModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimeSlotModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeSlotModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.session, _this.session) || other.session == _this.session)&&(identical(other.bookedCount, _this.bookedCount) || other.bookedCount == _this.bookedCount)&&(identical(other.past, _this.past) || other.past == _this.past));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimeSlotModel;
  return Object.hash(runtimeType,_this.id,_this.date,_this.startTime,_this.endTime,_this.session,_this.bookedCount,_this.past);
}

@override
String toString() {
  final _this = this as TimeSlotModel;
  return 'TimeSlotModel(id: ${_this.id}, date: ${_this.date}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, session: ${_this.session}, bookedCount: ${_this.bookedCount}, past: ${_this.past})';
}


}

/// @nodoc
abstract mixin class $TimeSlotModelCopyWith<$Res>  {
  factory $TimeSlotModelCopyWith(TimeSlotModel value, $Res Function(TimeSlotModel) _then) = _$TimeSlotModelCopyWithImpl;
@useResult
$Res call({
 int id,@LenientDateTimeConverter() DateTime? date, String startTime, String endTime, SlotSessionModel? session, int bookedCount, bool past
});


$SlotSessionModelCopyWith<$Res>? get session;

}
/// @nodoc
class _$TimeSlotModelCopyWithImpl<$Res>
    implements $TimeSlotModelCopyWith<$Res> {
  _$TimeSlotModelCopyWithImpl(this._self, this._then);

  final TimeSlotModel _self;
  final $Res Function(TimeSlotModel) _then;

/// Create a copy of TimeSlotModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = freezed,Object? startTime = null,Object? endTime = null,Object? session = freezed,Object? bookedCount = null,Object? past = null,}) {
  return _then(TimeSlotModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as SlotSessionModel?,bookedCount: null == bookedCount ? _self.bookedCount : bookedCount // ignore: cast_nullable_to_non_nullable
as int,past: null == past ? _self.past : past // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of TimeSlotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SlotSessionModelCopyWith<$Res>? get session {
    if (_self.session == null) {
    return null;
  }

  return $SlotSessionModelCopyWith<$Res>(_self.session!, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}


/// Adds pattern-matching-related methods to [TimeSlotModel].
extension TimeSlotModelPatterns on TimeSlotModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimeSlotModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimeSlotModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimeSlotModel value)  $default,){
final _that = this;
switch (_that) {
case _TimeSlotModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimeSlotModel value)?  $default,){
final _that = this;
switch (_that) {
case _TimeSlotModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @LenientDateTimeConverter()  DateTime? date,  String startTime,  String endTime,  SlotSessionModel? session,  int bookedCount,  bool past)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimeSlotModel() when $default != null:
return $default(_that.id,_that.date,_that.startTime,_that.endTime,_that.session,_that.bookedCount,_that.past);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @LenientDateTimeConverter()  DateTime? date,  String startTime,  String endTime,  SlotSessionModel? session,  int bookedCount,  bool past)  $default,) {final _that = this;
switch (_that) {
case _TimeSlotModel():
return $default(_that.id,_that.date,_that.startTime,_that.endTime,_that.session,_that.bookedCount,_that.past);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @LenientDateTimeConverter()  DateTime? date,  String startTime,  String endTime,  SlotSessionModel? session,  int bookedCount,  bool past)?  $default,) {final _that = this;
switch (_that) {
case _TimeSlotModel() when $default != null:
return $default(_that.id,_that.date,_that.startTime,_that.endTime,_that.session,_that.bookedCount,_that.past);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimeSlotModel extends TimeSlotModel {
  const _TimeSlotModel({required this.id, @LenientDateTimeConverter() this.date, this.startTime = '', this.endTime = '', this.session, this.bookedCount = 0, this.past = false}): super._();
  factory _TimeSlotModel.fromJson(Map<String, dynamic> json) => _$TimeSlotModelFromJson(json);

@override final  int id;
@override@LenientDateTimeConverter() final  DateTime? date;
@override@JsonKey() final  String startTime;
@override@JsonKey() final  String endTime;
@override final  SlotSessionModel? session;
/// App bookings in this slot (display only; capacity is per session).
@override@JsonKey() final  int bookedCount;
/// Already started today: shown greyed out, not selectable.
@override@JsonKey() final  bool past;

/// Create a copy of TimeSlotModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeSlotModelCopyWith<_TimeSlotModel> get copyWith => __$TimeSlotModelCopyWithImpl<_TimeSlotModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimeSlotModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeSlotModel&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.session, session) || other.session == session)&&(identical(other.bookedCount, bookedCount) || other.bookedCount == bookedCount)&&(identical(other.past, past) || other.past == past));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,startTime,endTime,session,bookedCount,past);
}

@override
String toString() {
    return 'TimeSlotModel(id: $id, date: $date, startTime: $startTime, endTime: $endTime, session: $session, bookedCount: $bookedCount, past: $past)';
}


}

/// @nodoc
abstract mixin class _$TimeSlotModelCopyWith<$Res> implements $TimeSlotModelCopyWith<$Res> {
  factory _$TimeSlotModelCopyWith(_TimeSlotModel value, $Res Function(_TimeSlotModel) _then) = __$TimeSlotModelCopyWithImpl;
@override @useResult
$Res call({
 int id,@LenientDateTimeConverter() DateTime? date, String startTime, String endTime, SlotSessionModel? session, int bookedCount, bool past
});


@override $SlotSessionModelCopyWith<$Res>? get session;

}
/// @nodoc
class __$TimeSlotModelCopyWithImpl<$Res>
    implements _$TimeSlotModelCopyWith<$Res> {
  __$TimeSlotModelCopyWithImpl(this._self, this._then);

  final _TimeSlotModel _self;
  final $Res Function(_TimeSlotModel) _then;

/// Create a copy of TimeSlotModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = freezed,Object? startTime = null,Object? endTime = null,Object? session = freezed,Object? bookedCount = null,Object? past = null,}) {
  return _then(_TimeSlotModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as SlotSessionModel?,bookedCount: null == bookedCount ? _self.bookedCount : bookedCount // ignore: cast_nullable_to_non_nullable
as int,past: null == past ? _self.past : past // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of TimeSlotModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SlotSessionModelCopyWith<$Res>? get session {
    if (_self.session == null) {
    return null;
  }

  return $SlotSessionModelCopyWith<$Res>(_self.session!, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}

// dart format on
