// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cskh_filter_options_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CskhFilterOptionsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhFilterOptionsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhFilterOptionsEvent()';
}


}

/// @nodoc
class $CskhFilterOptionsEventCopyWith<$Res>  {
$CskhFilterOptionsEventCopyWith(CskhFilterOptionsEvent _, $Res Function(CskhFilterOptionsEvent) __);
}


/// Adds pattern-matching-related methods to [CskhFilterOptionsEvent].
extension CskhFilterOptionsEventPatterns on CskhFilterOptionsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CskhFilterOptionsFacilityChanged value)?  facilityChanged,TResult Function( CskhFilterOptionsReloadRequested value)?  reloadRequested,TResult Function( CskhFilterOptionsMoreRequested value)?  moreRequested,TResult Function( CskhFilterOptionsStaffRequested value)?  staffRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CskhFilterOptionsFacilityChanged() when facilityChanged != null:
return facilityChanged(_that);case CskhFilterOptionsReloadRequested() when reloadRequested != null:
return reloadRequested(_that);case CskhFilterOptionsMoreRequested() when moreRequested != null:
return moreRequested(_that);case CskhFilterOptionsStaffRequested() when staffRequested != null:
return staffRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CskhFilterOptionsFacilityChanged value)  facilityChanged,required TResult Function( CskhFilterOptionsReloadRequested value)  reloadRequested,required TResult Function( CskhFilterOptionsMoreRequested value)  moreRequested,required TResult Function( CskhFilterOptionsStaffRequested value)  staffRequested,}){
final _that = this;
switch (_that) {
case CskhFilterOptionsFacilityChanged():
return facilityChanged(_that);case CskhFilterOptionsReloadRequested():
return reloadRequested(_that);case CskhFilterOptionsMoreRequested():
return moreRequested(_that);case CskhFilterOptionsStaffRequested():
return staffRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CskhFilterOptionsFacilityChanged value)?  facilityChanged,TResult? Function( CskhFilterOptionsReloadRequested value)?  reloadRequested,TResult? Function( CskhFilterOptionsMoreRequested value)?  moreRequested,TResult? Function( CskhFilterOptionsStaffRequested value)?  staffRequested,}){
final _that = this;
switch (_that) {
case CskhFilterOptionsFacilityChanged() when facilityChanged != null:
return facilityChanged(_that);case CskhFilterOptionsReloadRequested() when reloadRequested != null:
return reloadRequested(_that);case CskhFilterOptionsMoreRequested() when moreRequested != null:
return moreRequested(_that);case CskhFilterOptionsStaffRequested() when staffRequested != null:
return staffRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int? facilityId)?  facilityChanged,TResult Function( FilterOptionList list)?  reloadRequested,TResult Function( FilterOptionList list)?  moreRequested,TResult Function()?  staffRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CskhFilterOptionsFacilityChanged() when facilityChanged != null:
return facilityChanged(_that.facilityId);case CskhFilterOptionsReloadRequested() when reloadRequested != null:
return reloadRequested(_that.list);case CskhFilterOptionsMoreRequested() when moreRequested != null:
return moreRequested(_that.list);case CskhFilterOptionsStaffRequested() when staffRequested != null:
return staffRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int? facilityId)  facilityChanged,required TResult Function( FilterOptionList list)  reloadRequested,required TResult Function( FilterOptionList list)  moreRequested,required TResult Function()  staffRequested,}) {final _that = this;
switch (_that) {
case CskhFilterOptionsFacilityChanged():
return facilityChanged(_that.facilityId);case CskhFilterOptionsReloadRequested():
return reloadRequested(_that.list);case CskhFilterOptionsMoreRequested():
return moreRequested(_that.list);case CskhFilterOptionsStaffRequested():
return staffRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int? facilityId)?  facilityChanged,TResult? Function( FilterOptionList list)?  reloadRequested,TResult? Function( FilterOptionList list)?  moreRequested,TResult? Function()?  staffRequested,}) {final _that = this;
switch (_that) {
case CskhFilterOptionsFacilityChanged() when facilityChanged != null:
return facilityChanged(_that.facilityId);case CskhFilterOptionsReloadRequested() when reloadRequested != null:
return reloadRequested(_that.list);case CskhFilterOptionsMoreRequested() when moreRequested != null:
return moreRequested(_that.list);case CskhFilterOptionsStaffRequested() when staffRequested != null:
return staffRequested();case _:
  return null;

}
}

}

