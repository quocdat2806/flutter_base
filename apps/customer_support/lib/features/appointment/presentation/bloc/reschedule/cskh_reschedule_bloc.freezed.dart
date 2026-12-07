// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cskh_reschedule_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CskhRescheduleEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhRescheduleEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhRescheduleEvent()';
}


}

/// @nodoc
class $CskhRescheduleEventCopyWith<$Res>  {
$CskhRescheduleEventCopyWith(CskhRescheduleEvent _, $Res Function(CskhRescheduleEvent) __);
}


/// Adds pattern-matching-related methods to [CskhRescheduleEvent].
extension CskhRescheduleEventPatterns on CskhRescheduleEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CskhRescheduleStarted value)?  started,TResult Function( CskhRescheduleDateChanged value)?  dateChanged,TResult Function( CskhRescheduleSlotSelected value)?  slotSelected,TResult Function( CskhRescheduleSubmitted value)?  submitted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CskhRescheduleStarted() when started != null:
return started(_that);case CskhRescheduleDateChanged() when dateChanged != null:
return dateChanged(_that);case CskhRescheduleSlotSelected() when slotSelected != null:
return slotSelected(_that);case CskhRescheduleSubmitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CskhRescheduleStarted value)  started,required TResult Function( CskhRescheduleDateChanged value)  dateChanged,required TResult Function( CskhRescheduleSlotSelected value)  slotSelected,required TResult Function( CskhRescheduleSubmitted value)  submitted,}){
final _that = this;
switch (_that) {
case CskhRescheduleStarted():
return started(_that);case CskhRescheduleDateChanged():
return dateChanged(_that);case CskhRescheduleSlotSelected():
return slotSelected(_that);case CskhRescheduleSubmitted():
return submitted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CskhRescheduleStarted value)?  started,TResult? Function( CskhRescheduleDateChanged value)?  dateChanged,TResult? Function( CskhRescheduleSlotSelected value)?  slotSelected,TResult? Function( CskhRescheduleSubmitted value)?  submitted,}){
final _that = this;
switch (_that) {
case CskhRescheduleStarted() when started != null:
return started(_that);case CskhRescheduleDateChanged() when dateChanged != null:
return dateChanged(_that);case CskhRescheduleSlotSelected() when slotSelected != null:
return slotSelected(_that);case CskhRescheduleSubmitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( DateTime date)?  dateChanged,TResult Function( TimeSlotModel slot)?  slotSelected,TResult Function()?  submitted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CskhRescheduleStarted() when started != null:
return started();case CskhRescheduleDateChanged() when dateChanged != null:
return dateChanged(_that.date);case CskhRescheduleSlotSelected() when slotSelected != null:
return slotSelected(_that.slot);case CskhRescheduleSubmitted() when submitted != null:
return submitted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( DateTime date)  dateChanged,required TResult Function( TimeSlotModel slot)  slotSelected,required TResult Function()  submitted,}) {final _that = this;
switch (_that) {
case CskhRescheduleStarted():
return started();case CskhRescheduleDateChanged():
return dateChanged(_that.date);case CskhRescheduleSlotSelected():
return slotSelected(_that.slot);case CskhRescheduleSubmitted():
return submitted();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( DateTime date)?  dateChanged,TResult? Function( TimeSlotModel slot)?  slotSelected,TResult? Function()?  submitted,}) {final _that = this;
switch (_that) {
case CskhRescheduleStarted() when started != null:
return started();case CskhRescheduleDateChanged() when dateChanged != null:
return dateChanged(_that.date);case CskhRescheduleSlotSelected() when slotSelected != null:
return slotSelected(_that.slot);case CskhRescheduleSubmitted() when submitted != null:
return submitted();case _:
  return null;

}
}

}

/// @nodoc


class CskhRescheduleStarted implements CskhRescheduleEvent {
  const CskhRescheduleStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhRescheduleStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhRescheduleEvent.started()';
}


}




/// @nodoc


class CskhRescheduleDateChanged implements CskhRescheduleEvent {
  const CskhRescheduleDateChanged(this.date);
  

 final  DateTime date;

/// Create a copy of CskhRescheduleEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhRescheduleDateChangedCopyWith<CskhRescheduleDateChanged> get copyWith => _$CskhRescheduleDateChangedCopyWithImpl<CskhRescheduleDateChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhRescheduleDateChanged&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date);
}

@override
String toString() {
    return 'CskhRescheduleEvent.dateChanged(date: $date)';
}


}

