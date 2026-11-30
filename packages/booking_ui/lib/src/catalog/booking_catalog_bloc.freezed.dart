// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_catalog_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingCatalogEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BookingCatalogEvent()';
}


}

/// @nodoc
class $BookingCatalogEventCopyWith<$Res>  {
$BookingCatalogEventCopyWith(BookingCatalogEvent _, $Res Function(BookingCatalogEvent) __);
}


/// Adds pattern-matching-related methods to [BookingCatalogEvent].
extension BookingCatalogEventPatterns on BookingCatalogEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BookingCatalogStarted value)?  started,TResult Function( BookingCatalogReloadRequested value)?  reloadRequested,TResult Function( BookingCatalogMoreRequested value)?  moreRequested,TResult Function( BookingCatalogFacilitySelected value)?  facilitySelected,TResult Function( BookingCatalogSpecialtySelected value)?  specialtySelected,TResult Function( BookingCatalogServiceSearchChanged value)?  serviceSearchChanged,TResult Function( BookingCatalogServiceSelected value)?  serviceSelected,TResult Function( BookingCatalogDoctorSelected value)?  doctorSelected,TResult Function( BookingCatalogDateSelected value)?  dateSelected,TResult Function( BookingCatalogSlotSelected value)?  slotSelected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BookingCatalogStarted() when started != null:
return started(_that);case BookingCatalogReloadRequested() when reloadRequested != null:
return reloadRequested(_that);case BookingCatalogMoreRequested() when moreRequested != null:
return moreRequested(_that);case BookingCatalogFacilitySelected() when facilitySelected != null:
return facilitySelected(_that);case BookingCatalogSpecialtySelected() when specialtySelected != null:
return specialtySelected(_that);case BookingCatalogServiceSearchChanged() when serviceSearchChanged != null:
return serviceSearchChanged(_that);case BookingCatalogServiceSelected() when serviceSelected != null:
return serviceSelected(_that);case BookingCatalogDoctorSelected() when doctorSelected != null:
return doctorSelected(_that);case BookingCatalogDateSelected() when dateSelected != null:
return dateSelected(_that);case BookingCatalogSlotSelected() when slotSelected != null:
return slotSelected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BookingCatalogStarted value)  started,required TResult Function( BookingCatalogReloadRequested value)  reloadRequested,required TResult Function( BookingCatalogMoreRequested value)  moreRequested,required TResult Function( BookingCatalogFacilitySelected value)  facilitySelected,required TResult Function( BookingCatalogSpecialtySelected value)  specialtySelected,required TResult Function( BookingCatalogServiceSearchChanged value)  serviceSearchChanged,required TResult Function( BookingCatalogServiceSelected value)  serviceSelected,required TResult Function( BookingCatalogDoctorSelected value)  doctorSelected,required TResult Function( BookingCatalogDateSelected value)  dateSelected,required TResult Function( BookingCatalogSlotSelected value)  slotSelected,}){
final _that = this;
switch (_that) {
case BookingCatalogStarted():
return started(_that);case BookingCatalogReloadRequested():
return reloadRequested(_that);case BookingCatalogMoreRequested():
return moreRequested(_that);case BookingCatalogFacilitySelected():
return facilitySelected(_that);case BookingCatalogSpecialtySelected():
return specialtySelected(_that);case BookingCatalogServiceSearchChanged():
return serviceSearchChanged(_that);case BookingCatalogServiceSelected():
return serviceSelected(_that);case BookingCatalogDoctorSelected():
return doctorSelected(_that);case BookingCatalogDateSelected():
return dateSelected(_that);case BookingCatalogSlotSelected():
return slotSelected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BookingCatalogStarted value)?  started,TResult? Function( BookingCatalogReloadRequested value)?  reloadRequested,TResult? Function( BookingCatalogMoreRequested value)?  moreRequested,TResult? Function( BookingCatalogFacilitySelected value)?  facilitySelected,TResult? Function( BookingCatalogSpecialtySelected value)?  specialtySelected,TResult? Function( BookingCatalogServiceSearchChanged value)?  serviceSearchChanged,TResult? Function( BookingCatalogServiceSelected value)?  serviceSelected,TResult? Function( BookingCatalogDoctorSelected value)?  doctorSelected,TResult? Function( BookingCatalogDateSelected value)?  dateSelected,TResult? Function( BookingCatalogSlotSelected value)?  slotSelected,}){
final _that = this;
switch (_that) {
case BookingCatalogStarted() when started != null:
return started(_that);case BookingCatalogReloadRequested() when reloadRequested != null:
return reloadRequested(_that);case BookingCatalogMoreRequested() when moreRequested != null:
return moreRequested(_that);case BookingCatalogFacilitySelected() when facilitySelected != null:
return facilitySelected(_that);case BookingCatalogSpecialtySelected() when specialtySelected != null:
return specialtySelected(_that);case BookingCatalogServiceSearchChanged() when serviceSearchChanged != null:
return serviceSearchChanged(_that);case BookingCatalogServiceSelected() when serviceSelected != null:
return serviceSelected(_that);case BookingCatalogDoctorSelected() when doctorSelected != null:
return doctorSelected(_that);case BookingCatalogDateSelected() when dateSelected != null:
return dateSelected(_that);case BookingCatalogSlotSelected() when slotSelected != null:
return slotSelected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int? initialFacilityId)?  started,TResult Function( BookingList list)?  reloadRequested,TResult Function( BookingList list)?  moreRequested,TResult Function( FacilityModel? facility)?  facilitySelected,TResult Function( SpecialtyModel? specialty)?  specialtySelected,TResult Function( String query)?  serviceSearchChanged,TResult Function( MedicalServiceModel? service)?  serviceSelected,TResult Function( DoctorModel? doctor)?  doctorSelected,TResult Function( DateTime? date)?  dateSelected,TResult Function( TimeSlotModel? slot)?  slotSelected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BookingCatalogStarted() when started != null:
return started(_that.initialFacilityId);case BookingCatalogReloadRequested() when reloadRequested != null:
return reloadRequested(_that.list);case BookingCatalogMoreRequested() when moreRequested != null:
return moreRequested(_that.list);case BookingCatalogFacilitySelected() when facilitySelected != null:
return facilitySelected(_that.facility);case BookingCatalogSpecialtySelected() when specialtySelected != null:
return specialtySelected(_that.specialty);case BookingCatalogServiceSearchChanged() when serviceSearchChanged != null:
return serviceSearchChanged(_that.query);case BookingCatalogServiceSelected() when serviceSelected != null:
return serviceSelected(_that.service);case BookingCatalogDoctorSelected() when doctorSelected != null:
return doctorSelected(_that.doctor);case BookingCatalogDateSelected() when dateSelected != null:
return dateSelected(_that.date);case BookingCatalogSlotSelected() when slotSelected != null:
return slotSelected(_that.slot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int? initialFacilityId)  started,required TResult Function( BookingList list)  reloadRequested,required TResult Function( BookingList list)  moreRequested,required TResult Function( FacilityModel? facility)  facilitySelected,required TResult Function( SpecialtyModel? specialty)  specialtySelected,required TResult Function( String query)  serviceSearchChanged,required TResult Function( MedicalServiceModel? service)  serviceSelected,required TResult Function( DoctorModel? doctor)  doctorSelected,required TResult Function( DateTime? date)  dateSelected,required TResult Function( TimeSlotModel? slot)  slotSelected,}) {final _that = this;
switch (_that) {
case BookingCatalogStarted():
return started(_that.initialFacilityId);case BookingCatalogReloadRequested():
return reloadRequested(_that.list);case BookingCatalogMoreRequested():
return moreRequested(_that.list);case BookingCatalogFacilitySelected():
return facilitySelected(_that.facility);case BookingCatalogSpecialtySelected():
return specialtySelected(_that.specialty);case BookingCatalogServiceSearchChanged():
return serviceSearchChanged(_that.query);case BookingCatalogServiceSelected():
return serviceSelected(_that.service);case BookingCatalogDoctorSelected():
return doctorSelected(_that.doctor);case BookingCatalogDateSelected():
return dateSelected(_that.date);case BookingCatalogSlotSelected():
return slotSelected(_that.slot);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int? initialFacilityId)?  started,TResult? Function( BookingList list)?  reloadRequested,TResult? Function( BookingList list)?  moreRequested,TResult? Function( FacilityModel? facility)?  facilitySelected,TResult? Function( SpecialtyModel? specialty)?  specialtySelected,TResult? Function( String query)?  serviceSearchChanged,TResult? Function( MedicalServiceModel? service)?  serviceSelected,TResult? Function( DoctorModel? doctor)?  doctorSelected,TResult? Function( DateTime? date)?  dateSelected,TResult? Function( TimeSlotModel? slot)?  slotSelected,}) {final _that = this;
switch (_that) {
case BookingCatalogStarted() when started != null:
return started(_that.initialFacilityId);case BookingCatalogReloadRequested() when reloadRequested != null:
return reloadRequested(_that.list);case BookingCatalogMoreRequested() when moreRequested != null:
return moreRequested(_that.list);case BookingCatalogFacilitySelected() when facilitySelected != null:
return facilitySelected(_that.facility);case BookingCatalogSpecialtySelected() when specialtySelected != null:
return specialtySelected(_that.specialty);case BookingCatalogServiceSearchChanged() when serviceSearchChanged != null:
return serviceSearchChanged(_that.query);case BookingCatalogServiceSelected() when serviceSelected != null:
return serviceSelected(_that.service);case BookingCatalogDoctorSelected() when doctorSelected != null:
return doctorSelected(_that.doctor);case BookingCatalogDateSelected() when dateSelected != null:
return dateSelected(_that.date);case BookingCatalogSlotSelected() when slotSelected != null:
return slotSelected(_that.slot);case _:
  return null;

}
}

}

