// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cskh_appointment_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CskhAppointmentDetailEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentDetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhAppointmentDetailEvent()';
}


}

/// @nodoc
class $CskhAppointmentDetailEventCopyWith<$Res>  {
$CskhAppointmentDetailEventCopyWith(CskhAppointmentDetailEvent _, $Res Function(CskhAppointmentDetailEvent) __);
}


/// Adds pattern-matching-related methods to [CskhAppointmentDetailEvent].
extension CskhAppointmentDetailEventPatterns on CskhAppointmentDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CskhAppointmentDetailRefreshRequested value)?  refreshRequested,TResult Function( CskhAppointmentDetailAcceptRequested value)?  acceptRequested,TResult Function( CskhAppointmentDetailReleaseRequested value)?  releaseRequested,TResult Function( CskhAppointmentDetailTakeoverRequested value)?  takeoverRequested,TResult Function( CskhAppointmentDetailConfirmRequested value)?  confirmRequested,TResult Function( CskhAppointmentDetailCancelRequested value)?  cancelRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CskhAppointmentDetailRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case CskhAppointmentDetailAcceptRequested() when acceptRequested != null:
return acceptRequested(_that);case CskhAppointmentDetailReleaseRequested() when releaseRequested != null:
return releaseRequested(_that);case CskhAppointmentDetailTakeoverRequested() when takeoverRequested != null:
return takeoverRequested(_that);case CskhAppointmentDetailConfirmRequested() when confirmRequested != null:
return confirmRequested(_that);case CskhAppointmentDetailCancelRequested() when cancelRequested != null:
return cancelRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CskhAppointmentDetailRefreshRequested value)  refreshRequested,required TResult Function( CskhAppointmentDetailAcceptRequested value)  acceptRequested,required TResult Function( CskhAppointmentDetailReleaseRequested value)  releaseRequested,required TResult Function( CskhAppointmentDetailTakeoverRequested value)  takeoverRequested,required TResult Function( CskhAppointmentDetailConfirmRequested value)  confirmRequested,required TResult Function( CskhAppointmentDetailCancelRequested value)  cancelRequested,}){
final _that = this;
switch (_that) {
case CskhAppointmentDetailRefreshRequested():
return refreshRequested(_that);case CskhAppointmentDetailAcceptRequested():
return acceptRequested(_that);case CskhAppointmentDetailReleaseRequested():
return releaseRequested(_that);case CskhAppointmentDetailTakeoverRequested():
return takeoverRequested(_that);case CskhAppointmentDetailConfirmRequested():
return confirmRequested(_that);case CskhAppointmentDetailCancelRequested():
return cancelRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CskhAppointmentDetailRefreshRequested value)?  refreshRequested,TResult? Function( CskhAppointmentDetailAcceptRequested value)?  acceptRequested,TResult? Function( CskhAppointmentDetailReleaseRequested value)?  releaseRequested,TResult? Function( CskhAppointmentDetailTakeoverRequested value)?  takeoverRequested,TResult? Function( CskhAppointmentDetailConfirmRequested value)?  confirmRequested,TResult? Function( CskhAppointmentDetailCancelRequested value)?  cancelRequested,}){
final _that = this;
switch (_that) {
case CskhAppointmentDetailRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case CskhAppointmentDetailAcceptRequested() when acceptRequested != null:
return acceptRequested(_that);case CskhAppointmentDetailReleaseRequested() when releaseRequested != null:
return releaseRequested(_that);case CskhAppointmentDetailTakeoverRequested() when takeoverRequested != null:
return takeoverRequested(_that);case CskhAppointmentDetailConfirmRequested() when confirmRequested != null:
return confirmRequested(_that);case CskhAppointmentDetailCancelRequested() when cancelRequested != null:
return cancelRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  refreshRequested,TResult Function()?  acceptRequested,TResult Function()?  releaseRequested,TResult Function()?  takeoverRequested,TResult Function()?  confirmRequested,TResult Function( String reason)?  cancelRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CskhAppointmentDetailRefreshRequested() when refreshRequested != null:
return refreshRequested();case CskhAppointmentDetailAcceptRequested() when acceptRequested != null:
return acceptRequested();case CskhAppointmentDetailReleaseRequested() when releaseRequested != null:
return releaseRequested();case CskhAppointmentDetailTakeoverRequested() when takeoverRequested != null:
return takeoverRequested();case CskhAppointmentDetailConfirmRequested() when confirmRequested != null:
return confirmRequested();case CskhAppointmentDetailCancelRequested() when cancelRequested != null:
return cancelRequested(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  refreshRequested,required TResult Function()  acceptRequested,required TResult Function()  releaseRequested,required TResult Function()  takeoverRequested,required TResult Function()  confirmRequested,required TResult Function( String reason)  cancelRequested,}) {final _that = this;
switch (_that) {
case CskhAppointmentDetailRefreshRequested():
return refreshRequested();case CskhAppointmentDetailAcceptRequested():
return acceptRequested();case CskhAppointmentDetailReleaseRequested():
return releaseRequested();case CskhAppointmentDetailTakeoverRequested():
return takeoverRequested();case CskhAppointmentDetailConfirmRequested():
return confirmRequested();case CskhAppointmentDetailCancelRequested():
return cancelRequested(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  refreshRequested,TResult? Function()?  acceptRequested,TResult? Function()?  releaseRequested,TResult? Function()?  takeoverRequested,TResult? Function()?  confirmRequested,TResult? Function( String reason)?  cancelRequested,}) {final _that = this;
switch (_that) {
case CskhAppointmentDetailRefreshRequested() when refreshRequested != null:
return refreshRequested();case CskhAppointmentDetailAcceptRequested() when acceptRequested != null:
return acceptRequested();case CskhAppointmentDetailReleaseRequested() when releaseRequested != null:
return releaseRequested();case CskhAppointmentDetailTakeoverRequested() when takeoverRequested != null:
return takeoverRequested();case CskhAppointmentDetailConfirmRequested() when confirmRequested != null:
return confirmRequested();case CskhAppointmentDetailCancelRequested() when cancelRequested != null:
return cancelRequested(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class CskhAppointmentDetailRefreshRequested implements CskhAppointmentDetailEvent {
  const CskhAppointmentDetailRefreshRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentDetailRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhAppointmentDetailEvent.refreshRequested()';
}


}




/// @nodoc


class CskhAppointmentDetailAcceptRequested implements CskhAppointmentDetailEvent {
  const CskhAppointmentDetailAcceptRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentDetailAcceptRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhAppointmentDetailEvent.acceptRequested()';
}


}




/// @nodoc


class CskhAppointmentDetailReleaseRequested implements CskhAppointmentDetailEvent {
  const CskhAppointmentDetailReleaseRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentDetailReleaseRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhAppointmentDetailEvent.releaseRequested()';
}


}




/// @nodoc


class CskhAppointmentDetailTakeoverRequested implements CskhAppointmentDetailEvent {
  const CskhAppointmentDetailTakeoverRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentDetailTakeoverRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhAppointmentDetailEvent.takeoverRequested()';
}


}




/// @nodoc


class CskhAppointmentDetailConfirmRequested implements CskhAppointmentDetailEvent {
  const CskhAppointmentDetailConfirmRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentDetailConfirmRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhAppointmentDetailEvent.confirmRequested()';
}


}




