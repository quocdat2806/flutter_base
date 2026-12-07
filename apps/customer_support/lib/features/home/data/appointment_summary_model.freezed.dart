// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppointmentSummaryModel {

/// `dd/MM/yyyy`.
 String get date; String get dateTo; int? get openBooked; int? get openAccepted; int get createdCount; int get total; int get booked; int get accepted;/// `CONFIRMED` / `WAITING_FOR_EXAM` chưa nhỡ; lịch nhỡ đếm riêng ở [missed].
 int get confirmed; int get waitingForExam; int get cancelled; int get missed;
/// Create a copy of AppointmentSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppointmentSummaryModelCopyWith<AppointmentSummaryModel> get copyWith => _$AppointmentSummaryModelCopyWithImpl<AppointmentSummaryModel>(this as AppointmentSummaryModel, _$identity);

  /// Serializes this AppointmentSummaryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppointmentSummaryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppointmentSummaryModel&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.dateTo, _this.dateTo) || other.dateTo == _this.dateTo)&&(identical(other.openBooked, _this.openBooked) || other.openBooked == _this.openBooked)&&(identical(other.openAccepted, _this.openAccepted) || other.openAccepted == _this.openAccepted)&&(identical(other.createdCount, _this.createdCount) || other.createdCount == _this.createdCount)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.booked, _this.booked) || other.booked == _this.booked)&&(identical(other.accepted, _this.accepted) || other.accepted == _this.accepted)&&(identical(other.confirmed, _this.confirmed) || other.confirmed == _this.confirmed)&&(identical(other.waitingForExam, _this.waitingForExam) || other.waitingForExam == _this.waitingForExam)&&(identical(other.cancelled, _this.cancelled) || other.cancelled == _this.cancelled)&&(identical(other.missed, _this.missed) || other.missed == _this.missed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppointmentSummaryModel;
  return Object.hash(runtimeType,_this.date,_this.dateTo,_this.openBooked,_this.openAccepted,_this.createdCount,_this.total,_this.booked,_this.accepted,_this.confirmed,_this.waitingForExam,_this.cancelled,_this.missed);
}

@override
String toString() {
  final _this = this as AppointmentSummaryModel;
  return 'AppointmentSummaryModel(date: ${_this.date}, dateTo: ${_this.dateTo}, openBooked: ${_this.openBooked}, openAccepted: ${_this.openAccepted}, createdCount: ${_this.createdCount}, total: ${_this.total}, booked: ${_this.booked}, accepted: ${_this.accepted}, confirmed: ${_this.confirmed}, waitingForExam: ${_this.waitingForExam}, cancelled: ${_this.cancelled}, missed: ${_this.missed})';
}


}