/// @nodoc
abstract mixin class $CskhRescheduleDateChangedCopyWith<$Res> implements $CskhRescheduleEventCopyWith<$Res> {
  factory $CskhRescheduleDateChangedCopyWith(CskhRescheduleDateChanged value, $Res Function(CskhRescheduleDateChanged) _then) = _$CskhRescheduleDateChangedCopyWithImpl;
@useResult
$Res call({
 DateTime date
});




}
/// @nodoc
class _$CskhRescheduleDateChangedCopyWithImpl<$Res>
    implements $CskhRescheduleDateChangedCopyWith<$Res> {
  _$CskhRescheduleDateChangedCopyWithImpl(this._self, this._then);

  final CskhRescheduleDateChanged _self;
  final $Res Function(CskhRescheduleDateChanged) _then;

/// Create a copy of CskhRescheduleEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = null,}) {
  return _then(CskhRescheduleDateChanged(
null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class CskhRescheduleSlotSelected implements CskhRescheduleEvent {
  const CskhRescheduleSlotSelected(this.slot);
  

 final  TimeSlotModel slot;

/// Create a copy of CskhRescheduleEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhRescheduleSlotSelectedCopyWith<CskhRescheduleSlotSelected> get copyWith => _$CskhRescheduleSlotSelectedCopyWithImpl<CskhRescheduleSlotSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhRescheduleSlotSelected&&(identical(other.slot, slot) || other.slot == slot));
}


@override
int get hashCode {
    return Object.hash(runtimeType,slot);
}

@override
String toString() {
    return 'CskhRescheduleEvent.slotSelected(slot: $slot)';
}


}

/// @nodoc
abstract mixin class $CskhRescheduleSlotSelectedCopyWith<$Res> implements $CskhRescheduleEventCopyWith<$Res> {
  factory $CskhRescheduleSlotSelectedCopyWith(CskhRescheduleSlotSelected value, $Res Function(CskhRescheduleSlotSelected) _then) = _$CskhRescheduleSlotSelectedCopyWithImpl;
@useResult
$Res call({
 TimeSlotModel slot
});


$TimeSlotModelCopyWith<$Res> get slot;

}
/// @nodoc
class _$CskhRescheduleSlotSelectedCopyWithImpl<$Res>
    implements $CskhRescheduleSlotSelectedCopyWith<$Res> {
  _$CskhRescheduleSlotSelectedCopyWithImpl(this._self, this._then);

  final CskhRescheduleSlotSelected _self;
  final $Res Function(CskhRescheduleSlotSelected) _then;

/// Create a copy of CskhRescheduleEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slot = null,}) {
  return _then(CskhRescheduleSlotSelected(
null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as TimeSlotModel,
  ));
}

/// Create a copy of CskhRescheduleEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeSlotModelCopyWith<$Res> get slot {
  
  return $TimeSlotModelCopyWith<$Res>(_self.slot, (value) {
    return _then(_self.copyWith(slot: value));
  });
}
}

/// @nodoc


class CskhRescheduleSubmitted implements CskhRescheduleEvent {
  const CskhRescheduleSubmitted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhRescheduleSubmitted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhRescheduleEvent.submitted()';
}


}




/// @nodoc
mixin _$CskhRescheduleState {

/// New visit date; slots below belong to it.
 DateTime? get date; PageLoadState<TimeSlotModel> get slots; TimeSlotModel? get selectedSlot; LoadStatus get submitStatus; Failure? get failure;
/// Create a copy of CskhRescheduleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhRescheduleStateCopyWith<CskhRescheduleState> get copyWith => _$CskhRescheduleStateCopyWithImpl<CskhRescheduleState>(this as CskhRescheduleState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CskhRescheduleState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhRescheduleState&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.slots, _this.slots) || other.slots == _this.slots)&&(identical(other.selectedSlot, _this.selectedSlot) || other.selectedSlot == _this.selectedSlot)&&(identical(other.submitStatus, _this.submitStatus) || other.submitStatus == _this.submitStatus)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as CskhRescheduleState;
  return Object.hash(runtimeType,_this.date,_this.slots,_this.selectedSlot,_this.submitStatus,_this.failure);
}

