// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent()';
}


}

/// @nodoc
class $NotificationEventCopyWith<$Res>  {
$NotificationEventCopyWith(NotificationEvent _, $Res Function(NotificationEvent) __);
}


/// Adds pattern-matching-related methods to [NotificationEvent].
extension NotificationEventPatterns on NotificationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NotificationLoadRequested value)?  loadRequested,TResult Function( NotificationLoadMoreRequested value)?  loadMoreRequested,TResult Function( NotificationUnreadOnlyChanged value)?  unreadOnlyChanged,TResult Function( NotificationUnreadCountRequested value)?  unreadCountRequested,TResult Function( NotificationMarkReadRequested value)?  markReadRequested,TResult Function( NotificationOpened value)?  opened,TResult Function( NotificationAppointmentHandled value)?  appointmentHandled,TResult Function( NotificationMarkAllReadRequested value)?  markAllReadRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NotificationLoadRequested() when loadRequested != null:
return loadRequested(_that);case NotificationLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case NotificationUnreadOnlyChanged() when unreadOnlyChanged != null:
return unreadOnlyChanged(_that);case NotificationUnreadCountRequested() when unreadCountRequested != null:
return unreadCountRequested(_that);case NotificationMarkReadRequested() when markReadRequested != null:
return markReadRequested(_that);case NotificationOpened() when opened != null:
return opened(_that);case NotificationAppointmentHandled() when appointmentHandled != null:
return appointmentHandled(_that);case NotificationMarkAllReadRequested() when markAllReadRequested != null:
return markAllReadRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NotificationLoadRequested value)  loadRequested,required TResult Function( NotificationLoadMoreRequested value)  loadMoreRequested,required TResult Function( NotificationUnreadOnlyChanged value)  unreadOnlyChanged,required TResult Function( NotificationUnreadCountRequested value)  unreadCountRequested,required TResult Function( NotificationMarkReadRequested value)  markReadRequested,required TResult Function( NotificationOpened value)  opened,required TResult Function( NotificationAppointmentHandled value)  appointmentHandled,required TResult Function( NotificationMarkAllReadRequested value)  markAllReadRequested,}){
final _that = this;
switch (_that) {
case NotificationLoadRequested():
return loadRequested(_that);case NotificationLoadMoreRequested():
return loadMoreRequested(_that);case NotificationUnreadOnlyChanged():
return unreadOnlyChanged(_that);case NotificationUnreadCountRequested():
return unreadCountRequested(_that);case NotificationMarkReadRequested():
return markReadRequested(_that);case NotificationOpened():
return opened(_that);case NotificationAppointmentHandled():
return appointmentHandled(_that);case NotificationMarkAllReadRequested():
return markAllReadRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NotificationLoadRequested value)?  loadRequested,TResult? Function( NotificationLoadMoreRequested value)?  loadMoreRequested,TResult? Function( NotificationUnreadOnlyChanged value)?  unreadOnlyChanged,TResult? Function( NotificationUnreadCountRequested value)?  unreadCountRequested,TResult? Function( NotificationMarkReadRequested value)?  markReadRequested,TResult? Function( NotificationOpened value)?  opened,TResult? Function( NotificationAppointmentHandled value)?  appointmentHandled,TResult? Function( NotificationMarkAllReadRequested value)?  markAllReadRequested,}){
final _that = this;
switch (_that) {
case NotificationLoadRequested() when loadRequested != null:
return loadRequested(_that);case NotificationLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case NotificationUnreadOnlyChanged() when unreadOnlyChanged != null:
return unreadOnlyChanged(_that);case NotificationUnreadCountRequested() when unreadCountRequested != null:
return unreadCountRequested(_that);case NotificationMarkReadRequested() when markReadRequested != null:
return markReadRequested(_that);case NotificationOpened() when opened != null:
return opened(_that);case NotificationAppointmentHandled() when appointmentHandled != null:
return appointmentHandled(_that);case NotificationMarkAllReadRequested() when markAllReadRequested != null:
return markAllReadRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Completer<void>? completer)?  loadRequested,TResult Function()?  loadMoreRequested,TResult Function( bool value)?  unreadOnlyChanged,TResult Function()?  unreadCountRequested,TResult Function( StaffNotificationModel notification)?  markReadRequested,TResult Function( StaffNotificationModel notification)?  opened,TResult Function()?  appointmentHandled,TResult Function()?  markAllReadRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NotificationLoadRequested() when loadRequested != null:
return loadRequested(_that.completer);case NotificationLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case NotificationUnreadOnlyChanged() when unreadOnlyChanged != null:
return unreadOnlyChanged(_that.value);case NotificationUnreadCountRequested() when unreadCountRequested != null:
return unreadCountRequested();case NotificationMarkReadRequested() when markReadRequested != null:
return markReadRequested(_that.notification);case NotificationOpened() when opened != null:
return opened(_that.notification);case NotificationAppointmentHandled() when appointmentHandled != null:
return appointmentHandled();case NotificationMarkAllReadRequested() when markAllReadRequested != null:
return markAllReadRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Completer<void>? completer)  loadRequested,required TResult Function()  loadMoreRequested,required TResult Function( bool value)  unreadOnlyChanged,required TResult Function()  unreadCountRequested,required TResult Function( StaffNotificationModel notification)  markReadRequested,required TResult Function( StaffNotificationModel notification)  opened,required TResult Function()  appointmentHandled,required TResult Function()  markAllReadRequested,}) {final _that = this;
switch (_that) {
case NotificationLoadRequested():
return loadRequested(_that.completer);case NotificationLoadMoreRequested():
return loadMoreRequested();case NotificationUnreadOnlyChanged():
return unreadOnlyChanged(_that.value);case NotificationUnreadCountRequested():
return unreadCountRequested();case NotificationMarkReadRequested():
return markReadRequested(_that.notification);case NotificationOpened():
return opened(_that.notification);case NotificationAppointmentHandled():
return appointmentHandled();case NotificationMarkAllReadRequested():
return markAllReadRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Completer<void>? completer)?  loadRequested,TResult? Function()?  loadMoreRequested,TResult? Function( bool value)?  unreadOnlyChanged,TResult? Function()?  unreadCountRequested,TResult? Function( StaffNotificationModel notification)?  markReadRequested,TResult? Function( StaffNotificationModel notification)?  opened,TResult? Function()?  appointmentHandled,TResult? Function()?  markAllReadRequested,}) {final _that = this;
switch (_that) {
case NotificationLoadRequested() when loadRequested != null:
return loadRequested(_that.completer);case NotificationLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case NotificationUnreadOnlyChanged() when unreadOnlyChanged != null:
return unreadOnlyChanged(_that.value);case NotificationUnreadCountRequested() when unreadCountRequested != null:
return unreadCountRequested();case NotificationMarkReadRequested() when markReadRequested != null:
return markReadRequested(_that.notification);case NotificationOpened() when opened != null:
return opened(_that.notification);case NotificationAppointmentHandled() when appointmentHandled != null:
return appointmentHandled();case NotificationMarkAllReadRequested() when markAllReadRequested != null:
return markAllReadRequested();case _:
  return null;

}
}

}

