// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeEvent()';
}


}

/// @nodoc
class $HomeEventCopyWith<$Res>  {
$HomeEventCopyWith(HomeEvent _, $Res Function(HomeEvent) __);
}


/// Adds pattern-matching-related methods to [HomeEvent].
extension HomeEventPatterns on HomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeStarted value)?  started,TResult Function( HomeSummaryDateChanged value)?  summaryDateChanged,TResult Function( HomeRefreshRequested value)?  refreshRequested,TResult Function( HomeSummaryRefreshRequested value)?  summaryRefreshRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeStarted() when started != null:
return started(_that);case HomeSummaryDateChanged() when summaryDateChanged != null:
return summaryDateChanged(_that);case HomeRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case HomeSummaryRefreshRequested() when summaryRefreshRequested != null:
return summaryRefreshRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeStarted value)  started,required TResult Function( HomeSummaryDateChanged value)  summaryDateChanged,required TResult Function( HomeRefreshRequested value)  refreshRequested,required TResult Function( HomeSummaryRefreshRequested value)  summaryRefreshRequested,}){
final _that = this;
switch (_that) {
case HomeStarted():
return started(_that);case HomeSummaryDateChanged():
return summaryDateChanged(_that);case HomeRefreshRequested():
return refreshRequested(_that);case HomeSummaryRefreshRequested():
return summaryRefreshRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeStarted value)?  started,TResult? Function( HomeSummaryDateChanged value)?  summaryDateChanged,TResult? Function( HomeRefreshRequested value)?  refreshRequested,TResult? Function( HomeSummaryRefreshRequested value)?  summaryRefreshRequested,}){
final _that = this;
switch (_that) {
case HomeStarted() when started != null:
return started(_that);case HomeSummaryDateChanged() when summaryDateChanged != null:
return summaryDateChanged(_that);case HomeRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case HomeSummaryRefreshRequested() when summaryRefreshRequested != null:
return summaryRefreshRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( DateTime? date,  DateTime? dateTo)?  summaryDateChanged,TResult Function()?  refreshRequested,TResult Function()?  summaryRefreshRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeStarted() when started != null:
return started();case HomeSummaryDateChanged() when summaryDateChanged != null:
return summaryDateChanged(_that.date,_that.dateTo);case HomeRefreshRequested() when refreshRequested != null:
return refreshRequested();case HomeSummaryRefreshRequested() when summaryRefreshRequested != null:
return summaryRefreshRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( DateTime? date,  DateTime? dateTo)  summaryDateChanged,required TResult Function()  refreshRequested,required TResult Function()  summaryRefreshRequested,}) {final _that = this;
switch (_that) {
case HomeStarted():
return started();case HomeSummaryDateChanged():
return summaryDateChanged(_that.date,_that.dateTo);case HomeRefreshRequested():
return refreshRequested();case HomeSummaryRefreshRequested():
return summaryRefreshRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( DateTime? date,  DateTime? dateTo)?  summaryDateChanged,TResult? Function()?  refreshRequested,TResult? Function()?  summaryRefreshRequested,}) {final _that = this;
switch (_that) {
case HomeStarted() when started != null:
return started();case HomeSummaryDateChanged() when summaryDateChanged != null:
return summaryDateChanged(_that.date,_that.dateTo);case HomeRefreshRequested() when refreshRequested != null:
return refreshRequested();case HomeSummaryRefreshRequested() when summaryRefreshRequested != null:
return summaryRefreshRequested();case _:
  return null;

}
}

}

/// @nodoc


class HomeStarted implements HomeEvent {
  const HomeStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeEvent.started()';
}


}




/// @nodoc


class HomeSummaryDateChanged implements HomeEvent {
  const HomeSummaryDateChanged(this.date, {this.dateTo});
  