/// @nodoc


class BookingCatalogStarted implements BookingCatalogEvent {
  const BookingCatalogStarted({this.initialFacilityId});
  

 final  int? initialFacilityId;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCatalogStartedCopyWith<BookingCatalogStarted> get copyWith => _$BookingCatalogStartedCopyWithImpl<BookingCatalogStarted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogStarted&&(identical(other.initialFacilityId, initialFacilityId) || other.initialFacilityId == initialFacilityId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,initialFacilityId);
}

@override
String toString() {
    return 'BookingCatalogEvent.started(initialFacilityId: $initialFacilityId)';
}


}

/// @nodoc
abstract mixin class $BookingCatalogStartedCopyWith<$Res> implements $BookingCatalogEventCopyWith<$Res> {
  factory $BookingCatalogStartedCopyWith(BookingCatalogStarted value, $Res Function(BookingCatalogStarted) _then) = _$BookingCatalogStartedCopyWithImpl;
@useResult
$Res call({
 int? initialFacilityId
});




}
/// @nodoc
class _$BookingCatalogStartedCopyWithImpl<$Res>
    implements $BookingCatalogStartedCopyWith<$Res> {
  _$BookingCatalogStartedCopyWithImpl(this._self, this._then);

  final BookingCatalogStarted _self;
  final $Res Function(BookingCatalogStarted) _then;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? initialFacilityId = freezed,}) {
  return _then(BookingCatalogStarted(
initialFacilityId: freezed == initialFacilityId ? _self.initialFacilityId : initialFacilityId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class BookingCatalogReloadRequested implements BookingCatalogEvent {
  const BookingCatalogReloadRequested(this.list);
  

 final  BookingList list;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCatalogReloadRequestedCopyWith<BookingCatalogReloadRequested> get copyWith => _$BookingCatalogReloadRequestedCopyWithImpl<BookingCatalogReloadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogReloadRequested&&(identical(other.list, list) || other.list == list));
}


@override
int get hashCode {
    return Object.hash(runtimeType,list);
}

@override
String toString() {
    return 'BookingCatalogEvent.reloadRequested(list: $list)';
}


}

/// @nodoc
abstract mixin class $BookingCatalogReloadRequestedCopyWith<$Res> implements $BookingCatalogEventCopyWith<$Res> {
  factory $BookingCatalogReloadRequestedCopyWith(BookingCatalogReloadRequested value, $Res Function(BookingCatalogReloadRequested) _then) = _$BookingCatalogReloadRequestedCopyWithImpl;
@useResult
$Res call({
 BookingList list
});




}
/// @nodoc
class _$BookingCatalogReloadRequestedCopyWithImpl<$Res>
    implements $BookingCatalogReloadRequestedCopyWith<$Res> {
  _$BookingCatalogReloadRequestedCopyWithImpl(this._self, this._then);

  final BookingCatalogReloadRequested _self;
  final $Res Function(BookingCatalogReloadRequested) _then;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? list = null,}) {
  return _then(BookingCatalogReloadRequested(
null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as BookingList,
  ));
}


}

