// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cskh_appointment_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CskhAppointmentListEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhAppointmentListEvent()';
}


}

/// @nodoc
class $CskhAppointmentListEventCopyWith<$Res>  {
$CskhAppointmentListEventCopyWith(CskhAppointmentListEvent _, $Res Function(CskhAppointmentListEvent) __);
}


/// Adds pattern-matching-related methods to [CskhAppointmentListEvent].
extension CskhAppointmentListEventPatterns on CskhAppointmentListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CskhAppointmentListStarted value)?  started,TResult Function( CskhAppointmentListFacilitySelected value)?  facilitySelected,TResult Function( CskhAppointmentListFilterApplied value)?  filterApplied,TResult Function( CskhAppointmentListSearchChanged value)?  searchChanged,TResult Function( CskhAppointmentListRefreshRequested value)?  refreshRequested,TResult Function( CskhAppointmentListMoreRequested value)?  moreRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CskhAppointmentListStarted() when started != null:
return started(_that);case CskhAppointmentListFacilitySelected() when facilitySelected != null:
return facilitySelected(_that);case CskhAppointmentListFilterApplied() when filterApplied != null:
return filterApplied(_that);case CskhAppointmentListSearchChanged() when searchChanged != null:
return searchChanged(_that);case CskhAppointmentListRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case CskhAppointmentListMoreRequested() when moreRequested != null:
return moreRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CskhAppointmentListStarted value)  started,required TResult Function( CskhAppointmentListFacilitySelected value)  facilitySelected,required TResult Function( CskhAppointmentListFilterApplied value)  filterApplied,required TResult Function( CskhAppointmentListSearchChanged value)  searchChanged,required TResult Function( CskhAppointmentListRefreshRequested value)  refreshRequested,required TResult Function( CskhAppointmentListMoreRequested value)  moreRequested,}){
final _that = this;
switch (_that) {
case CskhAppointmentListStarted():
return started(_that);case CskhAppointmentListFacilitySelected():
return facilitySelected(_that);case CskhAppointmentListFilterApplied():
return filterApplied(_that);case CskhAppointmentListSearchChanged():
return searchChanged(_that);case CskhAppointmentListRefreshRequested():
return refreshRequested(_that);case CskhAppointmentListMoreRequested():
return moreRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CskhAppointmentListStarted value)?  started,TResult? Function( CskhAppointmentListFacilitySelected value)?  facilitySelected,TResult? Function( CskhAppointmentListFilterApplied value)?  filterApplied,TResult? Function( CskhAppointmentListSearchChanged value)?  searchChanged,TResult? Function( CskhAppointmentListRefreshRequested value)?  refreshRequested,TResult? Function( CskhAppointmentListMoreRequested value)?  moreRequested,}){
final _that = this;
switch (_that) {
case CskhAppointmentListStarted() when started != null:
return started(_that);case CskhAppointmentListFacilitySelected() when facilitySelected != null:
return facilitySelected(_that);case CskhAppointmentListFilterApplied() when filterApplied != null:
return filterApplied(_that);case CskhAppointmentListSearchChanged() when searchChanged != null:
return searchChanged(_that);case CskhAppointmentListRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case CskhAppointmentListMoreRequested() when moreRequested != null:
return moreRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( FacilityModel? facility,  CskhAppointmentFilter? filter)?  facilitySelected,TResult Function( CskhAppointmentFilter filter)?  filterApplied,TResult Function( String query)?  searchChanged,TResult Function()?  refreshRequested,TResult Function()?  moreRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CskhAppointmentListStarted() when started != null:
return started();case CskhAppointmentListFacilitySelected() when facilitySelected != null:
return facilitySelected(_that.facility,_that.filter);case CskhAppointmentListFilterApplied() when filterApplied != null:
return filterApplied(_that.filter);case CskhAppointmentListSearchChanged() when searchChanged != null:
return searchChanged(_that.query);case CskhAppointmentListRefreshRequested() when refreshRequested != null:
return refreshRequested();case CskhAppointmentListMoreRequested() when moreRequested != null:
return moreRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( FacilityModel? facility,  CskhAppointmentFilter? filter)  facilitySelected,required TResult Function( CskhAppointmentFilter filter)  filterApplied,required TResult Function( String query)  searchChanged,required TResult Function()  refreshRequested,required TResult Function()  moreRequested,}) {final _that = this;
switch (_that) {
case CskhAppointmentListStarted():
return started();case CskhAppointmentListFacilitySelected():
return facilitySelected(_that.facility,_that.filter);case CskhAppointmentListFilterApplied():
return filterApplied(_that.filter);case CskhAppointmentListSearchChanged():
return searchChanged(_that.query);case CskhAppointmentListRefreshRequested():
return refreshRequested();case CskhAppointmentListMoreRequested():
return moreRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( FacilityModel? facility,  CskhAppointmentFilter? filter)?  facilitySelected,TResult? Function( CskhAppointmentFilter filter)?  filterApplied,TResult? Function( String query)?  searchChanged,TResult? Function()?  refreshRequested,TResult? Function()?  moreRequested,}) {final _that = this;
switch (_that) {
case CskhAppointmentListStarted() when started != null:
return started();case CskhAppointmentListFacilitySelected() when facilitySelected != null:
return facilitySelected(_that.facility,_that.filter);case CskhAppointmentListFilterApplied() when filterApplied != null:
return filterApplied(_that.filter);case CskhAppointmentListSearchChanged() when searchChanged != null:
return searchChanged(_that.query);case CskhAppointmentListRefreshRequested() when refreshRequested != null:
return refreshRequested();case CskhAppointmentListMoreRequested() when moreRequested != null:
return moreRequested();case _:
  return null;

}
}

}