/// @nodoc


class CskhAppointmentDetailCancelRequested implements CskhAppointmentDetailEvent {
  const CskhAppointmentDetailCancelRequested(this.reason);
  

 final  String reason;

/// Create a copy of CskhAppointmentDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhAppointmentDetailCancelRequestedCopyWith<CskhAppointmentDetailCancelRequested> get copyWith => _$CskhAppointmentDetailCancelRequestedCopyWithImpl<CskhAppointmentDetailCancelRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentDetailCancelRequested&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'CskhAppointmentDetailEvent.cancelRequested(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $CskhAppointmentDetailCancelRequestedCopyWith<$Res> implements $CskhAppointmentDetailEventCopyWith<$Res> {
  factory $CskhAppointmentDetailCancelRequestedCopyWith(CskhAppointmentDetailCancelRequested value, $Res Function(CskhAppointmentDetailCancelRequested) _then) = _$CskhAppointmentDetailCancelRequestedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$CskhAppointmentDetailCancelRequestedCopyWithImpl<$Res>
    implements $CskhAppointmentDetailCancelRequestedCopyWith<$Res> {
  _$CskhAppointmentDetailCancelRequestedCopyWithImpl(this._self, this._then);

  final CskhAppointmentDetailCancelRequested _self;
  final $Res Function(CskhAppointmentDetailCancelRequested) _then;

/// Create a copy of CskhAppointmentDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(CskhAppointmentDetailCancelRequested(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CskhAppointmentDetailState {

/// Last known version; `null` until the first load when opened from a
/// link. Kept while reloading or after an error.
 AppointmentModel? get appointment; LoadStatus get status; Failure? get failure;/// Result of the last staff action (accept/confirm/cancel…).
 LoadStatus get actionStatus; CskhAppointmentAction? get pendingAction; Failure? get actionFailure;
/// Create a copy of CskhAppointmentDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhAppointmentDetailStateCopyWith<CskhAppointmentDetailState> get copyWith => _$CskhAppointmentDetailStateCopyWithImpl<CskhAppointmentDetailState>(this as CskhAppointmentDetailState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CskhAppointmentDetailState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentDetailState&&(identical(other.appointment, _this.appointment) || other.appointment == _this.appointment)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.actionStatus, _this.actionStatus) || other.actionStatus == _this.actionStatus)&&(identical(other.pendingAction, _this.pendingAction) || other.pendingAction == _this.pendingAction)&&(identical(other.actionFailure, _this.actionFailure) || other.actionFailure == _this.actionFailure));
}


@override
int get hashCode {
  final _this = this as CskhAppointmentDetailState;
  return Object.hash(runtimeType,_this.appointment,_this.status,_this.failure,_this.actionStatus,_this.pendingAction,_this.actionFailure);
}

@override
String toString() {
  final _this = this as CskhAppointmentDetailState;
  return 'CskhAppointmentDetailState(appointment: ${_this.appointment}, status: ${_this.status}, failure: ${_this.failure}, actionStatus: ${_this.actionStatus}, pendingAction: ${_this.pendingAction}, actionFailure: ${_this.actionFailure})';
}


}