/// @nodoc


class CskhFilterOptionsFacilityChanged implements CskhFilterOptionsEvent {
  const CskhFilterOptionsFacilityChanged(this.facilityId);
  

 final  int? facilityId;

/// Create a copy of CskhFilterOptionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhFilterOptionsFacilityChangedCopyWith<CskhFilterOptionsFacilityChanged> get copyWith => _$CskhFilterOptionsFacilityChangedCopyWithImpl<CskhFilterOptionsFacilityChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhFilterOptionsFacilityChanged&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,facilityId);
}

@override
String toString() {
    return 'CskhFilterOptionsEvent.facilityChanged(facilityId: $facilityId)';
}


}

/// @nodoc
abstract mixin class $CskhFilterOptionsFacilityChangedCopyWith<$Res> implements $CskhFilterOptionsEventCopyWith<$Res> {
  factory $CskhFilterOptionsFacilityChangedCopyWith(CskhFilterOptionsFacilityChanged value, $Res Function(CskhFilterOptionsFacilityChanged) _then) = _$CskhFilterOptionsFacilityChangedCopyWithImpl;
@useResult
$Res call({
 int? facilityId
});




}
/// @nodoc
class _$CskhFilterOptionsFacilityChangedCopyWithImpl<$Res>
    implements $CskhFilterOptionsFacilityChangedCopyWith<$Res> {
  _$CskhFilterOptionsFacilityChangedCopyWithImpl(this._self, this._then);

  final CskhFilterOptionsFacilityChanged _self;
  final $Res Function(CskhFilterOptionsFacilityChanged) _then;

/// Create a copy of CskhFilterOptionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? facilityId = freezed,}) {
  return _then(CskhFilterOptionsFacilityChanged(
freezed == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class CskhFilterOptionsReloadRequested implements CskhFilterOptionsEvent {
  const CskhFilterOptionsReloadRequested(this.list);
  

 final  FilterOptionList list;

/// Create a copy of CskhFilterOptionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhFilterOptionsReloadRequestedCopyWith<CskhFilterOptionsReloadRequested> get copyWith => _$CskhFilterOptionsReloadRequestedCopyWithImpl<CskhFilterOptionsReloadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhFilterOptionsReloadRequested&&(identical(other.list, list) || other.list == list));
}


@override
int get hashCode {
    return Object.hash(runtimeType,list);
}

@override
String toString() {
    return 'CskhFilterOptionsEvent.reloadRequested(list: $list)';
}


}

/// @nodoc
abstract mixin class $CskhFilterOptionsReloadRequestedCopyWith<$Res> implements $CskhFilterOptionsEventCopyWith<$Res> {
  factory $CskhFilterOptionsReloadRequestedCopyWith(CskhFilterOptionsReloadRequested value, $Res Function(CskhFilterOptionsReloadRequested) _then) = _$CskhFilterOptionsReloadRequestedCopyWithImpl;
@useResult
$Res call({
 FilterOptionList list
});




}
/// @nodoc
class _$CskhFilterOptionsReloadRequestedCopyWithImpl<$Res>
    implements $CskhFilterOptionsReloadRequestedCopyWith<$Res> {
  _$CskhFilterOptionsReloadRequestedCopyWithImpl(this._self, this._then);

  final CskhFilterOptionsReloadRequested _self;
  final $Res Function(CskhFilterOptionsReloadRequested) _then;

/// Create a copy of CskhFilterOptionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? list = null,}) {
  return _then(CskhFilterOptionsReloadRequested(
null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as FilterOptionList,
  ));
}


}

/// @nodoc


class CskhFilterOptionsMoreRequested implements CskhFilterOptionsEvent {
  const CskhFilterOptionsMoreRequested(this.list);
  

 final  FilterOptionList list;

/// Create a copy of CskhFilterOptionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhFilterOptionsMoreRequestedCopyWith<CskhFilterOptionsMoreRequested> get copyWith => _$CskhFilterOptionsMoreRequestedCopyWithImpl<CskhFilterOptionsMoreRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhFilterOptionsMoreRequested&&(identical(other.list, list) || other.list == list));
}


@override
int get hashCode {
    return Object.hash(runtimeType,list);
}

@override
String toString() {
    return 'CskhFilterOptionsEvent.moreRequested(list: $list)';
}


}