/// @nodoc


class CskhAppointmentListStarted implements CskhAppointmentListEvent {
  const CskhAppointmentListStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentListStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhAppointmentListEvent.started()';
}


}




/// @nodoc


class CskhAppointmentListFacilitySelected implements CskhAppointmentListEvent {
  const CskhAppointmentListFacilitySelected(this.facility, {this.filter});
  

 final  FacilityModel? facility;
 final  CskhAppointmentFilter? filter;

/// Create a copy of CskhAppointmentListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhAppointmentListFacilitySelectedCopyWith<CskhAppointmentListFacilitySelected> get copyWith => _$CskhAppointmentListFacilitySelectedCopyWithImpl<CskhAppointmentListFacilitySelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentListFacilitySelected&&(identical(other.facility, facility) || other.facility == facility)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,facility,filter);
}

@override
String toString() {
    return 'CskhAppointmentListEvent.facilitySelected(facility: $facility, filter: $filter)';
}


}

/// @nodoc
abstract mixin class $CskhAppointmentListFacilitySelectedCopyWith<$Res> implements $CskhAppointmentListEventCopyWith<$Res> {
  factory $CskhAppointmentListFacilitySelectedCopyWith(CskhAppointmentListFacilitySelected value, $Res Function(CskhAppointmentListFacilitySelected) _then) = _$CskhAppointmentListFacilitySelectedCopyWithImpl;
@useResult
$Res call({
 FacilityModel? facility, CskhAppointmentFilter? filter
});


$FacilityModelCopyWith<$Res>? get facility;$CskhAppointmentFilterCopyWith<$Res>? get filter;

}
/// @nodoc
class _$CskhAppointmentListFacilitySelectedCopyWithImpl<$Res>
    implements $CskhAppointmentListFacilitySelectedCopyWith<$Res> {
  _$CskhAppointmentListFacilitySelectedCopyWithImpl(this._self, this._then);

  final CskhAppointmentListFacilitySelected _self;
  final $Res Function(CskhAppointmentListFacilitySelected) _then;

/// Create a copy of CskhAppointmentListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? facility = freezed,Object? filter = freezed,}) {
  return _then(CskhAppointmentListFacilitySelected(
freezed == facility ? _self.facility : facility // ignore: cast_nullable_to_non_nullable
as FacilityModel?,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CskhAppointmentFilter?,
  ));
}

/// Create a copy of CskhAppointmentListEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FacilityModelCopyWith<$Res>? get facility {
    if (_self.facility == null) {
    return null;
  }

  return $FacilityModelCopyWith<$Res>(_self.facility!, (value) {
    return _then(_self.copyWith(facility: value));
  });
}/// Create a copy of CskhAppointmentListEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CskhAppointmentFilterCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $CskhAppointmentFilterCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

/// @nodoc