/// @nodoc
abstract mixin class $AppointmentSummaryModelCopyWith<$Res>  {
  factory $AppointmentSummaryModelCopyWith(AppointmentSummaryModel value, $Res Function(AppointmentSummaryModel) _then) = _$AppointmentSummaryModelCopyWithImpl;
@useResult
$Res call({
 String date, String dateTo, int? openBooked, int? openAccepted, int createdCount, int total, int booked, int accepted, int confirmed, int waitingForExam, int cancelled, int missed
});




}
/// @nodoc
class _$AppointmentSummaryModelCopyWithImpl<$Res>
    implements $AppointmentSummaryModelCopyWith<$Res> {
  _$AppointmentSummaryModelCopyWithImpl(this._self, this._then);

  final AppointmentSummaryModel _self;
  final $Res Function(AppointmentSummaryModel) _then;

/// Create a copy of AppointmentSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? dateTo = null,Object? openBooked = freezed,Object? openAccepted = freezed,Object? createdCount = null,Object? total = null,Object? booked = null,Object? accepted = null,Object? confirmed = null,Object? waitingForExam = null,Object? cancelled = null,Object? missed = null,}) {
  return _then(AppointmentSummaryModel(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dateTo: null == dateTo ? _self.dateTo : dateTo // ignore: cast_nullable_to_non_nullable
as String,openBooked: freezed == openBooked ? _self.openBooked : openBooked // ignore: cast_nullable_to_non_nullable
as int?,openAccepted: freezed == openAccepted ? _self.openAccepted : openAccepted // ignore: cast_nullable_to_non_nullable
as int?,createdCount: null == createdCount ? _self.createdCount : createdCount // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,booked: null == booked ? _self.booked : booked // ignore: cast_nullable_to_non_nullable
as int,accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as int,confirmed: null == confirmed ? _self.confirmed : confirmed // ignore: cast_nullable_to_non_nullable
as int,waitingForExam: null == waitingForExam ? _self.waitingForExam : waitingForExam // ignore: cast_nullable_to_non_nullable
as int,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as int,missed: null == missed ? _self.missed : missed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AppointmentSummaryModel].
extension AppointmentSummaryModelPatterns on AppointmentSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppointmentSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppointmentSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppointmentSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _AppointmentSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppointmentSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _AppointmentSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  String dateTo,  int? openBooked,  int? openAccepted,  int createdCount,  int total,  int booked,  int accepted,  int confirmed,  int waitingForExam,  int cancelled,  int missed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppointmentSummaryModel() when $default != null:
return $default(_that.date,_that.dateTo,_that.openBooked,_that.openAccepted,_that.createdCount,_that.total,_that.booked,_that.accepted,_that.confirmed,_that.waitingForExam,_that.cancelled,_that.missed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  String dateTo,  int? openBooked,  int? openAccepted,  int createdCount,  int total,  int booked,  int accepted,  int confirmed,  int waitingForExam,  int cancelled,  int missed)  $default,) {final _that = this;
switch (_that) {
case _AppointmentSummaryModel():
return $default(_that.date,_that.dateTo,_that.openBooked,_that.openAccepted,_that.createdCount,_that.total,_that.booked,_that.accepted,_that.confirmed,_that.waitingForExam,_that.cancelled,_that.missed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  String dateTo,  int? openBooked,  int? openAccepted,  int createdCount,  int total,  int booked,  int accepted,  int confirmed,  int waitingForExam,  int cancelled,  int missed)?  $default,) {final _that = this;
switch (_that) {
case _AppointmentSummaryModel() when $default != null:
return $default(_that.date,_that.dateTo,_that.openBooked,_that.openAccepted,_that.createdCount,_that.total,_that.booked,_that.accepted,_that.confirmed,_that.waitingForExam,_that.cancelled,_that.missed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppointmentSummaryModel implements AppointmentSummaryModel {
  const _AppointmentSummaryModel({this.date = '', this.dateTo = '', this.openBooked, this.openAccepted, this.createdCount = 0, this.total = 0, this.booked = 0, this.accepted = 0, this.confirmed = 0, this.waitingForExam = 0, this.cancelled = 0, this.missed = 0});
  factory _AppointmentSummaryModel.fromJson(Map<String, dynamic> json) => _$AppointmentSummaryModelFromJson(json);

/// `dd/MM/yyyy`.
@override@JsonKey() final  String date;
@override@JsonKey() final  String dateTo;
@override final  int? openBooked;
@override final  int? openAccepted;
@override@JsonKey() final  int createdCount;
@override@JsonKey() final  int total;
@override@JsonKey() final  int booked;
@override@JsonKey() final  int accepted;
/// `CONFIRMED` / `WAITING_FOR_EXAM` chưa nhỡ; lịch nhỡ đếm riêng ở [missed].
@override@JsonKey() final  int confirmed;
@override@JsonKey() final  int waitingForExam;
@override@JsonKey() final  int cancelled;
@override@JsonKey() final  int missed;

/// Create a copy of AppointmentSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppointmentSummaryModelCopyWith<_AppointmentSummaryModel> get copyWith => __$AppointmentSummaryModelCopyWithImpl<_AppointmentSummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppointmentSummaryModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppointmentSummaryModel&&(identical(other.date, date) || other.date == date)&&(identical(other.dateTo, dateTo) || other.dateTo == dateTo)&&(identical(other.openBooked, openBooked) || other.openBooked == openBooked)&&(identical(other.openAccepted, openAccepted) || other.openAccepted == openAccepted)&&(identical(other.createdCount, createdCount) || other.createdCount == createdCount)&&(identical(other.total, total) || other.total == total)&&(identical(other.booked, booked) || other.booked == booked)&&(identical(other.accepted, accepted) || other.accepted == accepted)&&(identical(other.confirmed, confirmed) || other.confirmed == confirmed)&&(identical(other.waitingForExam, waitingForExam) || other.waitingForExam == waitingForExam)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.missed, missed) || other.missed == missed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,dateTo,openBooked,openAccepted,createdCount,total,booked,accepted,confirmed,waitingForExam,cancelled,missed);
}

@override
String toString() {
    return 'AppointmentSummaryModel(date: $date, dateTo: $dateTo, openBooked: $openBooked, openAccepted: $openAccepted, createdCount: $createdCount, total: $total, booked: $booked, accepted: $accepted, confirmed: $confirmed, waitingForExam: $waitingForExam, cancelled: $cancelled, missed: $missed)';
}


}

/// @nodoc
abstract mixin class _$AppointmentSummaryModelCopyWith<$Res> implements $AppointmentSummaryModelCopyWith<$Res> {
  factory _$AppointmentSummaryModelCopyWith(_AppointmentSummaryModel value, $Res Function(_AppointmentSummaryModel) _then) = __$AppointmentSummaryModelCopyWithImpl;
@override @useResult
$Res call({
 String date, String dateTo, int? openBooked, int? openAccepted, int createdCount, int total, int booked, int accepted, int confirmed, int waitingForExam, int cancelled, int missed
});




}
/// @nodoc
class __$AppointmentSummaryModelCopyWithImpl<$Res>
    implements _$AppointmentSummaryModelCopyWith<$Res> {
  __$AppointmentSummaryModelCopyWithImpl(this._self, this._then);

  final _AppointmentSummaryModel _self;
  final $Res Function(_AppointmentSummaryModel) _then;

/// Create a copy of AppointmentSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? dateTo = null,Object? openBooked = freezed,Object? openAccepted = freezed,Object? createdCount = null,Object? total = null,Object? booked = null,Object? accepted = null,Object? confirmed = null,Object? waitingForExam = null,Object? cancelled = null,Object? missed = null,}) {
  return _then(_AppointmentSummaryModel(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dateTo: null == dateTo ? _self.dateTo : dateTo // ignore: cast_nullable_to_non_nullable
as String,openBooked: freezed == openBooked ? _self.openBooked : openBooked // ignore: cast_nullable_to_non_nullable
as int?,openAccepted: freezed == openAccepted ? _self.openAccepted : openAccepted // ignore: cast_nullable_to_non_nullable
as int?,createdCount: null == createdCount ? _self.createdCount : createdCount // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,booked: null == booked ? _self.booked : booked // ignore: cast_nullable_to_non_nullable
as int,accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as int,confirmed: null == confirmed ? _self.confirmed : confirmed // ignore: cast_nullable_to_non_nullable
as int,waitingForExam: null == waitingForExam ? _self.waitingForExam : waitingForExam // ignore: cast_nullable_to_non_nullable
as int,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as int,missed: null == missed ? _self.missed : missed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
