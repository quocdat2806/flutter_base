// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppointmentModel {

 int get id; String get appointmentCode; String get patientFullName; String get patientPhone;@LenientDateTimeConverter() DateTime? get patientDob; String? get patientGender;/// Set when the account was deleted: hide identifying data.
 String? get userDeleteAt; String get facilityName; String? get doctorName; String? get specialtyName; String? get serviceName;@LenientDateTimeConverter() DateTime? get appointmentDate;/// `HH:mm:ss` (time of day).
 String get startTime; String get endTime; String? get reason;@JsonKey(fromJson: AppointmentStatus.fromJson) AppointmentStatus get status;@JsonKey(fromJson: WaitingStatus.fromJson) WaitingStatus? get waitingStatus;/// Vietnamese status label from the backend (one per status).
 String get displayStatus;/// Patient may cancel (decided by the backend).
@LenientBoolConverter() bool get canCancel; String? get cskhNote;@LenientDateTimeConverter() DateTime? get createdAt;/// Set when booked for a family member.
@LenientIntConverter() int? get familyMemberId; Object? get relationship;@LenientIntConverter() int? get facilityId;@LenientIntConverter() int? get doctorId;@LenientIntConverter() int? get specialtyId;@LenientIntConverter() int? get serviceId;@LenientIntConverter() int? get slotId;@JsonKey(fromJson: _asString) String? get patientId;@JsonKey(fromJson: MicomPushStatus.fromJson) MicomPushStatus? get micomPushStatus;/// MICOM booking id (REL001) once pushed.
 String? get micomRelid;@JsonKey(fromJson: parseMicomCandidates) List<MicomCandidateModel> get micomCandidates;/// Why staff must pick the record (`WAITING_PATIENT`) or why the push
/// failed.
 String? get micomPushReason;/// `APP`, `CSKH` or `JOB`.
 String? get statusSource;/// Only in cancel / reschedule responses of a pushed appointment: staff
/// must fix [micomRelid] in MICOM by hand; the envelope `message` says
/// what to do.
@LenientBoolConverter() bool get micomFixRequired;/// Staff can cancel without fixing MICOM (not pushed yet).
@LenientBoolConverter() bool get canStaffCancelUnpushed;/// Staff member handling the appointment.
@LenientIntConverter() int? get acceptedById; String? get acceptedByName;@LenientBoolConverter() bool get acceptedByMe;/// MICOM visit id (REG001.REGID) matched when the patient came.
 String? get micomRegid;/// MICOM facility code of the appointment (`S006`…).
 String? get facilityCode;@LenientDateTimeConverter() DateTime? get acceptedAt;@LenientDateTimeConverter() DateTime? get confirmedAt;@LenientDateTimeConverter() DateTime? get checkedInAt;@LenientDateTimeConverter() DateTime? get missedAt;@LenientDateTimeConverter() DateTime? get cancelledAt;@LenientDateTimeConverter() DateTime? get updatedAt; String? get cancelReason;/// Staff account that booked it; `null` = booked by the patient.
 String? get bookedBy;
/// Create a copy of AppointmentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppointmentModelCopyWith<AppointmentModel> get copyWith => _$AppointmentModelCopyWithImpl<AppointmentModel>(this as AppointmentModel, _$identity);

  /// Serializes this AppointmentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppointmentModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppointmentModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.appointmentCode, _this.appointmentCode) || other.appointmentCode == _this.appointmentCode)&&(identical(other.patientFullName, _this.patientFullName) || other.patientFullName == _this.patientFullName)&&(identical(other.patientPhone, _this.patientPhone) || other.patientPhone == _this.patientPhone)&&(identical(other.patientDob, _this.patientDob) || other.patientDob == _this.patientDob)&&(identical(other.patientGender, _this.patientGender) || other.patientGender == _this.patientGender)&&(identical(other.userDeleteAt, _this.userDeleteAt) || other.userDeleteAt == _this.userDeleteAt)&&(identical(other.facilityName, _this.facilityName) || other.facilityName == _this.facilityName)&&(identical(other.doctorName, _this.doctorName) || other.doctorName == _this.doctorName)&&(identical(other.specialtyName, _this.specialtyName) || other.specialtyName == _this.specialtyName)&&(identical(other.serviceName, _this.serviceName) || other.serviceName == _this.serviceName)&&(identical(other.appointmentDate, _this.appointmentDate) || other.appointmentDate == _this.appointmentDate)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.waitingStatus, _this.waitingStatus) || other.waitingStatus == _this.waitingStatus)&&(identical(other.displayStatus, _this.displayStatus) || other.displayStatus == _this.displayStatus)&&(identical(other.canCancel, _this.canCancel) || other.canCancel == _this.canCancel)&&(identical(other.cskhNote, _this.cskhNote) || other.cskhNote == _this.cskhNote)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.familyMemberId, _this.familyMemberId) || other.familyMemberId == _this.familyMemberId)&&const DeepCollectionEquality().equals(other.relationship, _this.relationship)&&(identical(other.facilityId, _this.facilityId) || other.facilityId == _this.facilityId)&&(identical(other.doctorId, _this.doctorId) || other.doctorId == _this.doctorId)&&(identical(other.specialtyId, _this.specialtyId) || other.specialtyId == _this.specialtyId)&&(identical(other.serviceId, _this.serviceId) || other.serviceId == _this.serviceId)&&(identical(other.slotId, _this.slotId) || other.slotId == _this.slotId)&&(identical(other.patientId, _this.patientId) || other.patientId == _this.patientId)&&(identical(other.micomPushStatus, _this.micomPushStatus) || other.micomPushStatus == _this.micomPushStatus)&&(identical(other.micomRelid, _this.micomRelid) || other.micomRelid == _this.micomRelid)&&const DeepCollectionEquality().equals(other.micomCandidates, _this.micomCandidates)&&(identical(other.micomPushReason, _this.micomPushReason) || other.micomPushReason == _this.micomPushReason)&&(identical(other.statusSource, _this.statusSource) || other.statusSource == _this.statusSource)&&(identical(other.micomFixRequired, _this.micomFixRequired) || other.micomFixRequired == _this.micomFixRequired)&&(identical(other.canStaffCancelUnpushed, _this.canStaffCancelUnpushed) || other.canStaffCancelUnpushed == _this.canStaffCancelUnpushed)&&(identical(other.acceptedById, _this.acceptedById) || other.acceptedById == _this.acceptedById)&&(identical(other.acceptedByName, _this.acceptedByName) || other.acceptedByName == _this.acceptedByName)&&(identical(other.acceptedByMe, _this.acceptedByMe) || other.acceptedByMe == _this.acceptedByMe)&&(identical(other.micomRegid, _this.micomRegid) || other.micomRegid == _this.micomRegid)&&(identical(other.facilityCode, _this.facilityCode) || other.facilityCode == _this.facilityCode)&&(identical(other.acceptedAt, _this.acceptedAt) || other.acceptedAt == _this.acceptedAt)&&(identical(other.confirmedAt, _this.confirmedAt) || other.confirmedAt == _this.confirmedAt)&&(identical(other.checkedInAt, _this.checkedInAt) || other.checkedInAt == _this.checkedInAt)&&(identical(other.missedAt, _this.missedAt) || other.missedAt == _this.missedAt)&&(identical(other.cancelledAt, _this.cancelledAt) || other.cancelledAt == _this.cancelledAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.cancelReason, _this.cancelReason) || other.cancelReason == _this.cancelReason)&&(identical(other.bookedBy, _this.bookedBy) || other.bookedBy == _this.bookedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppointmentModel;
  return Object.hashAll([runtimeType,_this.id,_this.appointmentCode,_this.patientFullName,_this.patientPhone,_this.patientDob,_this.patientGender,_this.userDeleteAt,_this.facilityName,_this.doctorName,_this.specialtyName,_this.serviceName,_this.appointmentDate,_this.startTime,_this.endTime,_this.reason,_this.status,_this.waitingStatus,_this.displayStatus,_this.canCancel,_this.cskhNote,_this.createdAt,_this.familyMemberId,const DeepCollectionEquality().hash(_this.relationship),_this.facilityId,_this.doctorId,_this.specialtyId,_this.serviceId,_this.slotId,_this.patientId,_this.micomPushStatus,_this.micomRelid,const DeepCollectionEquality().hash(_this.micomCandidates),_this.micomPushReason,_this.statusSource,_this.micomFixRequired,_this.canStaffCancelUnpushed,_this.acceptedById,_this.acceptedByName,_this.acceptedByMe,_this.micomRegid,_this.facilityCode,_this.acceptedAt,_this.confirmedAt,_this.checkedInAt,_this.missedAt,_this.cancelledAt,_this.updatedAt,_this.cancelReason,_this.bookedBy]);
}

