// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cskh_appointment_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CskhAppointmentFilter {

/// `null`: every status (the "All" tab).
 AppointmentStatus? get status;/// Inclusive range. Neither set and not [allDates] ⇒ from today on.
 DateTime? get fromDate; DateTime? get toDate; bool get allDates; CskhDateType get dateType;/// Belong to the selected facility; dropped when it changes.
 SpecialtyModel? get specialty; MedicalServiceModel? get service; DoctorModel? get doctor;/// Staff who accepted the appointment (any status), name for the chip.
 int? get acceptedById; String? get acceptedByName; CskhAppointmentSort get sort;
/// Create a copy of CskhAppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CskhAppointmentFilterCopyWith<CskhAppointmentFilter> get copyWith => _$CskhAppointmentFilterCopyWithImpl<CskhAppointmentFilter>(this as CskhAppointmentFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CskhAppointmentFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CskhAppointmentFilter&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.fromDate, _this.fromDate) || other.fromDate == _this.fromDate)&&(identical(other.toDate, _this.toDate) || other.toDate == _this.toDate)&&(identical(other.allDates, _this.allDates) || other.allDates == _this.allDates)&&(identical(other.dateType, _this.dateType) || other.dateType == _this.dateType)&&(identical(other.specialty, _this.specialty) || other.specialty == _this.specialty)&&(identical(other.service, _this.service) || other.service == _this.service)&&(identical(other.doctor, _this.doctor) || other.doctor == _this.doctor)&&(identical(other.acceptedById, _this.acceptedById) || other.acceptedById == _this.acceptedById)&&(identical(other.acceptedByName, _this.acceptedByName) || other.acceptedByName == _this.acceptedByName)&&(identical(other.sort, _this.sort) || other.sort == _this.sort));
}


@override
int get hashCode {
  final _this = this as CskhAppointmentFilter;
  return Object.hash(runtimeType,_this.status,_this.fromDate,_this.toDate,_this.allDates,_this.dateType,_this.specialty,_this.service,_this.doctor,_this.acceptedById,_this.acceptedByName,_this.sort);
}

@override
String toString() {
  final _this = this as CskhAppointmentFilter;
  return 'CskhAppointmentFilter(status: ${_this.status}, fromDate: ${_this.fromDate}, toDate: ${_this.toDate}, allDates: ${_this.allDates}, dateType: ${_this.dateType}, specialty: ${_this.specialty}, service: ${_this.service}, doctor: ${_this.doctor}, acceptedById: ${_this.acceptedById}, acceptedByName: ${_this.acceptedByName}, sort: ${_this.sort})';
}


}

/// @nodoc
abstract mixin class $CskhAppointmentFilterCopyWith<$Res>  {
  factory $CskhAppointmentFilterCopyWith(CskhAppointmentFilter value, $Res Function(CskhAppointmentFilter) _then) = _$CskhAppointmentFilterCopyWithImpl;
@useResult
$Res call({
 AppointmentStatus? status, DateTime? fromDate, DateTime? toDate, bool allDates, CskhDateType dateType, SpecialtyModel? specialty, MedicalServiceModel? service, DoctorModel? doctor, int? acceptedById, String? acceptedByName, CskhAppointmentSort sort
});


$SpecialtyModelCopyWith<$Res>? get specialty;$MedicalServiceModelCopyWith<$Res>? get service;$DoctorModelCopyWith<$Res>? get doctor;

}
/// @nodoc
class _$CskhAppointmentFilterCopyWithImpl<$Res>
    implements $CskhAppointmentFilterCopyWith<$Res> {
  _$CskhAppointmentFilterCopyWithImpl(this._self, this._then);

  final CskhAppointmentFilter _self;
  final $Res Function(CskhAppointmentFilter) _then;

/// Create a copy of CskhAppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? fromDate = freezed,Object? toDate = freezed,Object? allDates = null,Object? dateType = null,Object? specialty = freezed,Object? service = freezed,Object? doctor = freezed,Object? acceptedById = freezed,Object? acceptedByName = freezed,Object? sort = null,}) {
  return _then(CskhAppointmentFilter(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppointmentStatus?,fromDate: freezed == fromDate ? _self.fromDate : fromDate // ignore: cast_nullable_to_non_nullable
as DateTime?,toDate: freezed == toDate ? _self.toDate : toDate // ignore: cast_nullable_to_non_nullable
as DateTime?,allDates: null == allDates ? _self.allDates : allDates // ignore: cast_nullable_to_non_nullable
as bool,dateType: null == dateType ? _self.dateType : dateType // ignore: cast_nullable_to_non_nullable
as CskhDateType,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as SpecialtyModel?,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as MedicalServiceModel?,doctor: freezed == doctor ? _self.doctor : doctor // ignore: cast_nullable_to_non_nullable
as DoctorModel?,acceptedById: freezed == acceptedById ? _self.acceptedById : acceptedById // ignore: cast_nullable_to_non_nullable
as int?,acceptedByName: freezed == acceptedByName ? _self.acceptedByName : acceptedByName // ignore: cast_nullable_to_non_nullable
as String?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CskhAppointmentSort,
  ));
}
/// Create a copy of CskhAppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpecialtyModelCopyWith<$Res>? get specialty {
    if (_self.specialty == null) {
    return null;
  }

  return $SpecialtyModelCopyWith<$Res>(_self.specialty!, (value) {
    return _then(_self.copyWith(specialty: value));
  });
}/// Create a copy of CskhAppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedicalServiceModelCopyWith<$Res>? get service {
    if (_self.service == null) {
    return null;
  }

  return $MedicalServiceModelCopyWith<$Res>(_self.service!, (value) {
    return _then(_self.copyWith(service: value));
  });
}/// Create a copy of CskhAppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DoctorModelCopyWith<$Res>? get doctor {
    if (_self.doctor == null) {
    return null;
  }

  return $DoctorModelCopyWith<$Res>(_self.doctor!, (value) {
    return _then(_self.copyWith(doctor: value));
  });
}
}