/// @nodoc


class BookingCatalogMoreRequested implements BookingCatalogEvent {
  const BookingCatalogMoreRequested(this.list);
  

 final  BookingList list;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCatalogMoreRequestedCopyWith<BookingCatalogMoreRequested> get copyWith => _$BookingCatalogMoreRequestedCopyWithImpl<BookingCatalogMoreRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogMoreRequested&&(identical(other.list, list) || other.list == list));
}


@override
int get hashCode {
    return Object.hash(runtimeType,list);
}

@override
String toString() {
    return 'BookingCatalogEvent.moreRequested(list: $list)';
}


}

/// @nodoc
abstract mixin class $BookingCatalogMoreRequestedCopyWith<$Res> implements $BookingCatalogEventCopyWith<$Res> {
  factory $BookingCatalogMoreRequestedCopyWith(BookingCatalogMoreRequested value, $Res Function(BookingCatalogMoreRequested) _then) = _$BookingCatalogMoreRequestedCopyWithImpl;
@useResult
$Res call({
 BookingList list
});




}
/// @nodoc
class _$BookingCatalogMoreRequestedCopyWithImpl<$Res>
    implements $BookingCatalogMoreRequestedCopyWith<$Res> {
  _$BookingCatalogMoreRequestedCopyWithImpl(this._self, this._then);

  final BookingCatalogMoreRequested _self;
  final $Res Function(BookingCatalogMoreRequested) _then;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? list = null,}) {
  return _then(BookingCatalogMoreRequested(
null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as BookingList,
  ));
}


}

/// @nodoc


class BookingCatalogFacilitySelected implements BookingCatalogEvent {
  const BookingCatalogFacilitySelected(this.facility);
  

 final  FacilityModel? facility;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCatalogFacilitySelectedCopyWith<BookingCatalogFacilitySelected> get copyWith => _$BookingCatalogFacilitySelectedCopyWithImpl<BookingCatalogFacilitySelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogFacilitySelected&&(identical(other.facility, facility) || other.facility == facility));
}


@override
int get hashCode {
    return Object.hash(runtimeType,facility);
}

@override
String toString() {
    return 'BookingCatalogEvent.facilitySelected(facility: $facility)';
}


}

/// @nodoc
abstract mixin class $BookingCatalogFacilitySelectedCopyWith<$Res> implements $BookingCatalogEventCopyWith<$Res> {
  factory $BookingCatalogFacilitySelectedCopyWith(BookingCatalogFacilitySelected value, $Res Function(BookingCatalogFacilitySelected) _then) = _$BookingCatalogFacilitySelectedCopyWithImpl;
@useResult
$Res call({
 FacilityModel? facility
});


$FacilityModelCopyWith<$Res>? get facility;

}
/// @nodoc
class _$BookingCatalogFacilitySelectedCopyWithImpl<$Res>
    implements $BookingCatalogFacilitySelectedCopyWith<$Res> {
  _$BookingCatalogFacilitySelectedCopyWithImpl(this._self, this._then);

  final BookingCatalogFacilitySelected _self;
  final $Res Function(BookingCatalogFacilitySelected) _then;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? facility = freezed,}) {
  return _then(BookingCatalogFacilitySelected(
freezed == facility ? _self.facility : facility // ignore: cast_nullable_to_non_nullable
as FacilityModel?,
  ));
}

/// Create a copy of BookingCatalogEvent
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
}
}

/// @nodoc


class BookingCatalogSpecialtySelected implements BookingCatalogEvent {
  const BookingCatalogSpecialtySelected(this.specialty);
  

 final  SpecialtyModel? specialty;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCatalogSpecialtySelectedCopyWith<BookingCatalogSpecialtySelected> get copyWith => _$BookingCatalogSpecialtySelectedCopyWithImpl<BookingCatalogSpecialtySelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogSpecialtySelected&&(identical(other.specialty, specialty) || other.specialty == specialty));
}


@override
int get hashCode {
    return Object.hash(runtimeType,specialty);
}

@override
String toString() {
    return 'BookingCatalogEvent.specialtySelected(specialty: $specialty)';
}


}

/// @nodoc
abstract mixin class $BookingCatalogSpecialtySelectedCopyWith<$Res> implements $BookingCatalogEventCopyWith<$Res> {
  factory $BookingCatalogSpecialtySelectedCopyWith(BookingCatalogSpecialtySelected value, $Res Function(BookingCatalogSpecialtySelected) _then) = _$BookingCatalogSpecialtySelectedCopyWithImpl;
@useResult
$Res call({
 SpecialtyModel? specialty
});


$SpecialtyModelCopyWith<$Res>? get specialty;

}
/// @nodoc
class _$BookingCatalogSpecialtySelectedCopyWithImpl<$Res>
    implements $BookingCatalogSpecialtySelectedCopyWith<$Res> {
  _$BookingCatalogSpecialtySelectedCopyWithImpl(this._self, this._then);

  final BookingCatalogSpecialtySelected _self;
  final $Res Function(BookingCatalogSpecialtySelected) _then;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? specialty = freezed,}) {
  return _then(BookingCatalogSpecialtySelected(
freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as SpecialtyModel?,
  ));
}