@override
String toString() {
  final _this = this as AppointmentModel;
  return 'AppointmentModel(id: ${_this.id}, appointmentCode: ${_this.appointmentCode}, patientFullName: ${_this.patientFullName}, patientPhone: ${_this.patientPhone}, patientDob: ${_this.patientDob}, patientGender: ${_this.patientGender}, userDeleteAt: ${_this.userDeleteAt}, facilityName: ${_this.facilityName}, doctorName: ${_this.doctorName}, specialtyName: ${_this.specialtyName}, serviceName: ${_this.serviceName}, appointmentDate: ${_this.appointmentDate}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, reason: ${_this.reason}, status: ${_this.status}, waitingStatus: ${_this.waitingStatus}, displayStatus: ${_this.displayStatus}, canCancel: ${_this.canCancel}, cskhNote: ${_this.cskhNote}, createdAt: ${_this.createdAt}, familyMemberId: ${_this.familyMemberId}, relationship: ${_this.relationship}, facilityId: ${_this.facilityId}, doctorId: ${_this.doctorId}, specialtyId: ${_this.specialtyId}, serviceId: ${_this.serviceId}, slotId: ${_this.slotId}, patientId: ${_this.patientId}, micomPushStatus: ${_this.micomPushStatus}, micomRelid: ${_this.micomRelid}, micomCandidates: ${_this.micomCandidates}, micomPushReason: ${_this.micomPushReason}, statusSource: ${_this.statusSource}, micomFixRequired: ${_this.micomFixRequired}, canStaffCancelUnpushed: ${_this.canStaffCancelUnpushed}, acceptedById: ${_this.acceptedById}, acceptedByName: ${_this.acceptedByName}, acceptedByMe: ${_this.acceptedByMe}, micomRegid: ${_this.micomRegid}, facilityCode: ${_this.facilityCode}, acceptedAt: ${_this.acceptedAt}, confirmedAt: ${_this.confirmedAt}, checkedInAt: ${_this.checkedInAt}, missedAt: ${_this.missedAt}, cancelledAt: ${_this.cancelledAt}, updatedAt: ${_this.updatedAt}, cancelReason: ${_this.cancelReason}, bookedBy: ${_this.bookedBy})';
}


}