/// @nodoc
abstract mixin class $CskhFilterOptionsMoreRequestedCopyWith<$Res> implements $CskhFilterOptionsEventCopyWith<$Res> {
  factory $CskhFilterOptionsMoreRequestedCopyWith(CskhFilterOptionsMoreRequested value, $Res Function(CskhFilterOptionsMoreRequested) _then) = _$CskhFilterOptionsMoreRequestedCopyWithImpl;
@useResult
$Res call({
 FilterOptionList list
});




}
/// @nodoc
class _$CskhFilterOptionsMoreRequestedCopyWithImpl<$Res>
    implements $CskhFilterOptionsMoreRequestedCopyWith<$Res> {
  _$CskhFilterOptionsMoreRequestedCopyWithImpl(this._self, this._then);

  final CskhFilterOptionsMoreRequested _self;
  final $Res Function(CskhFilterOptionsMoreRequested) _then;

/// Create a copy of CskhFilterOptionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? list = null,}) {
  return _then(CskhFilterOptionsMoreRequested(
null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as FilterOptionList,
  ));
}


}

/// @nodoc


class CskhFilterOptionsStaffRequested implements CskhFilterOptionsEvent {
  const CskhFilterOptionsStaffRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhFilterOptionsStaffRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CskhFilterOptionsEvent.staffRequested()';
}


}




/// @nodoc
mixin _$CskhFilterOptionsState {

 int? get facilityId; PageLoadState<SpecialtyModel> get specialties; PageLoadState<MedicalServiceModel> get services; PageLoadState<DoctorModel> get doctors; LoadStatus get staffStatus; List<StaffOptionModel> get staff; Failure? get staffFailure;
/// Create a copy of CskhFilterOptionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhFilterOptionsStateCopyWith<CskhFilterOptionsState> get copyWith => _$CskhFilterOptionsStateCopyWithImpl<CskhFilterOptionsState>(this as CskhFilterOptionsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CskhFilterOptionsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhFilterOptionsState&&(identical(other.facilityId, _this.facilityId) || other.facilityId == _this.facilityId)&&(identical(other.specialties, _this.specialties) || other.specialties == _this.specialties)&&(identical(other.services, _this.services) || other.services == _this.services)&&(identical(other.doctors, _this.doctors) || other.doctors == _this.doctors)&&(identical(other.staffStatus, _this.staffStatus) || other.staffStatus == _this.staffStatus)&&const DeepCollectionEquality().equals(other.staff, _this.staff)&&(identical(other.staffFailure, _this.staffFailure) || other.staffFailure == _this.staffFailure));
}


@override
int get hashCode {
  final _this = this as CskhFilterOptionsState;
  return Object.hash(runtimeType,_this.facilityId,_this.specialties,_this.services,_this.doctors,_this.staffStatus,const DeepCollectionEquality().hash(_this.staff),_this.staffFailure);
}

@override
String toString() {
  final _this = this as CskhFilterOptionsState;
  return 'CskhFilterOptionsState(facilityId: ${_this.facilityId}, specialties: ${_this.specialties}, services: ${_this.services}, doctors: ${_this.doctors}, staffStatus: ${_this.staffStatus}, staff: ${_this.staff}, staffFailure: ${_this.staffFailure})';
}


}