class CskhAppointmentListFilterApplied implements CskhAppointmentListEvent {
  const CskhAppointmentListFilterApplied(this.filter);
  

 final  CskhAppointmentFilter filter;

/// Create a copy of CskhAppointmentListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhAppointmentListFilterAppliedCopyWith<CskhAppointmentListFilterApplied> get copyWith => _$CskhAppointmentListFilterAppliedCopyWithImpl<CskhAppointmentListFilterApplied>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentListFilterApplied&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter);
}

@override
String toString() {
    return 'CskhAppointmentListEvent.filterApplied(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $CskhAppointmentListFilterAppliedCopyWith<$Res> implements $CskhAppointmentListEventCopyWith<$Res> {
  factory $CskhAppointmentListFilterAppliedCopyWith(CskhAppointmentListFilterApplied value, $Res Function(CskhAppointmentListFilterApplied) _then) = _$CskhAppointmentListFilterAppliedCopyWithImpl;
@useResult
$Res call({
 CskhAppointmentFilter filter
});


$CskhAppointmentFilterCopyWith<$Res> get filter;

}
/// @nodoc
class _$CskhAppointmentListFilterAppliedCopyWithImpl<$Res>
    implements $CskhAppointmentListFilterAppliedCopyWith<$Res> {
  _$CskhAppointmentListFilterAppliedCopyWithImpl(this._self, this._then);

  final CskhAppointmentListFilterApplied _self;
  final $Res Function(CskhAppointmentListFilterApplied) _then;

/// Create a copy of CskhAppointmentListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(CskhAppointmentListFilterApplied(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CskhAppointmentFilter,
  ));
}

/// Create a copy of CskhAppointmentListEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CskhAppointmentFilterCopyWith<$Res> get filter {
  
  return $CskhAppointmentFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

/// @nodoc


class CskhAppointmentListSearchChanged implements CskhAppointmentListEvent {
  const CskhAppointmentListSearchChanged(this.query);
  

 final  String query;

/// Create a copy of CskhAppointmentListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhAppointmentListSearchChangedCopyWith<CskhAppointmentListSearchChanged> get copyWith => _$CskhAppointmentListSearchChangedCopyWithImpl<CskhAppointmentListSearchChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentListSearchChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'CskhAppointmentListEvent.searchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $CskhAppointmentListSearchChangedCopyWith<$Res> implements $CskhAppointmentListEventCopyWith<$Res> {
  factory $CskhAppointmentListSearchChangedCopyWith(CskhAppointmentListSearchChanged value, $Res Function(CskhAppointmentListSearchChanged) _then) = _$CskhAppointmentListSearchChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$CskhAppointmentListSearchChangedCopyWithImpl<$Res>
    implements $CskhAppointmentListSearchChangedCopyWith<$Res> {
  _$CskhAppointmentListSearchChangedCopyWithImpl(this._self, this._then);

  final CskhAppointmentListSearchChanged _self;
  final $Res Function(CskhAppointmentListSearchChanged) _then;

/// Create a copy of CskhAppointmentListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(CskhAppointmentListSearchChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CskhAppointmentListRefreshRequested implements CskhAppointmentListEvent {
  const CskhAppointmentListRefreshRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentListRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhAppointmentListEvent.refreshRequested()';
}


}




/// @nodoc


class CskhAppointmentListMoreRequested implements CskhAppointmentListEvent {
  const CskhAppointmentListMoreRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentListMoreRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhAppointmentListEvent.moreRequested()';
}


}




/// @nodoc
mixin _$CskhAppointmentListState {

 PageLoadState<FacilityModel> get facilities;/// `null`: all facilities.
 FacilityModel? get facility; CskhAppointmentFilter get filter; String get search; PageLoadState<AppointmentModel> get appointments;
/// Create a copy of CskhAppointmentListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhAppointmentListStateCopyWith<CskhAppointmentListState> get copyWith => _$CskhAppointmentListStateCopyWithImpl<CskhAppointmentListState>(this as CskhAppointmentListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CskhAppointmentListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentListState&&(identical(other.facilities, _this.facilities) || other.facilities == _this.facilities)&&(identical(other.facility, _this.facility) || other.facility == _this.facility)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.appointments, _this.appointments) || other.appointments == _this.appointments));
}