@override
String toString() {
  final _this = this as CskhRescheduleState;
  return 'CskhRescheduleState(date: ${_this.date}, slots: ${_this.slots}, selectedSlot: ${_this.selectedSlot}, submitStatus: ${_this.submitStatus}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $CskhRescheduleStateCopyWith<$Res>  {
  factory $CskhRescheduleStateCopyWith(CskhRescheduleState value, $Res Function(CskhRescheduleState) _then) = _$CskhRescheduleStateCopyWithImpl;
@useResult
$Res call({
 DateTime? date, PageLoadState<TimeSlotModel> slots, TimeSlotModel? selectedSlot, LoadStatus submitStatus, Failure? failure
});


$PageLoadStateCopyWith<TimeSlotModel, $Res> get slots;$TimeSlotModelCopyWith<$Res>? get selectedSlot;

}
/// @nodoc
class _$CskhRescheduleStateCopyWithImpl<$Res>
    implements $CskhRescheduleStateCopyWith<$Res> {
  _$CskhRescheduleStateCopyWithImpl(this._self, this._then);

  final CskhRescheduleState _self;
  final $Res Function(CskhRescheduleState) _then;

/// Create a copy of CskhRescheduleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = freezed,Object? slots = null,Object? selectedSlot = freezed,Object? submitStatus = null,Object? failure = freezed,}) {
  return _then(CskhRescheduleState(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as PageLoadState<TimeSlotModel>,selectedSlot: freezed == selectedSlot ? _self.selectedSlot : selectedSlot // ignore: cast_nullable_to_non_nullable
as TimeSlotModel?,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as LoadStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of CskhRescheduleState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<TimeSlotModel, $Res> get slots {
  
  return $PageLoadStateCopyWith<TimeSlotModel, $Res>(_self.slots, (value) {
    return _then(_self.copyWith(slots: value));
  });
}/// Create a copy of CskhRescheduleState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeSlotModelCopyWith<$Res>? get selectedSlot {
    if (_self.selectedSlot == null) {
    return null;
  }

  return $TimeSlotModelCopyWith<$Res>(_self.selectedSlot!, (value) {
    return _then(_self.copyWith(selectedSlot: value));
  });
}
}


/// Adds pattern-matching-related methods to [CskhRescheduleState].
extension CskhRescheduleStatePatterns on CskhRescheduleState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CskhRescheduleState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CskhRescheduleState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CskhRescheduleState value)  $default,){
final _that = this;
switch (_that) {
case _CskhRescheduleState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CskhRescheduleState value)?  $default,){
final _that = this;
switch (_that) {
case _CskhRescheduleState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? date,  PageLoadState<TimeSlotModel> slots,  TimeSlotModel? selectedSlot,  LoadStatus submitStatus,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CskhRescheduleState() when $default != null:
return $default(_that.date,_that.slots,_that.selectedSlot,_that.submitStatus,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? date,  PageLoadState<TimeSlotModel> slots,  TimeSlotModel? selectedSlot,  LoadStatus submitStatus,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _CskhRescheduleState():
return $default(_that.date,_that.slots,_that.selectedSlot,_that.submitStatus,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? date,  PageLoadState<TimeSlotModel> slots,  TimeSlotModel? selectedSlot,  LoadStatus submitStatus,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _CskhRescheduleState() when $default != null:
return $default(_that.date,_that.slots,_that.selectedSlot,_that.submitStatus,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _CskhRescheduleState implements CskhRescheduleState {
  const _CskhRescheduleState({this.date, this.slots = const PageLoadState<TimeSlotModel>(), this.selectedSlot, this.submitStatus = LoadStatus.initial, this.failure});
  

/// New visit date; slots below belong to it.
@override final  DateTime? date;
@override@JsonKey() final  PageLoadState<TimeSlotModel> slots;
@override final  TimeSlotModel? selectedSlot;
@override@JsonKey() final  LoadStatus submitStatus;
@override final  Failure? failure;

/// Create a copy of CskhRescheduleState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CskhRescheduleStateCopyWith<_CskhRescheduleState> get copyWith => __$CskhRescheduleStateCopyWithImpl<_CskhRescheduleState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CskhRescheduleState&&(identical(other.date, date) || other.date == date)&&(identical(other.slots, slots) || other.slots == slots)&&(identical(other.selectedSlot, selectedSlot) || other.selectedSlot == selectedSlot)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,slots,selectedSlot,submitStatus,failure);
}

@override
String toString() {
    return 'CskhRescheduleState(date: $date, slots: $slots, selectedSlot: $selectedSlot, submitStatus: $submitStatus, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$CskhRescheduleStateCopyWith<$Res> implements $CskhRescheduleStateCopyWith<$Res> {
  factory _$CskhRescheduleStateCopyWith(_CskhRescheduleState value, $Res Function(_CskhRescheduleState) _then) = __$CskhRescheduleStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime? date, PageLoadState<TimeSlotModel> slots, TimeSlotModel? selectedSlot, LoadStatus submitStatus, Failure? failure
});


@override $PageLoadStateCopyWith<TimeSlotModel, $Res> get slots;@override $TimeSlotModelCopyWith<$Res>? get selectedSlot;

}
/// @nodoc
class __$CskhRescheduleStateCopyWithImpl<$Res>
    implements _$CskhRescheduleStateCopyWith<$Res> {
  __$CskhRescheduleStateCopyWithImpl(this._self, this._then);

  final _CskhRescheduleState _self;
  final $Res Function(_CskhRescheduleState) _then;

/// Create a copy of CskhRescheduleState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = freezed,Object? slots = null,Object? selectedSlot = freezed,Object? submitStatus = null,Object? failure = freezed,}) {
  return _then(_CskhRescheduleState(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as PageLoadState<TimeSlotModel>,selectedSlot: freezed == selectedSlot ? _self.selectedSlot : selectedSlot // ignore: cast_nullable_to_non_nullable
as TimeSlotModel?,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as LoadStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of CskhRescheduleState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<TimeSlotModel, $Res> get slots {
  
  return $PageLoadStateCopyWith<TimeSlotModel, $Res>(_self.slots, (value) {
    return _then(_self.copyWith(slots: value));
  });
}/// Create a copy of CskhRescheduleState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeSlotModelCopyWith<$Res>? get selectedSlot {
    if (_self.selectedSlot == null) {
    return null;
  }

  return $TimeSlotModelCopyWith<$Res>(_self.selectedSlot!, (value) {
    return _then(_self.copyWith(selectedSlot: value));
  });
}
}

// dart format on