/// Create a copy of BookingCatalogEvent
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
}
}

/// @nodoc


class BookingCatalogServiceSearchChanged implements BookingCatalogEvent {
  const BookingCatalogServiceSearchChanged(this.query);
  

 final  String query;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCatalogServiceSearchChangedCopyWith<BookingCatalogServiceSearchChanged> get copyWith => _$BookingCatalogServiceSearchChangedCopyWithImpl<BookingCatalogServiceSearchChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogServiceSearchChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'BookingCatalogEvent.serviceSearchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $BookingCatalogServiceSearchChangedCopyWith<$Res> implements $BookingCatalogEventCopyWith<$Res> {
  factory $BookingCatalogServiceSearchChangedCopyWith(BookingCatalogServiceSearchChanged value, $Res Function(BookingCatalogServiceSearchChanged) _then) = _$BookingCatalogServiceSearchChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$BookingCatalogServiceSearchChangedCopyWithImpl<$Res>
    implements $BookingCatalogServiceSearchChangedCopyWith<$Res> {
  _$BookingCatalogServiceSearchChangedCopyWithImpl(this._self, this._then);

  final BookingCatalogServiceSearchChanged _self;
  final $Res Function(BookingCatalogServiceSearchChanged) _then;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(BookingCatalogServiceSearchChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BookingCatalogServiceSelected implements BookingCatalogEvent {
  const BookingCatalogServiceSelected(this.service);
  

 final  MedicalServiceModel? service;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCatalogServiceSelectedCopyWith<BookingCatalogServiceSelected> get copyWith => _$BookingCatalogServiceSelectedCopyWithImpl<BookingCatalogServiceSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogServiceSelected&&(identical(other.service, service) || other.service == service));
}


@override
int get hashCode {
    return Object.hash(runtimeType,service);
}

@override
String toString() {
    return 'BookingCatalogEvent.serviceSelected(service: $service)';
}


}

/// @nodoc
abstract mixin class $BookingCatalogServiceSelectedCopyWith<$Res> implements $BookingCatalogEventCopyWith<$Res> {
  factory $BookingCatalogServiceSelectedCopyWith(BookingCatalogServiceSelected value, $Res Function(BookingCatalogServiceSelected) _then) = _$BookingCatalogServiceSelectedCopyWithImpl;
@useResult
$Res call({
 MedicalServiceModel? service
});


$MedicalServiceModelCopyWith<$Res>? get service;

}
/// @nodoc
class _$BookingCatalogServiceSelectedCopyWithImpl<$Res>
    implements $BookingCatalogServiceSelectedCopyWith<$Res> {
  _$BookingCatalogServiceSelectedCopyWithImpl(this._self, this._then);

  final BookingCatalogServiceSelected _self;
  final $Res Function(BookingCatalogServiceSelected) _then;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? service = freezed,}) {
  return _then(BookingCatalogServiceSelected(
freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as MedicalServiceModel?,
  ));
}

/// Create a copy of BookingCatalogEvent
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
}
}

/// @nodoc


class BookingCatalogDoctorSelected implements BookingCatalogEvent {
  const BookingCatalogDoctorSelected(this.doctor);
  

 final  DoctorModel? doctor;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCatalogDoctorSelectedCopyWith<BookingCatalogDoctorSelected> get copyWith => _$BookingCatalogDoctorSelectedCopyWithImpl<BookingCatalogDoctorSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogDoctorSelected&&(identical(other.doctor, doctor) || other.doctor == doctor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,doctor);
}

@override
String toString() {
    return 'BookingCatalogEvent.doctorSelected(doctor: $doctor)';
}


}

/// @nodoc
abstract mixin class $BookingCatalogDoctorSelectedCopyWith<$Res> implements $BookingCatalogEventCopyWith<$Res> {
  factory $BookingCatalogDoctorSelectedCopyWith(BookingCatalogDoctorSelected value, $Res Function(BookingCatalogDoctorSelected) _then) = _$BookingCatalogDoctorSelectedCopyWithImpl;
@useResult
$Res call({
 DoctorModel? doctor
});


$DoctorModelCopyWith<$Res>? get doctor;

}
/// @nodoc
class _$BookingCatalogDoctorSelectedCopyWithImpl<$Res>
    implements $BookingCatalogDoctorSelectedCopyWith<$Res> {
  _$BookingCatalogDoctorSelectedCopyWithImpl(this._self, this._then);

  final BookingCatalogDoctorSelected _self;
  final $Res Function(BookingCatalogDoctorSelected) _then;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? doctor = freezed,}) {
  return _then(BookingCatalogDoctorSelected(
freezed == doctor ? _self.doctor : doctor // ignore: cast_nullable_to_non_nullable
as DoctorModel?,
  ));
}

/// Create a copy of BookingCatalogEvent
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

/// @nodoc


class BookingCatalogDateSelected implements BookingCatalogEvent {
  const BookingCatalogDateSelected(this.date);
  

 final  DateTime? date;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCatalogDateSelectedCopyWith<BookingCatalogDateSelected> get copyWith => _$BookingCatalogDateSelectedCopyWithImpl<BookingCatalogDateSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogDateSelected&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date);
}

@override
String toString() {
    return 'BookingCatalogEvent.dateSelected(date: $date)';
}


}

