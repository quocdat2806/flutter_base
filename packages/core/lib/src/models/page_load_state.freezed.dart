// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'page_load_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PageLoadState<T> {

 LoadStatus get status; Paginated<T>? get data; bool get isLoadingMore; Failure? get failure;
/// Create a copy of PageLoadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<T, PageLoadState<T>> get copyWith => _$PageLoadStateCopyWithImpl<T, PageLoadState<T>>(this as PageLoadState<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PageLoadState<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageLoadState<T>&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.data, _this.data) || other.data == _this.data)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as PageLoadState<T>;
  return Object.hash(runtimeType,_this.status,_this.data,_this.isLoadingMore,_this.failure);
}

@override
String toString() {
  final _this = this as PageLoadState<T>;
  return 'PageLoadState<$T>(status: ${_this.status}, data: ${_this.data}, isLoadingMore: ${_this.isLoadingMore}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $PageLoadStateCopyWith<T,$Res>  {
  factory $PageLoadStateCopyWith(PageLoadState<T> value, $Res Function(PageLoadState<T>) _then) = _$PageLoadStateCopyWithImpl;
@useResult
$Res call({
 LoadStatus status, Paginated<T>? data, bool isLoadingMore, Failure? failure
});


$PaginatedCopyWith<T, $Res>? get data;

}
/// @nodoc
class _$PageLoadStateCopyWithImpl<T,$Res>
    implements $PageLoadStateCopyWith<T, $Res> {
  _$PageLoadStateCopyWithImpl(this._self, this._then);

  final PageLoadState<T> _self;
  final $Res Function(PageLoadState<T>) _then;

/// Create a copy of PageLoadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? data = freezed,Object? isLoadingMore = null,Object? failure = freezed,}) {
  return _then(PageLoadState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Paginated<T>?,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of PageLoadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginatedCopyWith<T, $Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $PaginatedCopyWith<T, $Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [PageLoadState].
extension PageLoadStatePatterns<T> on PageLoadState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageLoadState<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageLoadState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageLoadState<T> value)  $default,){
final _that = this;
switch (_that) {
case _PageLoadState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageLoadState<T> value)?  $default,){
final _that = this;
switch (_that) {
case _PageLoadState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoadStatus status,  Paginated<T>? data,  bool isLoadingMore,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PageLoadState() when $default != null:
return $default(_that.status,_that.data,_that.isLoadingMore,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoadStatus status,  Paginated<T>? data,  bool isLoadingMore,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _PageLoadState():
return $default(_that.status,_that.data,_that.isLoadingMore,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoadStatus status,  Paginated<T>? data,  bool isLoadingMore,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _PageLoadState() when $default != null:
return $default(_that.status,_that.data,_that.isLoadingMore,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _PageLoadState<T> extends PageLoadState<T> {
  const _PageLoadState({this.status = LoadStatus.initial, this.data, this.isLoadingMore = false, this.failure}): super._();
  

@override@JsonKey() final  LoadStatus status;
@override final  Paginated<T>? data;
@override@JsonKey() final  bool isLoadingMore;
@override final  Failure? failure;

/// Create a copy of PageLoadState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageLoadStateCopyWith<T, _PageLoadState<T>> get copyWith => __$PageLoadStateCopyWithImpl<T, _PageLoadState<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageLoadState<T>&&(identical(other.status, status) || other.status == status)&&(identical(other.data, data) || other.data == data)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,data,isLoadingMore,failure);
}

@override
String toString() {
    return 'PageLoadState<$T>(status: $status, data: $data, isLoadingMore: $isLoadingMore, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$PageLoadStateCopyWith<T,$Res> implements $PageLoadStateCopyWith<T, $Res> {
  factory _$PageLoadStateCopyWith(_PageLoadState<T> value, $Res Function(_PageLoadState<T>) _then) = __$PageLoadStateCopyWithImpl;
@override @useResult
$Res call({
 LoadStatus status, Paginated<T>? data, bool isLoadingMore, Failure? failure
});


@override $PaginatedCopyWith<T, $Res>? get data;

}
/// @nodoc
class __$PageLoadStateCopyWithImpl<T,$Res>
    implements _$PageLoadStateCopyWith<T, $Res> {
  __$PageLoadStateCopyWithImpl(this._self, this._then);

  final _PageLoadState<T> _self;
  final $Res Function(_PageLoadState<T>) _then;

/// Create a copy of PageLoadState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? data = freezed,Object? isLoadingMore = null,Object? failure = freezed,}) {
  return _then(_PageLoadState<T>(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadStatus,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Paginated<T>?,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of PageLoadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginatedCopyWith<T, $Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $PaginatedCopyWith<T, $Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