@override
int get hashCode {
  final _this = this as CskhAppointmentListState;
  return Object.hash(runtimeType,_this.facilities,_this.facility,_this.filter,_this.search,_this.appointments);
}

@override
String toString() {
  final _this = this as CskhAppointmentListState;
  return 'CskhAppointmentListState(facilities: ${_this.facilities}, facility: ${_this.facility}, filter: ${_this.filter}, search: ${_this.search}, appointments: ${_this.appointments})';
}


}

/// @nodoc
abstract mixin class $CskhAppointmentListStateCopyWith<$Res>  {
  factory $CskhAppointmentListStateCopyWith(CskhAppointmentListState value, $Res Function(CskhAppointmentListState) _then) = _$CskhAppointmentListStateCopyWithImpl;
@useResult
$Res call({
 PageLoadState<FacilityModel> facilities, FacilityModel? facility, CskhAppointmentFilter filter, String search, PageLoadState<AppointmentModel> appointments
});


$PageLoadStateCopyWith<FacilityModel, $Res> get facilities;$FacilityModelCopyWith<$Res>? get facility;$CskhAppointmentFilterCopyWith<$Res> get filter;$PageLoadStateCopyWith<AppointmentModel, $Res> get appointments;

}
/// @nodoc
class _$CskhAppointmentListStateCopyWithImpl<$Res>
    implements $CskhAppointmentListStateCopyWith<$Res> {
  _$CskhAppointmentListStateCopyWithImpl(this._self, this._then);

  final CskhAppointmentListState _self;
  final $Res Function(CskhAppointmentListState) _then;

/// Create a copy of CskhAppointmentListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? facilities = null,Object? facility = freezed,Object? filter = null,Object? search = null,Object? appointments = null,}) {
  return _then(CskhAppointmentListState(
facilities: null == facilities ? _self.facilities : facilities // ignore: cast_nullable_to_non_nullable
as PageLoadState<FacilityModel>,facility: freezed == facility ? _self.facility : facility // ignore: cast_nullable_to_non_nullable
as FacilityModel?,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CskhAppointmentFilter,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,appointments: null == appointments ? _self.appointments : appointments // ignore: cast_nullable_to_non_nullable
as PageLoadState<AppointmentModel>,
  ));
}
/// Create a copy of CskhAppointmentListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<FacilityModel, $Res> get facilities {
  
  return $PageLoadStateCopyWith<FacilityModel, $Res>(_self.facilities, (value) {
    return _then(_self.copyWith(facilities: value));
  });
}/// Create a copy of CskhAppointmentListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FacilityModelCopyWith<$Res>? get facility {
    if (_self.facility == null) {
    return null;
  }

  return $FacilityModelCopyWith<$Res>(_self.facility!, (value) {
    return _then(_self.copyWith(facility: value));
  });
}/// Create a copy of CskhAppointmentListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CskhAppointmentFilterCopyWith<$Res> get filter {
  
  return $CskhAppointmentFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of CskhAppointmentListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<AppointmentModel, $Res> get appointments {
  
  return $PageLoadStateCopyWith<AppointmentModel, $Res>(_self.appointments, (value) {
    return _then(_self.copyWith(appointments: value));
  });
}
}