/// @nodoc
abstract mixin class $BookingCatalogDateSelectedCopyWith<$Res> implements $BookingCatalogEventCopyWith<$Res> {
  factory $BookingCatalogDateSelectedCopyWith(BookingCatalogDateSelected value, $Res Function(BookingCatalogDateSelected) _then) = _$BookingCatalogDateSelectedCopyWithImpl;
@useResult
$Res call({
 DateTime? date
});




}
/// @nodoc
class _$BookingCatalogDateSelectedCopyWithImpl<$Res>
    implements $BookingCatalogDateSelectedCopyWith<$Res> {
  _$BookingCatalogDateSelectedCopyWithImpl(this._self, this._then);

  final BookingCatalogDateSelected _self;
  final $Res Function(BookingCatalogDateSelected) _then;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = freezed,}) {
  return _then(BookingCatalogDateSelected(
freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class BookingCatalogSlotSelected implements BookingCatalogEvent {
  const BookingCatalogSlotSelected(this.slot);
  

 final  TimeSlotModel? slot;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCatalogSlotSelectedCopyWith<BookingCatalogSlotSelected> get copyWith => _$BookingCatalogSlotSelectedCopyWithImpl<BookingCatalogSlotSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogSlotSelected&&(identical(other.slot, slot) || other.slot == slot));
}


@override
int get hashCode {
    return Object.hash(runtimeType,slot);
}

@override
String toString() {
    return 'BookingCatalogEvent.slotSelected(slot: $slot)';
}


}

/// @nodoc
abstract mixin class $BookingCatalogSlotSelectedCopyWith<$Res> implements $BookingCatalogEventCopyWith<$Res> {
  factory $BookingCatalogSlotSelectedCopyWith(BookingCatalogSlotSelected value, $Res Function(BookingCatalogSlotSelected) _then) = _$BookingCatalogSlotSelectedCopyWithImpl;
@useResult
$Res call({
 TimeSlotModel? slot
});


$TimeSlotModelCopyWith<$Res>? get slot;

}
/// @nodoc
class _$BookingCatalogSlotSelectedCopyWithImpl<$Res>
    implements $BookingCatalogSlotSelectedCopyWith<$Res> {
  _$BookingCatalogSlotSelectedCopyWithImpl(this._self, this._then);

  final BookingCatalogSlotSelected _self;
  final $Res Function(BookingCatalogSlotSelected) _then;

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slot = freezed,}) {
  return _then(BookingCatalogSlotSelected(
freezed == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as TimeSlotModel?,
  ));
}

/// Create a copy of BookingCatalogEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeSlotModelCopyWith<$Res>? get slot {
    if (_self.slot == null) {
    return null;
  }

  return $TimeSlotModelCopyWith<$Res>(_self.slot!, (value) {
    return _then(_self.copyWith(slot: value));
  });
}
}

/// @nodoc
mixin _$BookingCatalogState {

 PageLoadState<FacilityModel> get facilities; PageLoadState<SpecialtyModel> get specialties; PageLoadState<MedicalServiceModel> get services; PageLoadState<DoctorModel> get doctors; PageLoadState<TimeSlotModel> get slots; FacilityModel? get facility; SpecialtyModel? get specialty; MedicalServiceModel? get service; DoctorModel? get doctor;/// Day whose slots are shown (local date, no time).
 DateTime? get date; TimeSlotModel? get slot;/// Days the facility still takes bookings; `null` = unknown, don't limit
/// the date picker.
 List<DateTime>? get availableDates;/// Specialty the loaded doctors / services are filtered by.
 int? get doctorFilterSpecialtyId; int? get serviceFilterSpecialtyId;/// Keyword of the service search; `null` = none.
 String? get serviceSearch;
/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCatalogStateCopyWith<BookingCatalogState> get copyWith => _$BookingCatalogStateCopyWithImpl<BookingCatalogState>(this as BookingCatalogState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingCatalogState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCatalogState&&(identical(other.facilities, _this.facilities) || other.facilities == _this.facilities)&&(identical(other.specialties, _this.specialties) || other.specialties == _this.specialties)&&(identical(other.services, _this.services) || other.services == _this.services)&&(identical(other.doctors, _this.doctors) || other.doctors == _this.doctors)&&(identical(other.slots, _this.slots) || other.slots == _this.slots)&&(identical(other.facility, _this.facility) || other.facility == _this.facility)&&(identical(other.specialty, _this.specialty) || other.specialty == _this.specialty)&&(identical(other.service, _this.service) || other.service == _this.service)&&(identical(other.doctor, _this.doctor) || other.doctor == _this.doctor)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.slot, _this.slot) || other.slot == _this.slot)&&const DeepCollectionEquality().equals(other.availableDates, _this.availableDates)&&(identical(other.doctorFilterSpecialtyId, _this.doctorFilterSpecialtyId) || other.doctorFilterSpecialtyId == _this.doctorFilterSpecialtyId)&&(identical(other.serviceFilterSpecialtyId, _this.serviceFilterSpecialtyId) || other.serviceFilterSpecialtyId == _this.serviceFilterSpecialtyId)&&(identical(other.serviceSearch, _this.serviceSearch) || other.serviceSearch == _this.serviceSearch));
}


@override
int get hashCode {
  final _this = this as BookingCatalogState;
  return Object.hash(runtimeType,_this.facilities,_this.specialties,_this.services,_this.doctors,_this.slots,_this.facility,_this.specialty,_this.service,_this.doctor,_this.date,_this.slot,const DeepCollectionEquality().hash(_this.availableDates),_this.doctorFilterSpecialtyId,_this.serviceFilterSpecialtyId,_this.serviceSearch);
}

@override
String toString() {
  final _this = this as BookingCatalogState;
  return 'BookingCatalogState(facilities: ${_this.facilities}, specialties: ${_this.specialties}, services: ${_this.services}, doctors: ${_this.doctors}, slots: ${_this.slots}, facility: ${_this.facility}, specialty: ${_this.specialty}, service: ${_this.service}, doctor: ${_this.doctor}, date: ${_this.date}, slot: ${_this.slot}, availableDates: ${_this.availableDates}, doctorFilterSpecialtyId: ${_this.doctorFilterSpecialtyId}, serviceFilterSpecialtyId: ${_this.serviceFilterSpecialtyId}, serviceSearch: ${_this.serviceSearch})';
}


}