/// @nodoc
abstract mixin class $AppointmentModelCopyWith<$Res>  {
  factory $AppointmentModelCopyWith(AppointmentModel value, $Res Function(AppointmentModel) _then) = _$AppointmentModelCopyWithImpl;
@useResult
$Res call({
 int id, String appointmentCode, String patientFullName, String patientPhone,@LenientDateTimeConverter() DateTime? patientDob, String? patientGender, String? userDeleteAt, String facilityName, String? doctorName, String? specialtyName, String? serviceName,@LenientDateTimeConverter() DateTime? appointmentDate, String startTime, String endTime, String? reason,@JsonKey(fromJson: AppointmentStatus.fromJson) AppointmentStatus status,@JsonKey(fromJson: WaitingStatus.fromJson) WaitingStatus? waitingStatus, String displayStatus,@LenientBoolConverter() bool canCancel, String? cskhNote,@LenientDateTimeConverter() DateTime? createdAt,@LenientIntConverter() int? familyMemberId, Object? relationship,@LenientIntConverter() int? facilityId,@LenientIntConverter() int? doctorId,@LenientIntConverter() int? specialtyId,@LenientIntConverter() int? serviceId,@LenientIntConverter() int? slotId,@JsonKey(fromJson: _asString) String? patientId,@JsonKey(fromJson: MicomPushStatus.fromJson) MicomPushStatus? micomPushStatus, String? micomRelid,@JsonKey(fromJson: parseMicomCandidates) List<MicomCandidateModel> micomCandidates, String? micomPushReason, String? statusSource,@LenientBoolConverter() bool micomFixRequired,@LenientBoolConverter() bool canStaffCancelUnpushed,@LenientIntConverter() int? acceptedById, String? acceptedByName,@LenientBoolConverter() bool acceptedByMe, String? micomRegid, String? facilityCode,@LenientDateTimeConverter() DateTime? acceptedAt,@LenientDateTimeConverter() DateTime? confirmedAt,@LenientDateTimeConverter() DateTime? checkedInAt,@LenientDateTimeConverter() DateTime? missedAt,@LenientDateTimeConverter() DateTime? cancelledAt,@LenientDateTimeConverter() DateTime? updatedAt, String? cancelReason, String? bookedBy
});




}
/// @nodoc
class _$AppointmentModelCopyWithImpl<$Res>
    implements $AppointmentModelCopyWith<$Res> {
  _$AppointmentModelCopyWithImpl(this._self, this._then);

  final AppointmentModel _self;
  final $Res Function(AppointmentModel) _then;

/// Create a copy of AppointmentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? appointmentCode = null,Object? patientFullName = null,Object? patientPhone = null,Object? patientDob = freezed,Object? patientGender = freezed,Object? userDeleteAt = freezed,Object? facilityName = null,Object? doctorName = freezed,Object? specialtyName = freezed,Object? serviceName = freezed,Object? appointmentDate = freezed,Object? startTime = null,Object? endTime = null,Object? reason = freezed,Object? status = null,Object? waitingStatus = freezed,Object? displayStatus = null,Object? canCancel = null,Object? cskhNote = freezed,Object? createdAt = freezed,Object? familyMemberId = freezed,Object? relationship = freezed,Object? facilityId = freezed,Object? doctorId = freezed,Object? specialtyId = freezed,Object? serviceId = freezed,Object? slotId = freezed,Object? patientId = freezed,Object? micomPushStatus = freezed,Object? micomRelid = freezed,Object? micomCandidates = null,Object? micomPushReason = freezed,Object? statusSource = freezed,Object? micomFixRequired = null,Object? canStaffCancelUnpushed = null,Object? acceptedById = freezed,Object? acceptedByName = freezed,Object? acceptedByMe = null,Object? micomRegid = freezed,Object? facilityCode = freezed,Object? acceptedAt = freezed,Object? confirmedAt = freezed,Object? checkedInAt = freezed,Object? missedAt = freezed,Object? cancelledAt = freezed,Object? updatedAt = freezed,Object? cancelReason = freezed,Object? bookedBy = freezed,}) {
  return _then(AppointmentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,appointmentCode: null == appointmentCode ? _self.appointmentCode : appointmentCode // ignore: cast_nullable_to_non_nullable
as String,patientFullName: null == patientFullName ? _self.patientFullName : patientFullName // ignore: cast_nullable_to_non_nullable
as String,patientPhone: null == patientPhone ? _self.patientPhone : patientPhone // ignore: cast_nullable_to_non_nullable
as String,patientDob: freezed == patientDob ? _self.patientDob : patientDob // ignore: cast_nullable_to_non_nullable
as DateTime?,patientGender: freezed == patientGender ? _self.patientGender : patientGender // ignore: cast_nullable_to_non_nullable
as String?,userDeleteAt: freezed == userDeleteAt ? _self.userDeleteAt : userDeleteAt // ignore: cast_nullable_to_non_nullable
as String?,facilityName: null == facilityName ? _self.facilityName : facilityName // ignore: cast_nullable_to_non_nullable
as String,doctorName: freezed == doctorName ? _self.doctorName : doctorName // ignore: cast_nullable_to_non_nullable
as String?,specialtyName: freezed == specialtyName ? _self.specialtyName : specialtyName // ignore: cast_nullable_to_non_nullable
as String?,serviceName: freezed == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String?,appointmentDate: freezed == appointmentDate ? _self.appointmentDate : appointmentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppointmentStatus,waitingStatus: freezed == waitingStatus ? _self.waitingStatus : waitingStatus // ignore: cast_nullable_to_non_nullable
as WaitingStatus?,displayStatus: null == displayStatus ? _self.displayStatus : displayStatus // ignore: cast_nullable_to_non_nullable
as String,canCancel: null == canCancel ? _self.canCancel : canCancel // ignore: cast_nullable_to_non_nullable
as bool,cskhNote: freezed == cskhNote ? _self.cskhNote : cskhNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,familyMemberId: freezed == familyMemberId ? _self.familyMemberId : familyMemberId // ignore: cast_nullable_to_non_nullable
as int?,relationship: freezed == relationship ? _self.relationship : relationship ,facilityId: freezed == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int?,doctorId: freezed == doctorId ? _self.doctorId : doctorId // ignore: cast_nullable_to_non_nullable
as int?,specialtyId: freezed == specialtyId ? _self.specialtyId : specialtyId // ignore: cast_nullable_to_non_nullable
as int?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as int?,slotId: freezed == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as int?,patientId: freezed == patientId ? _self.patientId : patientId // ignore: cast_nullable_to_non_nullable
as String?,micomPushStatus: freezed == micomPushStatus ? _self.micomPushStatus : micomPushStatus // ignore: cast_nullable_to_non_nullable
as MicomPushStatus?,micomRelid: freezed == micomRelid ? _self.micomRelid : micomRelid // ignore: cast_nullable_to_non_nullable
as String?,micomCandidates: null == micomCandidates ? _self.micomCandidates : micomCandidates // ignore: cast_nullable_to_non_nullable
as List<MicomCandidateModel>,micomPushReason: freezed == micomPushReason ? _self.micomPushReason : micomPushReason // ignore: cast_nullable_to_non_nullable
as String?,statusSource: freezed == statusSource ? _self.statusSource : statusSource // ignore: cast_nullable_to_non_nullable
as String?,micomFixRequired: null == micomFixRequired ? _self.micomFixRequired : micomFixRequired // ignore: cast_nullable_to_non_nullable
as bool,canStaffCancelUnpushed: null == canStaffCancelUnpushed ? _self.canStaffCancelUnpushed : canStaffCancelUnpushed // ignore: cast_nullable_to_non_nullable
as bool,acceptedById: freezed == acceptedById ? _self.acceptedById : acceptedById // ignore: cast_nullable_to_non_nullable
as int?,acceptedByName: freezed == acceptedByName ? _self.acceptedByName : acceptedByName // ignore: cast_nullable_to_non_nullable
as String?,acceptedByMe: null == acceptedByMe ? _self.acceptedByMe : acceptedByMe // ignore: cast_nullable_to_non_nullable
as bool,micomRegid: freezed == micomRegid ? _self.micomRegid : micomRegid // ignore: cast_nullable_to_non_nullable
as String?,facilityCode: freezed == facilityCode ? _self.facilityCode : facilityCode // ignore: cast_nullable_to_non_nullable
as String?,acceptedAt: freezed == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkedInAt: freezed == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,missedAt: freezed == missedAt ? _self.missedAt : missedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,bookedBy: freezed == bookedBy ? _self.bookedBy : bookedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppointmentModel].
extension AppointmentModelPatterns on AppointmentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppointmentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppointmentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppointmentModel value)  $default,){
final _that = this;
switch (_that) {
case _AppointmentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppointmentModel value)?  $default,){
final _that = this;
switch (_that) {
case _AppointmentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String appointmentCode,  String patientFullName,  String patientPhone, @LenientDateTimeConverter()  DateTime? patientDob,  String? patientGender,  String? userDeleteAt,  String facilityName,  String? doctorName,  String? specialtyName,  String? serviceName, @LenientDateTimeConverter()  DateTime? appointmentDate,  String startTime,  String endTime,  String? reason, @JsonKey(fromJson: AppointmentStatus.fromJson)  AppointmentStatus status, @JsonKey(fromJson: WaitingStatus.fromJson)  WaitingStatus? waitingStatus,  String displayStatus, @LenientBoolConverter()  bool canCancel,  String? cskhNote, @LenientDateTimeConverter()  DateTime? createdAt, @LenientIntConverter()  int? familyMemberId,  Object? relationship, @LenientIntConverter()  int? facilityId, @LenientIntConverter()  int? doctorId, @LenientIntConverter()  int? specialtyId, @LenientIntConverter()  int? serviceId, @LenientIntConverter()  int? slotId, @JsonKey(fromJson: _asString)  String? patientId, @JsonKey(fromJson: MicomPushStatus.fromJson)  MicomPushStatus? micomPushStatus,  String? micomRelid, @JsonKey(fromJson: parseMicomCandidates)  List<MicomCandidateModel> micomCandidates,  String? micomPushReason,  String? statusSource, @LenientBoolConverter()  bool micomFixRequired, @LenientBoolConverter()  bool canStaffCancelUnpushed, @LenientIntConverter()  int? acceptedById,  String? acceptedByName, @LenientBoolConverter()  bool acceptedByMe,  String? micomRegid,  String? facilityCode, @LenientDateTimeConverter()  DateTime? acceptedAt, @LenientDateTimeConverter()  DateTime? confirmedAt, @LenientDateTimeConverter()  DateTime? checkedInAt, @LenientDateTimeConverter()  DateTime? missedAt, @LenientDateTimeConverter()  DateTime? cancelledAt, @LenientDateTimeConverter()  DateTime? updatedAt,  String? cancelReason,  String? bookedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppointmentModel() when $default != null:
return $default(_that.id,_that.appointmentCode,_that.patientFullName,_that.patientPhone,_that.patientDob,_that.patientGender,_that.userDeleteAt,_that.facilityName,_that.doctorName,_that.specialtyName,_that.serviceName,_that.appointmentDate,_that.startTime,_that.endTime,_that.reason,_that.status,_that.waitingStatus,_that.displayStatus,_that.canCancel,_that.cskhNote,_that.createdAt,_that.familyMemberId,_that.relationship,_that.facilityId,_that.doctorId,_that.specialtyId,_that.serviceId,_that.slotId,_that.patientId,_that.micomPushStatus,_that.micomRelid,_that.micomCandidates,_that.micomPushReason,_that.statusSource,_that.micomFixRequired,_that.canStaffCancelUnpushed,_that.acceptedById,_that.acceptedByName,_that.acceptedByMe,_that.micomRegid,_that.facilityCode,_that.acceptedAt,_that.confirmedAt,_that.checkedInAt,_that.missedAt,_that.cancelledAt,_that.updatedAt,_that.cancelReason,_that.bookedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String appointmentCode,  String patientFullName,  String patientPhone, @LenientDateTimeConverter()  DateTime? patientDob,  String? patientGender,  String? userDeleteAt,  String facilityName,  String? doctorName,  String? specialtyName,  String? serviceName, @LenientDateTimeConverter()  DateTime? appointmentDate,  String startTime,  String endTime,  String? reason, @JsonKey(fromJson: AppointmentStatus.fromJson)  AppointmentStatus status, @JsonKey(fromJson: WaitingStatus.fromJson)  WaitingStatus? waitingStatus,  String displayStatus, @LenientBoolConverter()  bool canCancel,  String? cskhNote, @LenientDateTimeConverter()  DateTime? createdAt, @LenientIntConverter()  int? familyMemberId,  Object? relationship, @LenientIntConverter()  int? facilityId, @LenientIntConverter()  int? doctorId, @LenientIntConverter()  int? specialtyId, @LenientIntConverter()  int? serviceId, @LenientIntConverter()  int? slotId, @JsonKey(fromJson: _asString)  String? patientId, @JsonKey(fromJson: MicomPushStatus.fromJson)  MicomPushStatus? micomPushStatus,  String? micomRelid, @JsonKey(fromJson: parseMicomCandidates)  List<MicomCandidateModel> micomCandidates,  String? micomPushReason,  String? statusSource, @LenientBoolConverter()  bool micomFixRequired, @LenientBoolConverter()  bool canStaffCancelUnpushed, @LenientIntConverter()  int? acceptedById,  String? acceptedByName, @LenientBoolConverter()  bool acceptedByMe,  String? micomRegid,  String? facilityCode, @LenientDateTimeConverter()  DateTime? acceptedAt, @LenientDateTimeConverter()  DateTime? confirmedAt, @LenientDateTimeConverter()  DateTime? checkedInAt, @LenientDateTimeConverter()  DateTime? missedAt, @LenientDateTimeConverter()  DateTime? cancelledAt, @LenientDateTimeConverter()  DateTime? updatedAt,  String? cancelReason,  String? bookedBy)  $default,) {final _that = this;
switch (_that) {
case _AppointmentModel():
return $default(_that.id,_that.appointmentCode,_that.patientFullName,_that.patientPhone,_that.patientDob,_that.patientGender,_that.userDeleteAt,_that.facilityName,_that.doctorName,_that.specialtyName,_that.serviceName,_that.appointmentDate,_that.startTime,_that.endTime,_that.reason,_that.status,_that.waitingStatus,_that.displayStatus,_that.canCancel,_that.cskhNote,_that.createdAt,_that.familyMemberId,_that.relationship,_that.facilityId,_that.doctorId,_that.specialtyId,_that.serviceId,_that.slotId,_that.patientId,_that.micomPushStatus,_that.micomRelid,_that.micomCandidates,_that.micomPushReason,_that.statusSource,_that.micomFixRequired,_that.canStaffCancelUnpushed,_that.acceptedById,_that.acceptedByName,_that.acceptedByMe,_that.micomRegid,_that.facilityCode,_that.acceptedAt,_that.confirmedAt,_that.checkedInAt,_that.missedAt,_that.cancelledAt,_that.updatedAt,_that.cancelReason,_that.bookedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String appointmentCode,  String patientFullName,  String patientPhone, @LenientDateTimeConverter()  DateTime? patientDob,  String? patientGender,  String? userDeleteAt,  String facilityName,  String? doctorName,  String? specialtyName,  String? serviceName, @LenientDateTimeConverter()  DateTime? appointmentDate,  String startTime,  String endTime,  String? reason, @JsonKey(fromJson: AppointmentStatus.fromJson)  AppointmentStatus status, @JsonKey(fromJson: WaitingStatus.fromJson)  WaitingStatus? waitingStatus,  String displayStatus, @LenientBoolConverter()  bool canCancel,  String? cskhNote, @LenientDateTimeConverter()  DateTime? createdAt, @LenientIntConverter()  int? familyMemberId,  Object? relationship, @LenientIntConverter()  int? facilityId, @LenientIntConverter()  int? doctorId, @LenientIntConverter()  int? specialtyId, @LenientIntConverter()  int? serviceId, @LenientIntConverter()  int? slotId, @JsonKey(fromJson: _asString)  String? patientId, @JsonKey(fromJson: MicomPushStatus.fromJson)  MicomPushStatus? micomPushStatus,  String? micomRelid, @JsonKey(fromJson: parseMicomCandidates)  List<MicomCandidateModel> micomCandidates,  String? micomPushReason,  String? statusSource, @LenientBoolConverter()  bool micomFixRequired, @LenientBoolConverter()  bool canStaffCancelUnpushed, @LenientIntConverter()  int? acceptedById,  String? acceptedByName, @LenientBoolConverter()  bool acceptedByMe,  String? micomRegid,  String? facilityCode, @LenientDateTimeConverter()  DateTime? acceptedAt, @LenientDateTimeConverter()  DateTime? confirmedAt, @LenientDateTimeConverter()  DateTime? checkedInAt, @LenientDateTimeConverter()  DateTime? missedAt, @LenientDateTimeConverter()  DateTime? cancelledAt, @LenientDateTimeConverter()  DateTime? updatedAt,  String? cancelReason,  String? bookedBy)?  $default,) {final _that = this;
switch (_that) {
case _AppointmentModel() when $default != null:
return $default(_that.id,_that.appointmentCode,_that.patientFullName,_that.patientPhone,_that.patientDob,_that.patientGender,_that.userDeleteAt,_that.facilityName,_that.doctorName,_that.specialtyName,_that.serviceName,_that.appointmentDate,_that.startTime,_that.endTime,_that.reason,_that.status,_that.waitingStatus,_that.displayStatus,_that.canCancel,_that.cskhNote,_that.createdAt,_that.familyMemberId,_that.relationship,_that.facilityId,_that.doctorId,_that.specialtyId,_that.serviceId,_that.slotId,_that.patientId,_that.micomPushStatus,_that.micomRelid,_that.micomCandidates,_that.micomPushReason,_that.statusSource,_that.micomFixRequired,_that.canStaffCancelUnpushed,_that.acceptedById,_that.acceptedByName,_that.acceptedByMe,_that.micomRegid,_that.facilityCode,_that.acceptedAt,_that.confirmedAt,_that.checkedInAt,_that.missedAt,_that.cancelledAt,_that.updatedAt,_that.cancelReason,_that.bookedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppointmentModel extends AppointmentModel {
  const _AppointmentModel({required this.id, this.appointmentCode = '', this.patientFullName = '', this.patientPhone = '', @LenientDateTimeConverter() this.patientDob, this.patientGender, this.userDeleteAt, this.facilityName = '', this.doctorName, this.specialtyName, this.serviceName, @LenientDateTimeConverter() this.appointmentDate, this.startTime = '', this.endTime = '', this.reason, @JsonKey(fromJson: AppointmentStatus.fromJson) this.status = AppointmentStatus.unknown, @JsonKey(fromJson: WaitingStatus.fromJson) this.waitingStatus, this.displayStatus = '', @LenientBoolConverter() this.canCancel = false, this.cskhNote, @LenientDateTimeConverter() this.createdAt, @LenientIntConverter() this.familyMemberId, this.relationship, @LenientIntConverter() this.facilityId, @LenientIntConverter() this.doctorId, @LenientIntConverter() this.specialtyId, @LenientIntConverter() this.serviceId, @LenientIntConverter() this.slotId, @JsonKey(fromJson: _asString) this.patientId, @JsonKey(fromJson: MicomPushStatus.fromJson) this.micomPushStatus, this.micomRelid, @JsonKey(fromJson: parseMicomCandidates)  List<MicomCandidateModel> micomCandidates = const [], this.micomPushReason, this.statusSource, @LenientBoolConverter() this.micomFixRequired = false, @LenientBoolConverter() this.canStaffCancelUnpushed = false, @LenientIntConverter() this.acceptedById, this.acceptedByName, @LenientBoolConverter() this.acceptedByMe = false, this.micomRegid, this.facilityCode, @LenientDateTimeConverter() this.acceptedAt, @LenientDateTimeConverter() this.confirmedAt, @LenientDateTimeConverter() this.checkedInAt, @LenientDateTimeConverter() this.missedAt, @LenientDateTimeConverter() this.cancelledAt, @LenientDateTimeConverter() this.updatedAt, this.cancelReason, this.bookedBy}): _micomCandidates = micomCandidates,super._();
  factory _AppointmentModel.fromJson(Map<String, dynamic> json) => _$AppointmentModelFromJson(json);

@override final  int id;
@override@JsonKey() final  String appointmentCode;
@override@JsonKey() final  String patientFullName;
@override@JsonKey() final  String patientPhone;
@override@LenientDateTimeConverter() final  DateTime? patientDob;
@override final  String? patientGender;
/// Set when the account was deleted: hide identifying data.
@override final  String? userDeleteAt;
@override@JsonKey() final  String facilityName;
@override final  String? doctorName;
@override final  String? specialtyName;
@override final  String? serviceName;
@override@LenientDateTimeConverter() final  DateTime? appointmentDate;
/// `HH:mm:ss` (time of day).
@override@JsonKey() final  String startTime;
@override@JsonKey() final  String endTime;
@override final  String? reason;
@override@JsonKey(fromJson: AppointmentStatus.fromJson) final  AppointmentStatus status;
@override@JsonKey(fromJson: WaitingStatus.fromJson) final  WaitingStatus? waitingStatus;
/// Vietnamese status label from the backend (one per status).
@override@JsonKey() final  String displayStatus;
/// Patient may cancel (decided by the backend).
@override@JsonKey()@LenientBoolConverter() final  bool canCancel;
@override final  String? cskhNote;
@override@LenientDateTimeConverter() final  DateTime? createdAt;
/// Set when booked for a family member.
@override@LenientIntConverter() final  int? familyMemberId;
@override final  Object? relationship;
@override@LenientIntConverter() final  int? facilityId;
@override@LenientIntConverter() final  int? doctorId;
@override@LenientIntConverter() final  int? specialtyId;
@override@LenientIntConverter() final  int? serviceId;
@override@LenientIntConverter() final  int? slotId;
@override@JsonKey(fromJson: _asString) final  String? patientId;
@override@JsonKey(fromJson: MicomPushStatus.fromJson) final  MicomPushStatus? micomPushStatus;
/// MICOM booking id (REL001) once pushed.
@override final  String? micomRelid;
 final  List<MicomCandidateModel> _micomCandidates;
@override@JsonKey(fromJson: parseMicomCandidates) List<MicomCandidateModel> get micomCandidates {
  if (_micomCandidates is EqualUnmodifiableListView) return _micomCandidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_micomCandidates);
}

/// Why staff must pick the record (`WAITING_PATIENT`) or why the push
/// failed.
@override final  String? micomPushReason;
/// `APP`, `CSKH` or `JOB`.
@override final  String? statusSource;
/// Only in cancel / reschedule responses of a pushed appointment: staff
/// must fix [micomRelid] in MICOM by hand; the envelope `message` says
/// what to do.
@override@JsonKey()@LenientBoolConverter() final  bool micomFixRequired;
/// Staff can cancel without fixing MICOM (not pushed yet).
@override@JsonKey()@LenientBoolConverter() final  bool canStaffCancelUnpushed;
/// Staff member handling the appointment.
@override@LenientIntConverter() final  int? acceptedById;
@override final  String? acceptedByName;
@override@JsonKey()@LenientBoolConverter() final  bool acceptedByMe;
/// MICOM visit id (REG001.REGID) matched when the patient came.
@override final  String? micomRegid;
/// MICOM facility code of the appointment (`S006`…).
@override final  String? facilityCode;
@override@LenientDateTimeConverter() final  DateTime? acceptedAt;
@override@LenientDateTimeConverter() final  DateTime? confirmedAt;
@override@LenientDateTimeConverter() final  DateTime? checkedInAt;
@override@LenientDateTimeConverter() final  DateTime? missedAt;
@override@LenientDateTimeConverter() final  DateTime? cancelledAt;
@override@LenientDateTimeConverter() final  DateTime? updatedAt;
@override final  String? cancelReason;
/// Staff account that booked it; `null` = booked by the patient.
@override final  String? bookedBy;

/// Create a copy of AppointmentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppointmentModelCopyWith<_AppointmentModel> get copyWith => __$AppointmentModelCopyWithImpl<_AppointmentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppointmentModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppointmentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.appointmentCode, appointmentCode) || other.appointmentCode == appointmentCode)&&(identical(other.patientFullName, patientFullName) || other.patientFullName == patientFullName)&&(identical(other.patientPhone, patientPhone) || other.patientPhone == patientPhone)&&(identical(other.patientDob, patientDob) || other.patientDob == patientDob)&&(identical(other.patientGender, patientGender) || other.patientGender == patientGender)&&(identical(other.userDeleteAt, userDeleteAt) || other.userDeleteAt == userDeleteAt)&&(identical(other.facilityName, facilityName) || other.facilityName == facilityName)&&(identical(other.doctorName, doctorName) || other.doctorName == doctorName)&&(identical(other.specialtyName, specialtyName) || other.specialtyName == specialtyName)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.appointmentDate, appointmentDate) || other.appointmentDate == appointmentDate)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.status, status) || other.status == status)&&(identical(other.waitingStatus, waitingStatus) || other.waitingStatus == waitingStatus)&&(identical(other.displayStatus, displayStatus) || other.displayStatus == displayStatus)&&(identical(other.canCancel, canCancel) || other.canCancel == canCancel)&&(identical(other.cskhNote, cskhNote) || other.cskhNote == cskhNote)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.familyMemberId, familyMemberId) || other.familyMemberId == familyMemberId)&&const DeepCollectionEquality().equals(other.relationship, relationship)&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId)&&(identical(other.doctorId, doctorId) || other.doctorId == doctorId)&&(identical(other.specialtyId, specialtyId) || other.specialtyId == specialtyId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.slotId, slotId) || other.slotId == slotId)&&(identical(other.patientId, patientId) || other.patientId == patientId)&&(identical(other.micomPushStatus, micomPushStatus) || other.micomPushStatus == micomPushStatus)&&(identical(other.micomRelid, micomRelid) || other.micomRelid == micomRelid)&&const DeepCollectionEquality().equals(other.micomCandidates, _micomCandidates)&&(identical(other.micomPushReason, micomPushReason) || other.micomPushReason == micomPushReason)&&(identical(other.statusSource, statusSource) || other.statusSource == statusSource)&&(identical(other.micomFixRequired, micomFixRequired) || other.micomFixRequired == micomFixRequired)&&(identical(other.canStaffCancelUnpushed, canStaffCancelUnpushed) || other.canStaffCancelUnpushed == canStaffCancelUnpushed)&&(identical(other.acceptedById, acceptedById) || other.acceptedById == acceptedById)&&(identical(other.acceptedByName, acceptedByName) || other.acceptedByName == acceptedByName)&&(identical(other.acceptedByMe, acceptedByMe) || other.acceptedByMe == acceptedByMe)&&(identical(other.micomRegid, micomRegid) || other.micomRegid == micomRegid)&&(identical(other.facilityCode, facilityCode) || other.facilityCode == facilityCode)&&(identical(other.acceptedAt, acceptedAt) || other.acceptedAt == acceptedAt)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.checkedInAt, checkedInAt) || other.checkedInAt == checkedInAt)&&(identical(other.missedAt, missedAt) || other.missedAt == missedAt)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason)&&(identical(other.bookedBy, bookedBy) || other.bookedBy == bookedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,appointmentCode,patientFullName,patientPhone,patientDob,patientGender,userDeleteAt,facilityName,doctorName,specialtyName,serviceName,appointmentDate,startTime,endTime,reason,status,waitingStatus,displayStatus,canCancel,cskhNote,createdAt,familyMemberId,const DeepCollectionEquality().hash(relationship),facilityId,doctorId,specialtyId,serviceId,slotId,patientId,micomPushStatus,micomRelid,const DeepCollectionEquality().hash(_micomCandidates),micomPushReason,statusSource,micomFixRequired,canStaffCancelUnpushed,acceptedById,acceptedByName,acceptedByMe,micomRegid,facilityCode,acceptedAt,confirmedAt,checkedInAt,missedAt,cancelledAt,updatedAt,cancelReason,bookedBy]);
}

@override
String toString() {
    return 'AppointmentModel(id: $id, appointmentCode: $appointmentCode, patientFullName: $patientFullName, patientPhone: $patientPhone, patientDob: $patientDob, patientGender: $patientGender, userDeleteAt: $userDeleteAt, facilityName: $facilityName, doctorName: $doctorName, specialtyName: $specialtyName, serviceName: $serviceName, appointmentDate: $appointmentDate, startTime: $startTime, endTime: $endTime, reason: $reason, status: $status, waitingStatus: $waitingStatus, displayStatus: $displayStatus, canCancel: $canCancel, cskhNote: $cskhNote, createdAt: $createdAt, familyMemberId: $familyMemberId, relationship: $relationship, facilityId: $facilityId, doctorId: $doctorId, specialtyId: $specialtyId, serviceId: $serviceId, slotId: $slotId, patientId: $patientId, micomPushStatus: $micomPushStatus, micomRelid: $micomRelid, micomCandidates: $micomCandidates, micomPushReason: $micomPushReason, statusSource: $statusSource, micomFixRequired: $micomFixRequired, canStaffCancelUnpushed: $canStaffCancelUnpushed, acceptedById: $acceptedById, acceptedByName: $acceptedByName, acceptedByMe: $acceptedByMe, micomRegid: $micomRegid, facilityCode: $facilityCode, acceptedAt: $acceptedAt, confirmedAt: $confirmedAt, checkedInAt: $checkedInAt, missedAt: $missedAt, cancelledAt: $cancelledAt, updatedAt: $updatedAt, cancelReason: $cancelReason, bookedBy: $bookedBy)';
}


}

/// @nodoc
abstract mixin class _$AppointmentModelCopyWith<$Res> implements $AppointmentModelCopyWith<$Res> {
  factory _$AppointmentModelCopyWith(_AppointmentModel value, $Res Function(_AppointmentModel) _then) = __$AppointmentModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String appointmentCode, String patientFullName, String patientPhone,@LenientDateTimeConverter() DateTime? patientDob, String? patientGender, String? userDeleteAt, String facilityName, String? doctorName, String? specialtyName, String? serviceName,@LenientDateTimeConverter() DateTime? appointmentDate, String startTime, String endTime, String? reason,@JsonKey(fromJson: AppointmentStatus.fromJson) AppointmentStatus status,@JsonKey(fromJson: WaitingStatus.fromJson) WaitingStatus? waitingStatus, String displayStatus,@LenientBoolConverter() bool canCancel, String? cskhNote,@LenientDateTimeConverter() DateTime? createdAt,@LenientIntConverter() int? familyMemberId, Object? relationship,@LenientIntConverter() int? facilityId,@LenientIntConverter() int? doctorId,@LenientIntConverter() int? specialtyId,@LenientIntConverter() int? serviceId,@LenientIntConverter() int? slotId,@JsonKey(fromJson: _asString) String? patientId,@JsonKey(fromJson: MicomPushStatus.fromJson) MicomPushStatus? micomPushStatus, String? micomRelid,@JsonKey(fromJson: parseMicomCandidates) List<MicomCandidateModel> micomCandidates, String? micomPushReason, String? statusSource,@LenientBoolConverter() bool micomFixRequired,@LenientBoolConverter() bool canStaffCancelUnpushed,@LenientIntConverter() int? acceptedById, String? acceptedByName,@LenientBoolConverter() bool acceptedByMe, String? micomRegid, String? facilityCode,@LenientDateTimeConverter() DateTime? acceptedAt,@LenientDateTimeConverter() DateTime? confirmedAt,@LenientDateTimeConverter() DateTime? checkedInAt,@LenientDateTimeConverter() DateTime? missedAt,@LenientDateTimeConverter() DateTime? cancelledAt,@LenientDateTimeConverter() DateTime? updatedAt, String? cancelReason, String? bookedBy
});




}
/// @nodoc
class __$AppointmentModelCopyWithImpl<$Res>
    implements _$AppointmentModelCopyWith<$Res> {
  __$AppointmentModelCopyWithImpl(this._self, this._then);

  final _AppointmentModel _self;
  final $Res Function(_AppointmentModel) _then;

/// Create a copy of AppointmentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? appointmentCode = null,Object? patientFullName = null,Object? patientPhone = null,Object? patientDob = freezed,Object? patientGender = freezed,Object? userDeleteAt = freezed,Object? facilityName = null,Object? doctorName = freezed,Object? specialtyName = freezed,Object? serviceName = freezed,Object? appointmentDate = freezed,Object? startTime = null,Object? endTime = null,Object? reason = freezed,Object? status = null,Object? waitingStatus = freezed,Object? displayStatus = null,Object? canCancel = null,Object? cskhNote = freezed,Object? createdAt = freezed,Object? familyMemberId = freezed,Object? relationship = freezed,Object? facilityId = freezed,Object? doctorId = freezed,Object? specialtyId = freezed,Object? serviceId = freezed,Object? slotId = freezed,Object? patientId = freezed,Object? micomPushStatus = freezed,Object? micomRelid = freezed,Object? micomCandidates = null,Object? micomPushReason = freezed,Object? statusSource = freezed,Object? micomFixRequired = null,Object? canStaffCancelUnpushed = null,Object? acceptedById = freezed,Object? acceptedByName = freezed,Object? acceptedByMe = null,Object? micomRegid = freezed,Object? facilityCode = freezed,Object? acceptedAt = freezed,Object? confirmedAt = freezed,Object? checkedInAt = freezed,Object? missedAt = freezed,Object? cancelledAt = freezed,Object? updatedAt = freezed,Object? cancelReason = freezed,Object? bookedBy = freezed,}) {
  return _then(_AppointmentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,appointmentCode: null == appointmentCode ? _self.appointmentCode : appointmentCode // ignore: cast_nullable_to_non_nullable
as String,patientFullName: null == patientFullName ? _self.patientFullName : patientFullName // ignore: cast_nullable_to_non_nullable
as String,patientPhone: null == patientPhone ? _self.patientPhone : patientPhone // ignore: cast_nullable_to_non_nullable
as String,patientDob: freezed == patientDob ? _self.patientDob : patientDob // ignore: cast_nullable_to_non_nullable
as DateTime?,patientGender: freezed == patientGender ? _self.patientGender : patientGender // ignore: cast_nullable_to_non_nullable
as String?,userDeleteAt: freezed == userDeleteAt ? _self.userDeleteAt : userDeleteAt // ignore: cast_nullable_to_non_nullable
as String?,facilityName: null == facilityName ? _self.facilityName : facilityName // ignore: cast_nullable_to_non_nullable
as String,doctorName: freezed == doctorName ? _self.doctorName : doctorName // ignore: cast_nullable_to_non_nullable
as String?,specialtyName: freezed == specialtyName ? _self.specialtyName : specialtyName // ignore: cast_nullable_to_non_nullable
as String?,serviceName: freezed == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String?,appointmentDate: freezed == appointmentDate ? _self.appointmentDate : appointmentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppointmentStatus,waitingStatus: freezed == waitingStatus ? _self.waitingStatus : waitingStatus // ignore: cast_nullable_to_non_nullable
as WaitingStatus?,displayStatus: null == displayStatus ? _self.displayStatus : displayStatus // ignore: cast_nullable_to_non_nullable
as String,canCancel: null == canCancel ? _self.canCancel : canCancel // ignore: cast_nullable_to_non_nullable
as bool,cskhNote: freezed == cskhNote ? _self.cskhNote : cskhNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,familyMemberId: freezed == familyMemberId ? _self.familyMemberId : familyMemberId // ignore: cast_nullable_to_non_nullable
as int?,relationship: freezed == relationship ? _self.relationship : relationship ,facilityId: freezed == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int?,doctorId: freezed == doctorId ? _self.doctorId : doctorId // ignore: cast_nullable_to_non_nullable
as int?,specialtyId: freezed == specialtyId ? _self.specialtyId : specialtyId // ignore: cast_nullable_to_non_nullable
as int?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as int?,slotId: freezed == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as int?,patientId: freezed == patientId ? _self.patientId : patientId // ignore: cast_nullable_to_non_nullable
as String?,micomPushStatus: freezed == micomPushStatus ? _self.micomPushStatus : micomPushStatus // ignore: cast_nullable_to_non_nullable
as MicomPushStatus?,micomRelid: freezed == micomRelid ? _self.micomRelid : micomRelid // ignore: cast_nullable_to_non_nullable
as String?,micomCandidates: null == micomCandidates ? _self._micomCandidates : micomCandidates // ignore: cast_nullable_to_non_nullable
as List<MicomCandidateModel>,micomPushReason: freezed == micomPushReason ? _self.micomPushReason : micomPushReason // ignore: cast_nullable_to_non_nullable
as String?,statusSource: freezed == statusSource ? _self.statusSource : statusSource // ignore: cast_nullable_to_non_nullable
as String?,micomFixRequired: null == micomFixRequired ? _self.micomFixRequired : micomFixRequired // ignore: cast_nullable_to_non_nullable
as bool,canStaffCancelUnpushed: null == canStaffCancelUnpushed ? _self.canStaffCancelUnpushed : canStaffCancelUnpushed // ignore: cast_nullable_to_non_nullable
as bool,acceptedById: freezed == acceptedById ? _self.acceptedById : acceptedById // ignore: cast_nullable_to_non_nullable
as int?,acceptedByName: freezed == acceptedByName ? _self.acceptedByName : acceptedByName // ignore: cast_nullable_to_non_nullable
as String?,acceptedByMe: null == acceptedByMe ? _self.acceptedByMe : acceptedByMe // ignore: cast_nullable_to_non_nullable
as bool,micomRegid: freezed == micomRegid ? _self.micomRegid : micomRegid // ignore: cast_nullable_to_non_nullable
as String?,facilityCode: freezed == facilityCode ? _self.facilityCode : facilityCode // ignore: cast_nullable_to_non_nullable
as String?,acceptedAt: freezed == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkedInAt: freezed == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,missedAt: freezed == missedAt ? _self.missedAt : missedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,bookedBy: freezed == bookedBy ? _self.bookedBy : bookedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