/// @nodoc


class NotificationLoadRequested implements NotificationEvent {
  const NotificationLoadRequested({this.completer});
  

 final  Completer<void>? completer;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationLoadRequestedCopyWith<NotificationLoadRequested> get copyWith => _$NotificationLoadRequestedCopyWithImpl<NotificationLoadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationLoadRequested&&(identical(other.completer, completer) || other.completer == completer));
}


@override
int get hashCode {
    return Object.hash(runtimeType,completer);
}

@override
String toString() {
    return 'NotificationEvent.loadRequested(completer: $completer)';
}


}

/// @nodoc
abstract mixin class $NotificationLoadRequestedCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory $NotificationLoadRequestedCopyWith(NotificationLoadRequested value, $Res Function(NotificationLoadRequested) _then) = _$NotificationLoadRequestedCopyWithImpl;
@useResult
$Res call({
 Completer<void>? completer
});




}
/// @nodoc
class _$NotificationLoadRequestedCopyWithImpl<$Res>
    implements $NotificationLoadRequestedCopyWith<$Res> {
  _$NotificationLoadRequestedCopyWithImpl(this._self, this._then);

  final NotificationLoadRequested _self;
  final $Res Function(NotificationLoadRequested) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? completer = freezed,}) {
  return _then(NotificationLoadRequested(
completer: freezed == completer ? _self.completer : completer // ignore: cast_nullable_to_non_nullable
as Completer<void>?,
  ));
}


}