/// @nodoc
abstract mixin class $BookingCatalogStateCopyWith<$Res>  {
  factory $BookingCatalogStateCopyWith(BookingCatalogState value, $Res Function(BookingCatalogState) _then) = _$BookingCatalogStateCopyWithImpl;
@useResult
$Res call({
 PageLoadState<FacilityModel> facilities, PageLoadState<SpecialtyModel> specialties, PageLoadState<MedicalServiceModel> services, PageLoadState<DoctorModel> doctors, PageLoadState<TimeSlotModel> slots, FacilityModel? facility, SpecialtyModel? specialty, MedicalServiceModel? service, DoctorModel? doctor, DateTime? date, TimeSlotModel? slot, List<DateTime>? availableDates, int? doctorFilterSpecialtyId, int? serviceFilterSpecialtyId, String? serviceSearch
});


$PageLoadStateCopyWith<FacilityModel, $Res> get facilities;$PageLoadStateCopyWith<SpecialtyModel, $Res> get specialties;$PageLoadStateCopyWith<MedicalServiceModel, $Res> get services;$PageLoadStateCopyWith<DoctorModel, $Res> get doctors;$PageLoadStateCopyWith<TimeSlotModel, $Res> get slots;$FacilityModelCopyWith<$Res>? get facility;$SpecialtyModelCopyWith<$Res>? get specialty;$MedicalServiceModelCopyWith<$Res>? get service;$DoctorModelCopyWith<$Res>? get doctor;$TimeSlotModelCopyWith<$Res>? get slot;

}
/// @nodoc
class _$BookingCatalogStateCopyWithImpl<$Res>
    implements $BookingCatalogStateCopyWith<$Res> {
  _$BookingCatalogStateCopyWithImpl(this._self, this._then);

  final BookingCatalogState _self;
  final $Res Function(BookingCatalogState) _then;

/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? facilities = null,Object? specialties = null,Object? services = null,Object? doctors = null,Object? slots = null,Object? facility = freezed,Object? specialty = freezed,Object? service = freezed,Object? doctor = freezed,Object? date = freezed,Object? slot = freezed,Object? availableDates = freezed,Object? doctorFilterSpecialtyId = freezed,Object? serviceFilterSpecialtyId = freezed,Object? serviceSearch = freezed,}) {
  return _then(BookingCatalogState(
facilities: null == facilities ? _self.facilities : facilities // ignore: cast_nullable_to_non_nullable
as PageLoadState<FacilityModel>,specialties: null == specialties ? _self.specialties : specialties // ignore: cast_nullable_to_non_nullable
as PageLoadState<SpecialtyModel>,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as PageLoadState<MedicalServiceModel>,doctors: null == doctors ? _self.doctors : doctors // ignore: cast_nullable_to_non_nullable
as PageLoadState<DoctorModel>,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as PageLoadState<TimeSlotModel>,facility: freezed == facility ? _self.facility : facility // ignore: cast_nullable_to_non_nullable
as FacilityModel?,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as SpecialtyModel?,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as MedicalServiceModel?,doctor: freezed == doctor ? _self.doctor : doctor // ignore: cast_nullable_to_non_nullable
as DoctorModel?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,slot: freezed == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as TimeSlotModel?,availableDates: freezed == availableDates ? _self.availableDates : availableDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>?,doctorFilterSpecialtyId: freezed == doctorFilterSpecialtyId ? _self.doctorFilterSpecialtyId : doctorFilterSpecialtyId // ignore: cast_nullable_to_non_nullable
as int?,serviceFilterSpecialtyId: freezed == serviceFilterSpecialtyId ? _self.serviceFilterSpecialtyId : serviceFilterSpecialtyId // ignore: cast_nullable_to_non_nullable
as int?,serviceSearch: freezed == serviceSearch ? _self.serviceSearch : serviceSearch // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<FacilityModel, $Res> get facilities {
  
  return $PageLoadStateCopyWith<FacilityModel, $Res>(_self.facilities, (value) {
    return _then(_self.copyWith(facilities: value));
  });
}/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<SpecialtyModel, $Res> get specialties {
  
  return $PageLoadStateCopyWith<SpecialtyModel, $Res>(_self.specialties, (value) {
    return _then(_self.copyWith(specialties: value));
  });
}/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<MedicalServiceModel, $Res> get services {
  
  return $PageLoadStateCopyWith<MedicalServiceModel, $Res>(_self.services, (value) {
    return _then(_self.copyWith(services: value));
  });
}/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<DoctorModel, $Res> get doctors {
  
  return $PageLoadStateCopyWith<DoctorModel, $Res>(_self.doctors, (value) {
    return _then(_self.copyWith(doctors: value));
  });
}/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<TimeSlotModel, $Res> get slots {
  
  return $PageLoadStateCopyWith<TimeSlotModel, $Res>(_self.slots, (value) {
    return _then(_self.copyWith(slots: value));
  });
}/// Create a copy of BookingCatalogState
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
}/// Create a copy of BookingCatalogState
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
}/// Create a copy of BookingCatalogState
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
}/// Create a copy of BookingCatalogState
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
}/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeSlotModelCopyWith<$Res>? get slot {
    if (_self.slot == null) {
    return null;
  }

  return $TimeSlotModelCopyWith<$Res>(_self.slot!, (value) {
    return _then(_self.copyWith(slot: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingCatalogState].
extension BookingCatalogStatePatterns on BookingCatalogState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingCatalogState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingCatalogState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingCatalogState value)  $default,){
final _that = this;
switch (_that) {
case _BookingCatalogState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingCatalogState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingCatalogState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PageLoadState<FacilityModel> facilities,  PageLoadState<SpecialtyModel> specialties,  PageLoadState<MedicalServiceModel> services,  PageLoadState<DoctorModel> doctors,  PageLoadState<TimeSlotModel> slots,  FacilityModel? facility,  SpecialtyModel? specialty,  MedicalServiceModel? service,  DoctorModel? doctor,  DateTime? date,  TimeSlotModel? slot,  List<DateTime>? availableDates,  int? doctorFilterSpecialtyId,  int? serviceFilterSpecialtyId,  String? serviceSearch)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingCatalogState() when $default != null:
return $default(_that.facilities,_that.specialties,_that.services,_that.doctors,_that.slots,_that.facility,_that.specialty,_that.service,_that.doctor,_that.date,_that.slot,_that.availableDates,_that.doctorFilterSpecialtyId,_that.serviceFilterSpecialtyId,_that.serviceSearch);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PageLoadState<FacilityModel> facilities,  PageLoadState<SpecialtyModel> specialties,  PageLoadState<MedicalServiceModel> services,  PageLoadState<DoctorModel> doctors,  PageLoadState<TimeSlotModel> slots,  FacilityModel? facility,  SpecialtyModel? specialty,  MedicalServiceModel? service,  DoctorModel? doctor,  DateTime? date,  TimeSlotModel? slot,  List<DateTime>? availableDates,  int? doctorFilterSpecialtyId,  int? serviceFilterSpecialtyId,  String? serviceSearch)  $default,) {final _that = this;
switch (_that) {
case _BookingCatalogState():
return $default(_that.facilities,_that.specialties,_that.services,_that.doctors,_that.slots,_that.facility,_that.specialty,_that.service,_that.doctor,_that.date,_that.slot,_that.availableDates,_that.doctorFilterSpecialtyId,_that.serviceFilterSpecialtyId,_that.serviceSearch);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PageLoadState<FacilityModel> facilities,  PageLoadState<SpecialtyModel> specialties,  PageLoadState<MedicalServiceModel> services,  PageLoadState<DoctorModel> doctors,  PageLoadState<TimeSlotModel> slots,  FacilityModel? facility,  SpecialtyModel? specialty,  MedicalServiceModel? service,  DoctorModel? doctor,  DateTime? date,  TimeSlotModel? slot,  List<DateTime>? availableDates,  int? doctorFilterSpecialtyId,  int? serviceFilterSpecialtyId,  String? serviceSearch)?  $default,) {final _that = this;
switch (_that) {
case _BookingCatalogState() when $default != null:
return $default(_that.facilities,_that.specialties,_that.services,_that.doctors,_that.slots,_that.facility,_that.specialty,_that.service,_that.doctor,_that.date,_that.slot,_that.availableDates,_that.doctorFilterSpecialtyId,_that.serviceFilterSpecialtyId,_that.serviceSearch);case _:
  return null;

}
}

}