/// @nodoc
abstract mixin class $CskhAppointmentDetailStateCopyWith<$Res>  {
  factory $CskhAppointmentDetailStateCopyWith(CskhAppointmentDetailState value, $Res Function(CskhAppointmentDetailState) _then) = _$CskhAppointmentDetailStateCopyWithImpl;
@useResult
$Res call({
 AppointmentModel? appointment, LoadStatus status, Failure? failure, LoadStatus actionStatus, CskhAppointmentAction? pendingAction, Failure? actionFailure
});


$AppointmentModelCopyWith<$Res>? get appointment;

}
/// @nodoc
class _$CskhAppointmentDetailStateCopyWithImpl<$Res>
    implements $CskhAppointmentDetailStateCopyWith<$Res> {
  _$CskhAppointmentDetailStateCopyWithImpl(this._self, this._then);

  final CskhAppointmentDetailState _self;
  final $Res Function(CskhAppointmentDetailState) _then;

/// Create a copy of CskhAppointmentDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appointment = freezed,Object? status = null,Object? failure = freezed,Object? actionStatus = null,Object? pendingAction = freezed,Object? actionFailure = freezed,}) {
  return _then(CskhAppointmentDetailState(
appointment: freezed == appointment ? _self.appointment : appointment // ignore: cast_nullable_to_non_nullable
as AppointmentModel?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as LoadStatus,pendingAction: freezed == pendingAction ? _self.pendingAction : pendingAction // ignore: cast_nullable_to_non_nullable
as CskhAppointmentAction?,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of CskhAppointmentDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppointmentModelCopyWith<$Res>? get appointment {
    if (_self.appointment == null) {
    return null;
  }

  return $AppointmentModelCopyWith<$Res>(_self.appointment!, (value) {
    return _then(_self.copyWith(appointment: value));
  });
}
}


/// Adds pattern-matching-related methods to [CskhAppointmentDetailState].
extension CskhAppointmentDetailStatePatterns on CskhAppointmentDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CskhAppointmentDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CskhAppointmentDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CskhAppointmentDetailState value)  $default,){
final _that = this;
switch (_that) {
case _CskhAppointmentDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CskhAppointmentDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _CskhAppointmentDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppointmentModel? appointment,  LoadStatus status,  Failure? failure,  LoadStatus actionStatus,  CskhAppointmentAction? pendingAction,  Failure? actionFailure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CskhAppointmentDetailState() when $default != null:
return $default(_that.appointment,_that.status,_that.failure,_that.actionStatus,_that.pendingAction,_that.actionFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppointmentModel? appointment,  LoadStatus status,  Failure? failure,  LoadStatus actionStatus,  CskhAppointmentAction? pendingAction,  Failure? actionFailure)  $default,) {final _that = this;
switch (_that) {
case _CskhAppointmentDetailState():
return $default(_that.appointment,_that.status,_that.failure,_that.actionStatus,_that.pendingAction,_that.actionFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppointmentModel? appointment,  LoadStatus status,  Failure? failure,  LoadStatus actionStatus,  CskhAppointmentAction? pendingAction,  Failure? actionFailure)?  $default,) {final _that = this;
switch (_that) {
case _CskhAppointmentDetailState() when $default != null:
return $default(_that.appointment,_that.status,_that.failure,_that.actionStatus,_that.pendingAction,_that.actionFailure);case _:
  return null;

}
}

}

/// @nodoc


class _CskhAppointmentDetailState implements CskhAppointmentDetailState {
  const _CskhAppointmentDetailState({this.appointment, this.status = LoadStatus.initial, this.failure, this.actionStatus = LoadStatus.initial, this.pendingAction, this.actionFailure});
  

/// Last known version; `null` until the first load when opened from a
/// link. Kept while reloading or after an error.
@override final  AppointmentModel? appointment;
@override@JsonKey() final  LoadStatus status;
@override final  Failure? failure;
/// Result of the last staff action (accept/confirm/cancel…).
@override@JsonKey() final  LoadStatus actionStatus;
@override final  CskhAppointmentAction? pendingAction;
@override final  Failure? actionFailure;

/// Create a copy of CskhAppointmentDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CskhAppointmentDetailStateCopyWith<_CskhAppointmentDetailState> get copyWith => __$CskhAppointmentDetailStateCopyWithImpl<_CskhAppointmentDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CskhAppointmentDetailState&&(identical(other.appointment, appointment) || other.appointment == appointment)&&(identical(other.status, status) || other.status == status)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.pendingAction, pendingAction) || other.pendingAction == pendingAction)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appointment,status,failure,actionStatus,pendingAction,actionFailure);
}

@override
String toString() {
    return 'CskhAppointmentDetailState(appointment: $appointment, status: $status, failure: $failure, actionStatus: $actionStatus, pendingAction: $pendingAction, actionFailure: $actionFailure)';
}


}