/// Adds pattern-matching-related methods to [CskhAppointmentListState].
extension CskhAppointmentListStatePatterns on CskhAppointmentListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CskhAppointmentListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CskhAppointmentListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CskhAppointmentListState value)  $default,){
final _that = this;
switch (_that) {
case _CskhAppointmentListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CskhAppointmentListState value)?  $default,){
final _that = this;
switch (_that) {
case _CskhAppointmentListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PageLoadState<FacilityModel> facilities,  FacilityModel? facility,  CskhAppointmentFilter filter,  String search,  PageLoadState<AppointmentModel> appointments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CskhAppointmentListState() when $default != null:
return $default(_that.facilities,_that.facility,_that.filter,_that.search,_that.appointments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PageLoadState<FacilityModel> facilities,  FacilityModel? facility,  CskhAppointmentFilter filter,  String search,  PageLoadState<AppointmentModel> appointments)  $default,) {final _that = this;
switch (_that) {
case _CskhAppointmentListState():
return $default(_that.facilities,_that.facility,_that.filter,_that.search,_that.appointments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PageLoadState<FacilityModel> facilities,  FacilityModel? facility,  CskhAppointmentFilter filter,  String search,  PageLoadState<AppointmentModel> appointments)?  $default,) {final _that = this;
switch (_that) {
case _CskhAppointmentListState() when $default != null:
return $default(_that.facilities,_that.facility,_that.filter,_that.search,_that.appointments);case _:
  return null;

}
}

}

/// @nodoc


class _CskhAppointmentListState implements CskhAppointmentListState {
  const _CskhAppointmentListState({this.facilities = const PageLoadState<FacilityModel>(), this.facility, this.filter = const CskhAppointmentFilter(), this.search = '', this.appointments = const PageLoadState<AppointmentModel>()});
  

@override@JsonKey() final  PageLoadState<FacilityModel> facilities;
/// `null`: all facilities.
@override final  FacilityModel? facility;
@override@JsonKey() final  CskhAppointmentFilter filter;
@override@JsonKey() final  String search;
@override@JsonKey() final  PageLoadState<AppointmentModel> appointments;

/// Create a copy of CskhAppointmentListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CskhAppointmentListStateCopyWith<_CskhAppointmentListState> get copyWith => __$CskhAppointmentListStateCopyWithImpl<_CskhAppointmentListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CskhAppointmentListState&&(identical(other.facilities, facilities) || other.facilities == facilities)&&(identical(other.facility, facility) || other.facility == facility)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.search, search) || other.search == search)&&(identical(other.appointments, appointments) || other.appointments == appointments));
}


@override
int get hashCode {
    return Object.hash(runtimeType,facilities,facility,filter,search,appointments);
}

@override
String toString() {
    return 'CskhAppointmentListState(facilities: $facilities, facility: $facility, filter: $filter, search: $search, appointments: $appointments)';
}


}

/// @nodoc
abstract mixin class _$CskhAppointmentListStateCopyWith<$Res> implements $CskhAppointmentListStateCopyWith<$Res> {
  factory _$CskhAppointmentListStateCopyWith(_CskhAppointmentListState value, $Res Function(_CskhAppointmentListState) _then) = __$CskhAppointmentListStateCopyWithImpl;
@override @useResult
$Res call({
 PageLoadState<FacilityModel> facilities, FacilityModel? facility, CskhAppointmentFilter filter, String search, PageLoadState<AppointmentModel> appointments
});


@override $PageLoadStateCopyWith<FacilityModel, $Res> get facilities;@override $FacilityModelCopyWith<$Res>? get facility;@override $CskhAppointmentFilterCopyWith<$Res> get filter;@override $PageLoadStateCopyWith<AppointmentModel, $Res> get appointments;

}
/// @nodoc
class __$CskhAppointmentListStateCopyWithImpl<$Res>
    implements _$CskhAppointmentListStateCopyWith<$Res> {
  __$CskhAppointmentListStateCopyWithImpl(this._self, this._then);

  final _CskhAppointmentListState _self;
  final $Res Function(_CskhAppointmentListState) _then;

/// Create a copy of CskhAppointmentListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? facilities = null,Object? facility = freezed,Object? filter = null,Object? search = null,Object? appointments = null,}) {
  return _then(_CskhAppointmentListState(
facilities: null == facilities ? _self.facilities : facilities // ignore: cast_nullable_to_non_nullable
as PageLoadState<FacilityModel>,facility: freezed == facility ? _self.facility : facility // ignore: cast_nullable_to_non_nullable
as FacilityModel?,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CskhAppointmentFilter,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,appointments: null == appointments ? _self.appointments : appointments // ignore: cast_nullable_to_non_nullable
as PageLoadState<AppointmentModel>,
  ));
}

/// Create a copy of CskhAppointmentListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<FacilityModel, $Res> get facilities {
  
  return $PageLoadStateCopyWith<FacilityModel, $Res>(_self.facilities, (value) {
    return _then(_self.copyWith(facilities: value));
  });
}/// Create a copy of CskhAppointmentListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FacilityModelCopyWith<$Res>? get facility {
    if (_self.facility == null) {
    return null;
  }

  return $FacilityModelCopyWith<$Res>(_self.facility!, (value) {
    return _then(_self.copyWith(facility: value));
  });
}/// Create a copy of CskhAppointmentListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CskhAppointmentFilterCopyWith<$Res> get filter {
  
  return $CskhAppointmentFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of CskhAppointmentListState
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