/// @nodoc


class _BookingCatalogState extends BookingCatalogState {
  const _BookingCatalogState({this.facilities = const PageLoadState<FacilityModel>(), this.specialties = const PageLoadState<SpecialtyModel>(), this.services = const PageLoadState<MedicalServiceModel>(), this.doctors = const PageLoadState<DoctorModel>(), this.slots = const PageLoadState<TimeSlotModel>(), this.facility, this.specialty, this.service, this.doctor, this.date, this.slot,  List<DateTime>? availableDates, this.doctorFilterSpecialtyId, this.serviceFilterSpecialtyId, this.serviceSearch}): _availableDates = availableDates,super._();
  

@override@JsonKey() final  PageLoadState<FacilityModel> facilities;
@override@JsonKey() final  PageLoadState<SpecialtyModel> specialties;
@override@JsonKey() final  PageLoadState<MedicalServiceModel> services;
@override@JsonKey() final  PageLoadState<DoctorModel> doctors;
@override@JsonKey() final  PageLoadState<TimeSlotModel> slots;
@override final  FacilityModel? facility;
@override final  SpecialtyModel? specialty;
@override final  MedicalServiceModel? service;
@override final  DoctorModel? doctor;
/// Day whose slots are shown (local date, no time).
@override final  DateTime? date;
@override final  TimeSlotModel? slot;
/// Days the facility still takes bookings; `null` = unknown, don't limit
/// the date picker.
 final  List<DateTime>? _availableDates;
/// Days the facility still takes bookings; `null` = unknown, don't limit
/// the date picker.
@override List<DateTime>? get availableDates {
  final value = _availableDates;
  if (value == null) return null;
  if (_availableDates is EqualUnmodifiableListView) return _availableDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Specialty the loaded doctors / services are filtered by.
@override final  int? doctorFilterSpecialtyId;
@override final  int? serviceFilterSpecialtyId;
/// Keyword of the service search; `null` = none.
@override final  String? serviceSearch;

/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingCatalogStateCopyWith<_BookingCatalogState> get copyWith => __$BookingCatalogStateCopyWithImpl<_BookingCatalogState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingCatalogState&&(identical(other.facilities, facilities) || other.facilities == facilities)&&(identical(other.specialties, specialties) || other.specialties == specialties)&&(identical(other.services, services) || other.services == services)&&(identical(other.doctors, doctors) || other.doctors == doctors)&&(identical(other.slots, slots) || other.slots == slots)&&(identical(other.facility, facility) || other.facility == facility)&&(identical(other.specialty, specialty) || other.specialty == specialty)&&(identical(other.service, service) || other.service == service)&&(identical(other.doctor, doctor) || other.doctor == doctor)&&(identical(other.date, date) || other.date == date)&&(identical(other.slot, slot) || other.slot == slot)&&const DeepCollectionEquality().equals(other.availableDates, _availableDates)&&(identical(other.doctorFilterSpecialtyId, doctorFilterSpecialtyId) || other.doctorFilterSpecialtyId == doctorFilterSpecialtyId)&&(identical(other.serviceFilterSpecialtyId, serviceFilterSpecialtyId) || other.serviceFilterSpecialtyId == serviceFilterSpecialtyId)&&(identical(other.serviceSearch, serviceSearch) || other.serviceSearch == serviceSearch));
}


@override
int get hashCode {
    return Object.hash(runtimeType,facilities,specialties,services,doctors,slots,facility,specialty,service,doctor,date,slot,const DeepCollectionEquality().hash(_availableDates),doctorFilterSpecialtyId,serviceFilterSpecialtyId,serviceSearch);
}