/// @nodoc


class NotificationLoadMoreRequested implements NotificationEvent {
  const NotificationLoadMoreRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationLoadMoreRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.loadMoreRequested()';
}


}




/// @nodoc


class NotificationUnreadOnlyChanged implements NotificationEvent {
  const NotificationUnreadOnlyChanged(this.value);
  

 final  bool value;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationUnreadOnlyChangedCopyWith<NotificationUnreadOnlyChanged> get copyWith => _$NotificationUnreadOnlyChangedCopyWithImpl<NotificationUnreadOnlyChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationUnreadOnlyChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'NotificationEvent.unreadOnlyChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class $NotificationUnreadOnlyChangedCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory $NotificationUnreadOnlyChangedCopyWith(NotificationUnreadOnlyChanged value, $Res Function(NotificationUnreadOnlyChanged) _then) = _$NotificationUnreadOnlyChangedCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class _$NotificationUnreadOnlyChangedCopyWithImpl<$Res>
    implements $NotificationUnreadOnlyChangedCopyWith<$Res> {
  _$NotificationUnreadOnlyChangedCopyWithImpl(this._self, this._then);

  final NotificationUnreadOnlyChanged _self;
  final $Res Function(NotificationUnreadOnlyChanged) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(NotificationUnreadOnlyChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class NotificationUnreadCountRequested implements NotificationEvent {
  const NotificationUnreadCountRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationUnreadCountRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.unreadCountRequested()';
}


}




/// @nodoc


class NotificationMarkReadRequested implements NotificationEvent {
  const NotificationMarkReadRequested(this.notification);
  

 final  StaffNotificationModel notification;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationMarkReadRequestedCopyWith<NotificationMarkReadRequested> get copyWith => _$NotificationMarkReadRequestedCopyWithImpl<NotificationMarkReadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationMarkReadRequested&&(identical(other.notification, notification) || other.notification == notification));
}


@override
int get hashCode {
    return Object.hash(runtimeType,notification);
}

@override
String toString() {
    return 'NotificationEvent.markReadRequested(notification: $notification)';
}


}

/// @nodoc
abstract mixin class $NotificationMarkReadRequestedCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory $NotificationMarkReadRequestedCopyWith(NotificationMarkReadRequested value, $Res Function(NotificationMarkReadRequested) _then) = _$NotificationMarkReadRequestedCopyWithImpl;
@useResult
$Res call({
 StaffNotificationModel notification
});


$StaffNotificationModelCopyWith<$Res> get notification;

}
/// @nodoc
class _$NotificationMarkReadRequestedCopyWithImpl<$Res>
    implements $NotificationMarkReadRequestedCopyWith<$Res> {
  _$NotificationMarkReadRequestedCopyWithImpl(this._self, this._then);

  final NotificationMarkReadRequested _self;
  final $Res Function(NotificationMarkReadRequested) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notification = null,}) {
  return _then(NotificationMarkReadRequested(
null == notification ? _self.notification : notification // ignore: cast_nullable_to_non_nullable
as StaffNotificationModel,
  ));
}

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffNotificationModelCopyWith<$Res> get notification {
  
  return $StaffNotificationModelCopyWith<$Res>(_self.notification, (value) {
    return _then(_self.copyWith(notification: value));
  });
}
}

/// @nodoc


class NotificationOpened implements NotificationEvent {
  const NotificationOpened(this.notification);
  

 final  StaffNotificationModel notification;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationOpenedCopyWith<NotificationOpened> get copyWith => _$NotificationOpenedCopyWithImpl<NotificationOpened>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationOpened&&(identical(other.notification, notification) || other.notification == notification));
}