 final  DateTime? date;
 final  DateTime? dateTo;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeSummaryDateChangedCopyWith<HomeSummaryDateChanged> get copyWith => _$HomeSummaryDateChangedCopyWithImpl<HomeSummaryDateChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeSummaryDateChanged&&(identical(other.date, date) || other.date == date)&&(identical(other.dateTo, dateTo) || other.dateTo == dateTo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,dateTo);
}

@override
String toString() {
    return 'HomeEvent.summaryDateChanged(date: $date, dateTo: $dateTo)';
}


}

/// @nodoc
abstract mixin class $HomeSummaryDateChangedCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $HomeSummaryDateChangedCopyWith(HomeSummaryDateChanged value, $Res Function(HomeSummaryDateChanged) _then) = _$HomeSummaryDateChangedCopyWithImpl;
@useResult
$Res call({
 DateTime? date, DateTime? dateTo
});




}
/// @nodoc
class _$HomeSummaryDateChangedCopyWithImpl<$Res>
    implements $HomeSummaryDateChangedCopyWith<$Res> {
  _$HomeSummaryDateChangedCopyWithImpl(this._self, this._then);

  final HomeSummaryDateChanged _self;
  final $Res Function(HomeSummaryDateChanged) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = freezed,Object? dateTo = freezed,}) {
  return _then(HomeSummaryDateChanged(
freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,dateTo: freezed == dateTo ? _self.dateTo : dateTo // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class HomeRefreshRequested implements HomeEvent {
  const HomeRefreshRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeEvent.refreshRequested()';
}


}




/// @nodoc


class HomeSummaryRefreshRequested implements HomeEvent {
  const HomeSummaryRefreshRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeSummaryRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeEvent.summaryRefreshRequested()';
}


}




/// @nodoc
mixin _$HomeState {

/// Thẻ tổng quan (D4) của ngày [summaryDate] (`null` = hôm nay).
 AppointmentSummaryModel? get summary; String? get summaryError; DateTime? get summaryDate; DateTime? get summaryDateTo;/// Danh sách ngắn lịch cần xử lý (BOOKED, mới đặt trước).
 PageLoadState<AppointmentModel> get appointments;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.summaryError, _this.summaryError) || other.summaryError == _this.summaryError)&&(identical(other.summaryDate, _this.summaryDate) || other.summaryDate == _this.summaryDate)&&(identical(other.summaryDateTo, _this.summaryDateTo) || other.summaryDateTo == _this.summaryDateTo)&&(identical(other.appointments, _this.appointments) || other.appointments == _this.appointments));
}


@override
int get hashCode {
  final _this = this as HomeState;
  return Object.hash(runtimeType,_this.summary,_this.summaryError,_this.summaryDate,_this.summaryDateTo,_this.appointments);
}

@override
String toString() {
  final _this = this as HomeState;
  return 'HomeState(summary: ${_this.summary}, summaryError: ${_this.summaryError}, summaryDate: ${_this.summaryDate}, summaryDateTo: ${_this.summaryDateTo}, appointments: ${_this.appointments})';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 AppointmentSummaryModel? summary, String? summaryError, DateTime? summaryDate, DateTime? summaryDateTo, PageLoadState<AppointmentModel> appointments
});