@override
String toString() {
    return 'BookingCatalogState(facilities: $facilities, specialties: $specialties, services: $services, doctors: $doctors, slots: $slots, facility: $facility, specialty: $specialty, service: $service, doctor: $doctor, date: $date, slot: $slot, availableDates: $availableDates, doctorFilterSpecialtyId: $doctorFilterSpecialtyId, serviceFilterSpecialtyId: $serviceFilterSpecialtyId, serviceSearch: $serviceSearch)';
}


}

/// @nodoc
abstract mixin class _$BookingCatalogStateCopyWith<$Res> implements $BookingCatalogStateCopyWith<$Res> {
  factory _$BookingCatalogStateCopyWith(_BookingCatalogState value, $Res Function(_BookingCatalogState) _then) = __$BookingCatalogStateCopyWithImpl;
@override @useResult
$Res call({
 PageLoadState<FacilityModel> facilities, PageLoadState<SpecialtyModel> specialties, PageLoadState<MedicalServiceModel> services, PageLoadState<DoctorModel> doctors, PageLoadState<TimeSlotModel> slots, FacilityModel? facility, SpecialtyModel? specialty, MedicalServiceModel? service, DoctorModel? doctor, DateTime? date, TimeSlotModel? slot, List<DateTime>? availableDates, int? doctorFilterSpecialtyId, int? serviceFilterSpecialtyId, String? serviceSearch
});


@override $PageLoadStateCopyWith<FacilityModel, $Res> get facilities;@override $PageLoadStateCopyWith<SpecialtyModel, $Res> get specialties;@override $PageLoadStateCopyWith<MedicalServiceModel, $Res> get services;@override $PageLoadStateCopyWith<DoctorModel, $Res> get doctors;@override $PageLoadStateCopyWith<TimeSlotModel, $Res> get slots;@override $FacilityModelCopyWith<$Res>? get facility;@override $SpecialtyModelCopyWith<$Res>? get specialty;@override $MedicalServiceModelCopyWith<$Res>? get service;@override $DoctorModelCopyWith<$Res>? get doctor;@override $TimeSlotModelCopyWith<$Res>? get slot;

}
/// @nodoc
class __$BookingCatalogStateCopyWithImpl<$Res>
    implements _$BookingCatalogStateCopyWith<$Res> {
  __$BookingCatalogStateCopyWithImpl(this._self, this._then);

  final _BookingCatalogState _self;
  final $Res Function(_BookingCatalogState) _then;

/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? facilities = null,Object? specialties = null,Object? services = null,Object? doctors = null,Object? slots = null,Object? facility = freezed,Object? specialty = freezed,Object? service = freezed,Object? doctor = freezed,Object? date = freezed,Object? slot = freezed,Object? availableDates = freezed,Object? doctorFilterSpecialtyId = freezed,Object? serviceFilterSpecialtyId = freezed,Object? serviceSearch = freezed,}) {
  return _then(_BookingCatalogState(
facilities: null == facilities ? _self.facilities : facilities // ignore: cast_nullable_to_non_nullable
as PageLoadState<FacilityModel>,specialties: null == specialties ? _self.specialties : specialties // ignore: cast_nullable_to_non_nullable
as PageLoadState<SpecialtyModel>,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as PageLoadState<MedicalServiceModel>,doctors: null == doctors ? _self.doctors : doctors // ignore: cast_nullable_to_non_nullable
as PageLoadState<DoctorModel>,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as PageLoadState<TimeSlotModel>,facility: freezed == facility ? _self.facility : facility // ignore: cast_nullable_to_non_nullable
as FacilityModel?,specialty: freezed == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as SpecialtyModel?,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as MedicalServiceModel?,doctor: freezed == doctor ? _self.doctor : doctor // ignore: cast_nullable_to_non_nullable
as DoctorModel?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,slot: freezed == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as TimeSlotModel?,availableDates: freezed == availableDates ? _self._availableDates : availableDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>?,doctorFilterSpecialtyId: freezed == doctorFilterSpecialtyId ? _self.doctorFilterSpecialtyId : doctorFilterSpecialtyId // ignore: cast_nullable_to_non_nullable
as int?,serviceFilterSpecialtyId: freezed == serviceFilterSpecialtyId ? _self.serviceFilterSpecialtyId : serviceFilterSpecialtyId // ignore: cast_nullable_to_non_nullable
as int?,serviceSearch: freezed == serviceSearch ? _self.serviceSearch : serviceSearch // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<FacilityModel, $Res> get facilities {
  
  return $PageLoadStateCopyWith<FacilityModel, $Res>(_self.facilities, (value) {
    return _then(_self.copyWith(facilities: value));
  });
}/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<SpecialtyModel, $Res> get specialties {
  
  return $PageLoadStateCopyWith<SpecialtyModel, $Res>(_self.specialties, (value) {
    return _then(_self.copyWith(specialties: value));
  });
}/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<MedicalServiceModel, $Res> get services {
  
  return $PageLoadStateCopyWith<MedicalServiceModel, $Res>(_self.services, (value) {
    return _then(_self.copyWith(services: value));
  });
}/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<DoctorModel, $Res> get doctors {
  
  return $PageLoadStateCopyWith<DoctorModel, $Res>(_self.doctors, (value) {
    return _then(_self.copyWith(doctors: value));
  });
}/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PageLoadStateCopyWith<TimeSlotModel, $Res> get slots {
  
  return $PageLoadStateCopyWith<TimeSlotModel, $Res>(_self.slots, (value) {
    return _then(_self.copyWith(slots: value));
  });
}/// Create a copy of BookingCatalogState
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
}/// Create a copy of BookingCatalogState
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
}/// Create a copy of BookingCatalogState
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
}/// Create a copy of BookingCatalogState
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
}/// Create a copy of BookingCatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeSlotModelCopyWith<$Res>? get slot {
    if (_self.slot == null) {
    return null;
  }

  return $TimeSlotModelCopyWith<$Res>(_self.slot!, (value) {
    return _then(_self.copyWith(slot: value));
  });
}
}

// dart format on