@override
int get hashCode {
    return Object.hash(runtimeType,notification);
}

@override
String toString() {
    return 'NotificationEvent.opened(notification: $notification)';
}


}

/// @nodoc
abstract mixin class $NotificationOpenedCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory $NotificationOpenedCopyWith(NotificationOpened value, $Res Function(NotificationOpened) _then) = _$NotificationOpenedCopyWithImpl;
@useResult
$Res call({
 StaffNotificationModel notification
});


$StaffNotificationModelCopyWith<$Res> get notification;

}
/// @nodoc
class _$NotificationOpenedCopyWithImpl<$Res>
    implements $NotificationOpenedCopyWith<$Res> {
  _$NotificationOpenedCopyWithImpl(this._self, this._then);

  final NotificationOpened _self;
  final $Res Function(NotificationOpened) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notification = null,}) {
  return _then(NotificationOpened(
null == notification ? _self.notification : notification // ignore: cast_nullable_to_non_nullable
as StaffNotificationModel,
  ));
}

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffNotificationModelCopyWith<$Res> get notification {
  
  return $StaffNotificationModelCopyWith<$Res>(_self.notification, (value) {
    return _then(_self.copyWith(notification: value));
  });
}
}

/// @nodoc


class NotificationAppointmentHandled implements NotificationEvent {
  const NotificationAppointmentHandled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationAppointmentHandled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.appointmentHandled()';
}


}




/// @nodoc


class NotificationMarkAllReadRequested implements NotificationEvent {
  const NotificationMarkAllReadRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationMarkAllReadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.markAllReadRequested()';
}


}




/// @nodoc
mixin _$NotificationState {

 LoadStatus get status; List<StaffNotificationModel> get items;/// Trang kế tiếp cần tải khi cuộn gần cuối (`Paginated.nextPage`).
 int get nextPage; bool get hasMore; bool get isLoadingMore;/// Chỉ thông báo chưa đọc (nhiệm vụ `MICOM_FIX_*` còn mở = chưa đọc).
 bool get unreadOnly; int get unreadCount; String? get errorMessage; int? get openingId;/// Lịch hẹn cần mở (phát MỘT lần; màn hình gọi `appointmentHandled()`).
 AppointmentModel? get appointmentToOpen; String? get message; int get messageSeq;
/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationStateCopyWith<NotificationState> get copyWith => _$NotificationStateCopyWithImpl<NotificationState>(this as NotificationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextPage, _this.nextPage) || other.nextPage == _this.nextPage)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.unreadOnly, _this.unreadOnly) || other.unreadOnly == _this.unreadOnly)&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.openingId, _this.openingId) || other.openingId == _this.openingId)&&(identical(other.appointmentToOpen, _this.appointmentToOpen) || other.appointmentToOpen == _this.appointmentToOpen)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.messageSeq, _this.messageSeq) || other.messageSeq == _this.messageSeq));
}


@override
int get hashCode {
  final _this = this as NotificationState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.items),_this.nextPage,_this.hasMore,_this.isLoadingMore,_this.unreadOnly,_this.unreadCount,_this.errorMessage,_this.openingId,_this.appointmentToOpen,_this.message,_this.messageSeq);
}

@override
String toString() {
  final _this = this as NotificationState;
  return 'NotificationState(status: ${_this.status}, items: ${_this.items}, nextPage: ${_this.nextPage}, hasMore: ${_this.hasMore}, isLoadingMore: ${_this.isLoadingMore}, unreadOnly: ${_this.unreadOnly}, unreadCount: ${_this.unreadCount}, errorMessage: ${_this.errorMessage}, openingId: ${_this.openingId}, appointmentToOpen: ${_this.appointmentToOpen}, message: ${_this.message}, messageSeq: ${_this.messageSeq})';
}


}