/// @nodoc
abstract mixin class _$CskhAppointmentDetailStateCopyWith<$Res> implements $CskhAppointmentDetailStateCopyWith<$Res> {
  factory _$CskhAppointmentDetailStateCopyWith(_CskhAppointmentDetailState value, $Res Function(_CskhAppointmentDetailState) _then) = __$CskhAppointmentDetailStateCopyWithImpl;
@override @useResult
$Res call({
 AppointmentModel? appointment, LoadStatus status, Failure? failure, LoadStatus actionStatus, CskhAppointmentAction? pendingAction, Failure? actionFailure
});


@override $AppointmentModelCopyWith<$Res>? get appointment;

}
/// @nodoc
class __$CskhAppointmentDetailStateCopyWithImpl<$Res>
    implements _$CskhAppointmentDetailStateCopyWith<$Res> {
  __$CskhAppointmentDetailStateCopyWithImpl(this._self, this._then);

  final _CskhAppointmentDetailState _self;
  final $Res Function(_CskhAppointmentDetailState) _then;

/// Create a copy of CskhAppointmentDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appointment = freezed,Object? status = null,Object? failure = freezed,Object? actionStatus = null,Object? pendingAction = freezed,Object? actionFailure = freezed,}) {
  return _then(_CskhAppointmentDetailState(
appointment: freezed == appointment ? _self.appointment : appointment // ignore: cast_nullable_to_non_nullable
as AppointmentModel?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as LoadStatus,pendingAction: freezed == pendingAction ? _self.pendingAction : pendingAction // ignore: cast_nullable_to_non_nullable
as CskhAppointmentAction?,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of CskhAppointmentDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppointmentModelCopyWith<$Res>? get appointment {
    if (_self.appointment == null) {
    return null;
  }

  return $AppointmentModelCopyWith<$Res>(_self.appointment!, (value) {
    return _then(_self.copyWith(appointment: value));
  });
}
}

// dart format on