/// @nodoc
abstract mixin class $CskhFilterOptionsStateCopyWith<$Res>  {
  factory $CskhFilterOptionsStateCopyWith(CskhFilterOptionsState value, $Res Function(CskhFilterOptionsState) _then) = _$CskhFilterOptionsStateCopyWithImpl;
@useResult
$Res call({
 int? facilityId, PageLoadState<SpecialtyModel> specialties, PageLoadState<MedicalServiceModel> services, PageLoadState<DoctorModel> doctors, LoadStatus staffStatus, List<StaffOptionModel> staff, Failure? staffFailure
});


$PageLoadStateCopyWith<SpecialtyModel, $Res> get specialties;$PageLoadStateCopyWith<MedicalServiceModel, $Res> get services;$PageLoadStateCopyWith<DoctorModel, $Res> get doctors;

}
/// @nodoc
class _$CskhFilterOptionsStateCopyWithImpl<$Res>
    implements $CskhFilterOptionsStateCopyWith<$Res> {
  _$CskhFilterOptionsStateCopyWithImpl(this._self, this._then);

  final CskhFilterOptionsState _self;
  final $Res Function(CskhFilterOptionsState) _then;

/// Create a copy of CskhFilterOptionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? facilityId = freezed,Object? specialties = null,Object? services = null,Object? doctors = null,Object? staffStatus = null,Object? staff = null,Object? staffFailure = freezed,}) {
  return _then(CskhFilterOptionsState(
facilityId: freezed == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int?,specialties: null == specialties ? _self.specialties : specialties // ignore: cast_nullable_to_non_nullable
as PageLoadState<SpecialtyModel>,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as PageLoadState<MedicalServiceModel>,doctors: null == doctors ? _self.doctors : doctors // ignore: cast_nullable_to_non_nullable
as PageLoadState<DoctorModel>,staffStatus: null == staffStatus ? _self.staffStatus : staffStatus // ignore: cast_nullable_to_non_nullable
as LoadStatus,staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as List<StaffOptionModel>,staffFailure: freezed == staffFailure ? _self.staffFailure : staffFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of CskhFilterOptionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<SpecialtyModel, $Res> get specialties {
  
  return $PageLoadStateCopyWith<SpecialtyModel, $Res>(_self.specialties, (value) {
    return _then(_self.copyWith(specialties: value));
  });
}/// Create a copy of CskhFilterOptionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<MedicalServiceModel, $Res> get services {
  
  return $PageLoadStateCopyWith<MedicalServiceModel, $Res>(_self.services, (value) {
    return _then(_self.copyWith(services: value));
  });
}/// Create a copy of CskhFilterOptionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<DoctorModel, $Res> get doctors {
  
  return $PageLoadStateCopyWith<DoctorModel, $Res>(_self.doctors, (value) {
    return _then(_self.copyWith(doctors: value));
  });
}
}


/// Adds pattern-matching-related methods to [CskhFilterOptionsState].
extension CskhFilterOptionsStatePatterns on CskhFilterOptionsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CskhFilterOptionsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CskhFilterOptionsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CskhFilterOptionsState value)  $default,){
final _that = this;
switch (_that) {
case _CskhFilterOptionsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CskhFilterOptionsState value)?  $default,){
final _that = this;
switch (_that) {
case _CskhFilterOptionsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? facilityId,  PageLoadState<SpecialtyModel> specialties,  PageLoadState<MedicalServiceModel> services,  PageLoadState<DoctorModel> doctors,  LoadStatus staffStatus,  List<StaffOptionModel> staff,  Failure? staffFailure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CskhFilterOptionsState() when $default != null:
return $default(_that.facilityId,_that.specialties,_that.services,_that.doctors,_that.staffStatus,_that.staff,_that.staffFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? facilityId,  PageLoadState<SpecialtyModel> specialties,  PageLoadState<MedicalServiceModel> services,  PageLoadState<DoctorModel> doctors,  LoadStatus staffStatus,  List<StaffOptionModel> staff,  Failure? staffFailure)  $default,) {final _that = this;
switch (_that) {
case _CskhFilterOptionsState():
return $default(_that.facilityId,_that.specialties,_that.services,_that.doctors,_that.staffStatus,_that.staff,_that.staffFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? facilityId,  PageLoadState<SpecialtyModel> specialties,  PageLoadState<MedicalServiceModel> services,  PageLoadState<DoctorModel> doctors,  LoadStatus staffStatus,  List<StaffOptionModel> staff,  Failure? staffFailure)?  $default,) {final _that = this;
switch (_that) {
case _CskhFilterOptionsState() when $default != null:
return $default(_that.facilityId,_that.specialties,_that.services,_that.doctors,_that.staffStatus,_that.staff,_that.staffFailure);case _:
  return null;

}
}

}

/// @nodoc


class _CskhFilterOptionsState implements CskhFilterOptionsState {
  const _CskhFilterOptionsState({this.facilityId, this.specialties = const PageLoadState<SpecialtyModel>(), this.services = const PageLoadState<MedicalServiceModel>(), this.doctors = const PageLoadState<DoctorModel>(), this.staffStatus = LoadStatus.initial,  List<StaffOptionModel> staff = const [], this.staffFailure}): _staff = staff;
  

@override final  int? facilityId;
@override@JsonKey() final  PageLoadState<SpecialtyModel> specialties;
@override@JsonKey() final  PageLoadState<MedicalServiceModel> services;
@override@JsonKey() final  PageLoadState<DoctorModel> doctors;
@override@JsonKey() final  LoadStatus staffStatus;
 final  List<StaffOptionModel> _staff;
@override@JsonKey() List<StaffOptionModel> get staff {
  if (_staff is EqualUnmodifiableListView) return _staff;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_staff);
}

@override final  Failure? staffFailure;

/// Create a copy of CskhFilterOptionsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CskhFilterOptionsStateCopyWith<_CskhFilterOptionsState> get copyWith => __$CskhFilterOptionsStateCopyWithImpl<_CskhFilterOptionsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CskhFilterOptionsState&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId)&&(identical(other.specialties, specialties) || other.specialties == specialties)&&(identical(other.services, services) || other.services == services)&&(identical(other.doctors, doctors) || other.doctors == doctors)&&(identical(other.staffStatus, staffStatus) || other.staffStatus == staffStatus)&&const DeepCollectionEquality().equals(other.staff, _staff)&&(identical(other.staffFailure, staffFailure) || other.staffFailure == staffFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,facilityId,specialties,services,doctors,staffStatus,const DeepCollectionEquality().hash(_staff),staffFailure);
}

