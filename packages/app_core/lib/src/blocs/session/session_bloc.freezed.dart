// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionEvent()';
}


}

/// @nodoc
class $SessionEventCopyWith<$Res>  {
$SessionEventCopyWith(SessionEvent _, $Res Function(SessionEvent) __);
}


/// Adds pattern-matching-related methods to [SessionEvent].
extension SessionEventPatterns on SessionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SessionStarted value)?  started,TResult Function( SessionLogoutRequested value)?  logoutRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SessionStarted() when started != null:
return started(_that);case SessionLogoutRequested() when logoutRequested != null:
return logoutRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SessionStarted value)  started,required TResult Function( SessionLogoutRequested value)  logoutRequested,}){
final _that = this;
switch (_that) {
case SessionStarted():
return started(_that);case SessionLogoutRequested():
return logoutRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SessionStarted value)?  started,TResult? Function( SessionLogoutRequested value)?  logoutRequested,}){
final _that = this;
switch (_that) {
case SessionStarted() when started != null:
return started(_that);case SessionLogoutRequested() when logoutRequested != null:
return logoutRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  logoutRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SessionStarted() when started != null:
return started();case SessionLogoutRequested() when logoutRequested != null:
return logoutRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  logoutRequested,}) {final _that = this;
switch (_that) {
case SessionStarted():
return started();case SessionLogoutRequested():
return logoutRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  logoutRequested,}) {final _that = this;
switch (_that) {
case SessionStarted() when started != null:
return started();case SessionLogoutRequested() when logoutRequested != null:
return logoutRequested();case _:
  return null;

}
}

}

/// @nodoc


class SessionStarted implements SessionEvent {
  const SessionStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionEvent.started()';
}


}




/// @nodoc


class SessionLogoutRequested implements SessionEvent {
  const SessionLogoutRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionLogoutRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionEvent.logoutRequested()';
}


}




/// @nodoc
mixin _$SessionState<U> {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionState<U>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionState<$U>()';
}


}

/// @nodoc
class $SessionStateCopyWith<U,$Res>  {
$SessionStateCopyWith(SessionState<U> _, $Res Function(SessionState<U>) __);
}


/// Adds pattern-matching-related methods to [SessionState].
extension SessionStatePatterns<U> on SessionState<U> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SessionUnknown<U> value)?  unknown,TResult Function( SessionAuthenticated<U> value)?  authenticated,TResult Function( SessionUnauthenticated<U> value)?  unauthenticated,TResult Function( SessionExpired<U> value)?  expired,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SessionUnknown() when unknown != null:
return unknown(_that);case SessionAuthenticated() when authenticated != null:
return authenticated(_that);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case SessionExpired() when expired != null:
return expired(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SessionUnknown<U> value)  unknown,required TResult Function( SessionAuthenticated<U> value)  authenticated,required TResult Function( SessionUnauthenticated<U> value)  unauthenticated,required TResult Function( SessionExpired<U> value)  expired,}){
final _that = this;
switch (_that) {
case SessionUnknown():
return unknown(_that);case SessionAuthenticated():
return authenticated(_that);case SessionUnauthenticated():
return unauthenticated(_that);case SessionExpired():
return expired(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SessionUnknown<U> value)?  unknown,TResult? Function( SessionAuthenticated<U> value)?  authenticated,TResult? Function( SessionUnauthenticated<U> value)?  unauthenticated,TResult? Function( SessionExpired<U> value)?  expired,}){
final _that = this;
switch (_that) {
case SessionUnknown() when unknown != null:
return unknown(_that);case SessionAuthenticated() when authenticated != null:
return authenticated(_that);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case SessionExpired() when expired != null:
return expired(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unknown,TResult Function( U user)?  authenticated,TResult Function( bool rejected)?  unauthenticated,TResult Function()?  expired,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SessionUnknown() when unknown != null:
return unknown();case SessionAuthenticated() when authenticated != null:
return authenticated(_that.user);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that.rejected);case SessionExpired() when expired != null:
return expired();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unknown,required TResult Function( U user)  authenticated,required TResult Function( bool rejected)  unauthenticated,required TResult Function()  expired,}) {final _that = this;
switch (_that) {
case SessionUnknown():
return unknown();case SessionAuthenticated():
return authenticated(_that.user);case SessionUnauthenticated():
return unauthenticated(_that.rejected);case SessionExpired():
return expired();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unknown,TResult? Function( U user)?  authenticated,TResult? Function( bool rejected)?  unauthenticated,TResult? Function()?  expired,}) {final _that = this;
switch (_that) {
case SessionUnknown() when unknown != null:
return unknown();case SessionAuthenticated() when authenticated != null:
return authenticated(_that.user);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that.rejected);case SessionExpired() when expired != null:
return expired();case _:
  return null;

}
}

}