/// @nodoc
abstract mixin class $NotificationStateCopyWith<$Res>  {
  factory $NotificationStateCopyWith(NotificationState value, $Res Function(NotificationState) _then) = _$NotificationStateCopyWithImpl;
@useResult
$Res call({
 LoadStatus status, List<StaffNotificationModel> items, int nextPage, bool hasMore, bool isLoadingMore, bool unreadOnly, int unreadCount, String? errorMessage, int? openingId, AppointmentModel? appointmentToOpen, String? message, int messageSeq
});


$AppointmentModelCopyWith<$Res>? get appointmentToOpen;

}
/// @nodoc
class _$NotificationStateCopyWithImpl<$Res>
    implements $NotificationStateCopyWith<$Res> {
  _$NotificationStateCopyWithImpl(this._self, this._then);

  final NotificationState _self;
  final $Res Function(NotificationState) _then;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? items = null,Object? nextPage = null,Object? hasMore = null,Object? isLoadingMore = null,Object? unreadOnly = null,Object? unreadCount = null,Object? errorMessage = freezed,Object? openingId = freezed,Object? appointmentToOpen = freezed,Object? message = freezed,Object? messageSeq = null,}) {
  return _then(NotificationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<StaffNotificationModel>,nextPage: null == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,unreadOnly: null == unreadOnly ? _self.unreadOnly : unreadOnly // ignore: cast_nullable_to_non_nullable
as bool,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,openingId: freezed == openingId ? _self.openingId : openingId // ignore: cast_nullable_to_non_nullable
as int?,appointmentToOpen: freezed == appointmentToOpen ? _self.appointmentToOpen : appointmentToOpen // ignore: cast_nullable_to_non_nullable
as AppointmentModel?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,messageSeq: null == messageSeq ? _self.messageSeq : messageSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppointmentModelCopyWith<$Res>? get appointmentToOpen {
    if (_self.appointmentToOpen == null) {
    return null;
  }

  return $AppointmentModelCopyWith<$Res>(_self.appointmentToOpen!, (value) {
    return _then(_self.copyWith(appointmentToOpen: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationState].
extension NotificationStatePatterns on NotificationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationState value)  $default,){
final _that = this;
switch (_that) {
case _NotificationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationState value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoadStatus status,  List<StaffNotificationModel> items,  int nextPage,  bool hasMore,  bool isLoadingMore,  bool unreadOnly,  int unreadCount,  String? errorMessage,  int? openingId,  AppointmentModel? appointmentToOpen,  String? message,  int messageSeq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
return $default(_that.status,_that.items,_that.nextPage,_that.hasMore,_that.isLoadingMore,_that.unreadOnly,_that.unreadCount,_that.errorMessage,_that.openingId,_that.appointmentToOpen,_that.message,_that.messageSeq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoadStatus status,  List<StaffNotificationModel> items,  int nextPage,  bool hasMore,  bool isLoadingMore,  bool unreadOnly,  int unreadCount,  String? errorMessage,  int? openingId,  AppointmentModel? appointmentToOpen,  String? message,  int messageSeq)  $default,) {final _that = this;
switch (_that) {
case _NotificationState():
return $default(_that.status,_that.items,_that.nextPage,_that.hasMore,_that.isLoadingMore,_that.unreadOnly,_that.unreadCount,_that.errorMessage,_that.openingId,_that.appointmentToOpen,_that.message,_that.messageSeq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoadStatus status,  List<StaffNotificationModel> items,  int nextPage,  bool hasMore,  bool isLoadingMore,  bool unreadOnly,  int unreadCount,  String? errorMessage,  int? openingId,  AppointmentModel? appointmentToOpen,  String? message,  int messageSeq)?  $default,) {final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
return $default(_that.status,_that.items,_that.nextPage,_that.hasMore,_that.isLoadingMore,_that.unreadOnly,_that.unreadCount,_that.errorMessage,_that.openingId,_that.appointmentToOpen,_that.message,_that.messageSeq);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationState extends NotificationState {
  const _NotificationState({this.status = LoadStatus.initial,  List<StaffNotificationModel> items = const [], this.nextPage = 1, this.hasMore = false, this.isLoadingMore = false, this.unreadOnly = false, this.unreadCount = 0, this.errorMessage, this.openingId, this.appointmentToOpen, this.message, this.messageSeq = 0}): _items = items,super._();
  

@override@JsonKey() final  LoadStatus status;
 final  List<StaffNotificationModel> _items;
@override@JsonKey() List<StaffNotificationModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// Trang kế tiếp cần tải khi cuộn gần cuối (`Paginated.nextPage`).
@override@JsonKey() final  int nextPage;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool isLoadingMore;
/// Chỉ thông báo chưa đọc (nhiệm vụ `MICOM_FIX_*` còn mở = chưa đọc).
@override@JsonKey() final  bool unreadOnly;
@override@JsonKey() final  int unreadCount;
@override final  String? errorMessage;
@override final  int? openingId;
/// Lịch hẹn cần mở (phát MỘT lần; màn hình gọi `appointmentHandled()`).
@override final  AppointmentModel? appointmentToOpen;
@override final  String? message;
@override@JsonKey() final  int messageSeq;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationStateCopyWith<_NotificationState> get copyWith => __$NotificationStateCopyWithImpl<_NotificationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.unreadOnly, unreadOnly) || other.unreadOnly == unreadOnly)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.openingId, openingId) || other.openingId == openingId)&&(identical(other.appointmentToOpen, appointmentToOpen) || other.appointmentToOpen == appointmentToOpen)&&(identical(other.message, message) || other.message == message)&&(identical(other.messageSeq, messageSeq) || other.messageSeq == messageSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_items),nextPage,hasMore,isLoadingMore,unreadOnly,unreadCount,errorMessage,openingId,appointmentToOpen,message,messageSeq);
}

@override
String toString() {
    return 'NotificationState(status: $status, items: $items, nextPage: $nextPage, hasMore: $hasMore, isLoadingMore: $isLoadingMore, unreadOnly: $unreadOnly, unreadCount: $unreadCount, errorMessage: $errorMessage, openingId: $openingId, appointmentToOpen: $appointmentToOpen, message: $message, messageSeq: $messageSeq)';
}


}

/// @nodoc
abstract mixin class _$NotificationStateCopyWith<$Res> implements $NotificationStateCopyWith<$Res> {
  factory _$NotificationStateCopyWith(_NotificationState value, $Res Function(_NotificationState) _then) = __$NotificationStateCopyWithImpl;
@override @useResult
$Res call({
 LoadStatus status, List<StaffNotificationModel> items, int nextPage, bool hasMore, bool isLoadingMore, bool unreadOnly, int unreadCount, String? errorMessage, int? openingId, AppointmentModel? appointmentToOpen, String? message, int messageSeq
});


@override $AppointmentModelCopyWith<$Res>? get appointmentToOpen;

}
/// @nodoc
class __$NotificationStateCopyWithImpl<$Res>
    implements _$NotificationStateCopyWith<$Res> {
  __$NotificationStateCopyWithImpl(this._self, this._then);

  final _NotificationState _self;
  final $Res Function(_NotificationState) _then;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? items = null,Object? nextPage = null,Object? hasMore = null,Object? isLoadingMore = null,Object? unreadOnly = null,Object? unreadCount = null,Object? errorMessage = freezed,Object? openingId = freezed,Object? appointmentToOpen = freezed,Object? message = freezed,Object? messageSeq = null,}) {
  return _then(_NotificationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<StaffNotificationModel>,nextPage: null == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,unreadOnly: null == unreadOnly ? _self.unreadOnly : unreadOnly // ignore: cast_nullable_to_non_nullable
as bool,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,openingId: freezed == openingId ? _self.openingId : openingId // ignore: cast_nullable_to_non_nullable
as int?,appointmentToOpen: freezed == appointmentToOpen ? _self.appointmentToOpen : appointmentToOpen // ignore: cast_nullable_to_non_nullable
as AppointmentModel?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,messageSeq: null == messageSeq ? _self.messageSeq : messageSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppointmentModelCopyWith<$Res>? get appointmentToOpen {
    if (_self.appointmentToOpen == null) {
    return null;
  }

  return $AppointmentModelCopyWith<$Res>(_self.appointmentToOpen!, (value) {
    return _then(_self.copyWith(appointmentToOpen: value));
  });
}
}

// dart format on