/// Adds pattern-matching-related methods to [CskhAppointmentFilter].
extension CskhAppointmentFilterPatterns on CskhAppointmentFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CskhAppointmentFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CskhAppointmentFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CskhAppointmentFilter value)  $default,){
final _that = this;
switch (_that) {
case _CskhAppointmentFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CskhAppointmentFilter value)?  $default,){
final _that = this;
switch (_that) {
case _CskhAppointmentFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppointmentStatus? status,  DateTime? fromDate,  DateTime? toDate,  bool allDates,  CskhDateType dateType,  SpecialtyModel? specialty,  MedicalServiceModel? service,  DoctorModel? doctor,  int? acceptedById,  String? acceptedByName,  CskhAppointmentSort sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CskhAppointmentFilter() when $default != null:
return $default(_that.status,_that.fromDate,_that.toDate,_that.allDates,_that.dateType,_that.specialty,_that.service,_that.doctor,_that.acceptedById,_that.acceptedByName,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppointmentStatus? status,  DateTime? fromDate,  DateTime? toDate,  bool allDates,  CskhDateType dateType,  SpecialtyModel? specialty,  MedicalServiceModel? service,  DoctorModel? doctor,  int? acceptedById,  String? acceptedByName,  CskhAppointmentSort sort)  $default,) {final _that = this;
switch (_that) {
case _CskhAppointmentFilter():
return $default(_that.status,_that.fromDate,_that.toDate,_that.allDates,_that.dateType,_that.specialty,_that.service,_that.doctor,_that.acceptedById,_that.acceptedByName,_that.sort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppointmentStatus? status,  DateTime? fromDate,  DateTime? toDate,  bool allDates,  CskhDateType dateType,  SpecialtyModel? specialty,  MedicalServiceModel? service,  DoctorModel? doctor,  int? acceptedById,  String? acceptedByName,  CskhAppointmentSort sort)?  $default,) {final _that = this;
switch (_that) {
case _CskhAppointmentFilter() when $default != null:
return $default(_that.status,_that.fromDate,_that.toDate,_that.allDates,_that.dateType,_that.specialty,_that.service,_that.doctor,_that.acceptedById,_that.acceptedByName,_that.sort);case _:
  return null;

}
}

}

/// @nodoc


class _CskhAppointmentFilter extends CskhAppointmentFilter {
  const _CskhAppointmentFilter({this.status, this.fromDate, this.toDate, this.allDates = false, this.dateType = CskhDateType.appointment, this.specialty, this.service, this.doctor, this.acceptedById, this.acceptedByName, this.sort = CskhAppointmentSort.appointmentTime}): super._();
  

/// `null`: every status (the "All" tab).
@override final  AppointmentStatus? status;
/// Inclusive range. Neither set and not [allDates] ⇒ from today on.
@override final  DateTime? fromDate;
@override final  DateTime? toDate;
@override@JsonKey() final  bool allDates;
@override@JsonKey() final  CskhDateType dateType;
/// Belong to the selected facility; dropped when it changes.
@override final  SpecialtyModel? specialty;
@override final  MedicalServiceModel? service;
@override final  DoctorModel? doctor;
/// Staff who accepted the appointment (any status), name for the chip.
@override final  int? acceptedById;
@override final  String? acceptedByName;
@override@JsonKey() final  CskhAppointmentSort sort;

/// Create a copy of CskhAppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CskhAppointmentFilterCopyWith<_CskhAppointmentFilter> get copyWith => __$CskhAppointmentFilterCopyWithImpl<_CskhAppointmentFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CskhAppointmentFilter&&(identical(other.status, status) || other.status == status)&&(identical(other.fromDate, fromDate) || other.fromDate == fromDate)&&(identical(other.toDate, toDate) || other.toDate == toDate)&&(identical(other.allDates, allDates) || other.allDates == allDates)&&(identical(other.dateType, dateType) || other.dateType == dateType)&&(identical(other.specialty, specialty) || other.specialty == specialty)&&(identical(other.service, service) || other.service == service)&&(identical(other.doctor, doctor) || other.doctor == doctor)&&(identical(other.acceptedById, acceptedById) || other.acceptedById == acceptedById)&&(identical(other.acceptedByName, acceptedByName) || other.acceptedByName == acceptedByName)&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,fromDate,toDate,allDates,dateType,specialty,service,doctor,acceptedById,acceptedByName,sort);
}

@override
String toString() {
    return 'CskhAppointmentFilter(status: $status, fromDate: $fromDate, toDate: $toDate, allDates: $allDates, dateType: $dateType, specialty: $specialty, service: $service, doctor: $doctor, acceptedById: $acceptedById, acceptedByName: $acceptedByName, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$CskhAppointmentFilterCopyWith<$Res> implements $CskhAppointmentFilterCopyWith<$Res> {
  factory _$CskhAppointmentFilterCopyWith(_CskhAppointmentFilter value, $Res Function(_CskhAppointmentFilter) _then) = __$CskhAppointmentFilterCopyWithImpl;
@override @useResult
$Res call({
 AppointmentStatus? status, DateTime? fromDate, DateTime? toDate, bool allDates, CskhDateType dateType, SpecialtyModel? specialty, MedicalServiceModel? service, DoctorModel? doctor, int? acceptedById, String? acceptedByName, CskhAppointmentSort sort
});


@override $SpecialtyModelCopyWith<$Res>? get specialty;@override $MedicalServiceModelCopyWith<$Res>? get service;@override $DoctorModelCopyWith<$Res>? get doctor;

}
/// @nodoc
class __$CskhAppointmentFilterCopyWithImpl<$Res>
    implements _$CskhAppointmentFilterCopyWith<$Res> {
  __$CskhAppointmentFilterCopyWithImpl(this._self, this._then);

  final _CskhAppointmentFilter _self;
  final $Res Function(_CskhAppointmentFilter) _then;

/// Create a copy of CskhAppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? fromDate = freezed,Object? toDate = freezed,Object? allDates = null,Object? dateType = null,Object? specialty = freezed,Object? service = freezed,Object? doctor = freezed,Object? acceptedById = freezed,Object? acceptedByName = freezed,Object? sort = null,}) {
  return _then(_CskhAppointmentFilter(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppointmentStatus?,fromDate: freezed == fromDate ? _self.fromDate : fromDate // ignore: cast_nullable_to_non_nullable
as DateTime?,toDate: freezed == toDate ? _self.toDate : toDate // ignore: cast_nullable_to_non_nullable
as DateTime?,allDates: null == allDates ? _self.allDates : allDates // ignore: cast_nullable_to_non_nullable
as bool,dateType: null == dateType ? _self.dateType : dateType // ignore: cast_nullable_to_non_nullable
as CskhDateType,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as SpecialtyModel?,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as MedicalServiceModel?,doctor: freezed == doctor ? _self.doctor : doctor // ignore: cast_nullable_to_non_nullable
as DoctorModel?,acceptedById: freezed == acceptedById ? _self.acceptedById : acceptedById // ignore: cast_nullable_to_non_nullable
as int?,acceptedByName: freezed == acceptedByName ? _self.acceptedByName : acceptedByName // ignore: cast_nullable_to_non_nullable
as String?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CskhAppointmentSort,
  ));
}

/// Create a copy of CskhAppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpecialtyModelCopyWith<$Res>? get specialty {
    if (_self.specialty == null) {
    return null;
  }

  return $SpecialtyModelCopyWith<$Res>(_self.specialty!, (value) {
    return _then(_self.copyWith(specialty: value));
  });
}/// Create a copy of CskhAppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedicalServiceModelCopyWith<$Res>? get service {
    if (_self.service == null) {
    return null;
  }

  return $MedicalServiceModelCopyWith<$Res>(_self.service!, (value) {
    return _then(_self.copyWith(service: value));
  });
}/// Create a copy of CskhAppointmentFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DoctorModelCopyWith<$Res>? get doctor {
    if (_self.doctor == null) {
    return null;
  }

  return $DoctorModelCopyWith<$Res>(_self.doctor!, (value) {
    return _then(_self.copyWith(doctor: value));
  });
}
}

// dart format on