/// @nodoc


class SessionUnknown<U> implements SessionState<U> {
  const SessionUnknown();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionUnknown<U>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionState<$U>.unknown()';
}


}




/// @nodoc


class SessionAuthenticated<U> implements SessionState<U> {
  const SessionAuthenticated(this.user);
  

 final  U user;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionAuthenticatedCopyWith<U, SessionAuthenticated<U>> get copyWith => _$SessionAuthenticatedCopyWithImpl<U, SessionAuthenticated<U>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionAuthenticated<U>&&const DeepCollectionEquality().equals(other.user, user));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(user));
}

@override
String toString() {
    return 'SessionState<$U>.authenticated(user: $user)';
}


}

/// @nodoc
abstract mixin class $SessionAuthenticatedCopyWith<U,$Res> implements $SessionStateCopyWith<U, $Res> {
  factory $SessionAuthenticatedCopyWith(SessionAuthenticated<U> value, $Res Function(SessionAuthenticated<U>) _then) = _$SessionAuthenticatedCopyWithImpl;
@useResult
$Res call({
 U user
});




}
/// @nodoc
class _$SessionAuthenticatedCopyWithImpl<U,$Res>
    implements $SessionAuthenticatedCopyWith<U, $Res> {
  _$SessionAuthenticatedCopyWithImpl(this._self, this._then);

  final SessionAuthenticated<U> _self;
  final $Res Function(SessionAuthenticated<U>) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = freezed,}) {
  return _then(SessionAuthenticated<U>(
freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as U,
  ));
}


}

/// @nodoc


class SessionUnauthenticated<U> implements SessionState<U> {
  const SessionUnauthenticated({this.rejected = false});
  

@JsonKey() final  bool rejected;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionUnauthenticatedCopyWith<U, SessionUnauthenticated<U>> get copyWith => _$SessionUnauthenticatedCopyWithImpl<U, SessionUnauthenticated<U>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionUnauthenticated<U>&&(identical(other.rejected, rejected) || other.rejected == rejected));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rejected);
}

@override
String toString() {
    return 'SessionState<$U>.unauthenticated(rejected: $rejected)';
}


}

/// @nodoc
abstract mixin class $SessionUnauthenticatedCopyWith<U,$Res> implements $SessionStateCopyWith<U, $Res> {
  factory $SessionUnauthenticatedCopyWith(SessionUnauthenticated<U> value, $Res Function(SessionUnauthenticated<U>) _then) = _$SessionUnauthenticatedCopyWithImpl;
@useResult
$Res call({
 bool rejected
});




}
/// @nodoc
class _$SessionUnauthenticatedCopyWithImpl<U,$Res>
    implements $SessionUnauthenticatedCopyWith<U, $Res> {
  _$SessionUnauthenticatedCopyWithImpl(this._self, this._then);

  final SessionUnauthenticated<U> _self;
  final $Res Function(SessionUnauthenticated<U>) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rejected = null,}) {
  return _then(SessionUnauthenticated<U>(
rejected: null == rejected ? _self.rejected : rejected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SessionExpired<U> implements SessionState<U> {
  const SessionExpired();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionExpired<U>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionState<$U>.expired()';
}


}




// dart format on