@override
String toString() {
    return 'CskhFilterOptionsState(facilityId: $facilityId, specialties: $specialties, services: $services, doctors: $doctors, staffStatus: $staffStatus, staff: $staff, staffFailure: $staffFailure)';
}


}

/// @nodoc
abstract mixin class _$CskhFilterOptionsStateCopyWith<$Res> implements $CskhFilterOptionsStateCopyWith<$Res> {
  factory _$CskhFilterOptionsStateCopyWith(_CskhFilterOptionsState value, $Res Function(_CskhFilterOptionsState) _then) = __$CskhFilterOptionsStateCopyWithImpl;
@override @useResult
$Res call({
 int? facilityId, PageLoadState<SpecialtyModel> specialties, PageLoadState<MedicalServiceModel> services, PageLoadState<DoctorModel> doctors, LoadStatus staffStatus, List<StaffOptionModel> staff, Failure? staffFailure
});


@override $PageLoadStateCopyWith<SpecialtyModel, $Res> get specialties;@override $PageLoadStateCopyWith<MedicalServiceModel, $Res> get services;@override $PageLoadStateCopyWith<DoctorModel, $Res> get doctors;

}
/// @nodoc
class __$CskhFilterOptionsStateCopyWithImpl<$Res>
    implements _$CskhFilterOptionsStateCopyWith<$Res> {
  __$CskhFilterOptionsStateCopyWithImpl(this._self, this._then);

  final _CskhFilterOptionsState _self;
  final $Res Function(_CskhFilterOptionsState) _then;

/// Create a copy of CskhFilterOptionsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? facilityId = freezed,Object? specialties = null,Object? services = null,Object? doctors = null,Object? staffStatus = null,Object? staff = null,Object? staffFailure = freezed,}) {
  return _then(_CskhFilterOptionsState(
facilityId: freezed == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int?,specialties: null == specialties ? _self.specialties : specialties // ignore: cast_nullable_to_non_nullable
as PageLoadState<SpecialtyModel>,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as PageLoadState<MedicalServiceModel>,doctors: null == doctors ? _self.doctors : doctors // ignore: cast_nullable_to_non_nullable
as PageLoadState<DoctorModel>,staffStatus: null == staffStatus ? _self.staffStatus : staffStatus // ignore: cast_nullable_to_non_nullable
as LoadStatus,staff: null == staff ? _self._staff : staff // ignore: cast_nullable_to_non_nullable
as List<StaffOptionModel>,staffFailure: freezed == staffFailure ? _self.staffFailure : staffFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of CskhFilterOptionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<SpecialtyModel, $Res> get specialties {
  
  return $PageLoadStateCopyWith<SpecialtyModel, $Res>(_self.specialties, (value) {
    return _then(_self.copyWith(specialties: value));
  });
}/// Create a copy of CskhFilterOptionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<MedicalServiceModel, $Res> get services {
  
  return $PageLoadStateCopyWith<MedicalServiceModel, $Res>(_self.services, (value) {
    return _then(_self.copyWith(services: value));
  });
}/// Create a copy of CskhFilterOptionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<DoctorModel, $Res> get doctors {
  
  return $PageLoadStateCopyWith<DoctorModel, $Res>(_self.doctors, (value) {
    return _then(_self.copyWith(doctors: value));
  });
}
}

// dart format on