$AppointmentSummaryModelCopyWith<$Res>? get summary;$PageLoadStateCopyWith<AppointmentModel, $Res> get appointments;

}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = freezed,Object? summaryError = freezed,Object? summaryDate = freezed,Object? summaryDateTo = freezed,Object? appointments = null,}) {
  return _then(HomeState(
summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as AppointmentSummaryModel?,summaryError: freezed == summaryError ? _self.summaryError : summaryError // ignore: cast_nullable_to_non_nullable
as String?,summaryDate: freezed == summaryDate ? _self.summaryDate : summaryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,summaryDateTo: freezed == summaryDateTo ? _self.summaryDateTo : summaryDateTo // ignore: cast_nullable_to_non_nullable
as DateTime?,appointments: null == appointments ? _self.appointments : appointments // ignore: cast_nullable_to_non_nullable
as PageLoadState<AppointmentModel>,
  ));
}
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppointmentSummaryModelCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $AppointmentSummaryModelCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<AppointmentModel, $Res> get appointments {
  
  return $PageLoadStateCopyWith<AppointmentModel, $Res>(_self.appointments, (value) {
    return _then(_self.copyWith(appointments: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppointmentSummaryModel? summary,  String? summaryError,  DateTime? summaryDate,  DateTime? summaryDateTo,  PageLoadState<AppointmentModel> appointments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.summary,_that.summaryError,_that.summaryDate,_that.summaryDateTo,_that.appointments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppointmentSummaryModel? summary,  String? summaryError,  DateTime? summaryDate,  DateTime? summaryDateTo,  PageLoadState<AppointmentModel> appointments)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.summary,_that.summaryError,_that.summaryDate,_that.summaryDateTo,_that.appointments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppointmentSummaryModel? summary,  String? summaryError,  DateTime? summaryDate,  DateTime? summaryDateTo,  PageLoadState<AppointmentModel> appointments)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.summary,_that.summaryError,_that.summaryDate,_that.summaryDateTo,_that.appointments);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState extends HomeState {
  const _HomeState({this.summary, this.summaryError, this.summaryDate, this.summaryDateTo, this.appointments = const PageLoadState<AppointmentModel>()}): super._();
  

/// Thẻ tổng quan (D4) của ngày [summaryDate] (`null` = hôm nay).
@override final  AppointmentSummaryModel? summary;
@override final  String? summaryError;
@override final  DateTime? summaryDate;
@override final  DateTime? summaryDateTo;
/// Danh sách ngắn lịch cần xử lý (BOOKED, mới đặt trước).
@override@JsonKey() final  PageLoadState<AppointmentModel> appointments;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.summaryError, summaryError) || other.summaryError == summaryError)&&(identical(other.summaryDate, summaryDate) || other.summaryDate == summaryDate)&&(identical(other.summaryDateTo, summaryDateTo) || other.summaryDateTo == summaryDateTo)&&(identical(other.appointments, appointments) || other.appointments == appointments));
}


@override
int get hashCode {
    return Object.hash(runtimeType,summary,summaryError,summaryDate,summaryDateTo,appointments);
}

@override
String toString() {
    return 'HomeState(summary: $summary, summaryError: $summaryError, summaryDate: $summaryDate, summaryDateTo: $summaryDateTo, appointments: $appointments)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 AppointmentSummaryModel? summary, String? summaryError, DateTime? summaryDate, DateTime? summaryDateTo, PageLoadState<AppointmentModel> appointments
});


@override $AppointmentSummaryModelCopyWith<$Res>? get summary;@override $PageLoadStateCopyWith<AppointmentModel, $Res> get appointments;

}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = freezed,Object? summaryError = freezed,Object? summaryDate = freezed,Object? summaryDateTo = freezed,Object? appointments = null,}) {
  return _then(_HomeState(
summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as AppointmentSummaryModel?,summaryError: freezed == summaryError ? _self.summaryError : summaryError // ignore: cast_nullable_to_non_nullable
as String?,summaryDate: freezed == summaryDate ? _self.summaryDate : summaryDate // ignore: cast_nullable_to_non_nullable
as DateTime?,summaryDateTo: freezed == summaryDateTo ? _self.summaryDateTo : summaryDateTo // ignore: cast_nullable_to_non_nullable
as DateTime?,appointments: null == appointments ? _self.appointments : appointments // ignore: cast_nullable_to_non_nullable
as PageLoadState<AppointmentModel>,
  ));
}

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppointmentSummaryModelCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $AppointmentSummaryModelCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<AppointmentModel, $Res> get appointments {
  
  return $PageLoadStateCopyWith<AppointmentModel, $Res>(_self.appointments, (value) {
    return _then(_self.copyWith(appointments: value));
  });
}
}

// dart format on
