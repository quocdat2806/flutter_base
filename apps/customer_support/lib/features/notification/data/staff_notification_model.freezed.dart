// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_notification_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StaffNotificationModel {

 int get id; int? get facilityId;/// `null` với `MICOM_LINK_STALE`.
 int? get appointmentId; String? get type; String get message; String? get patientName; String? get patientPhone; String? get appointmentCode;/// `dd/MM/yyyy`.
 String? get appointmentDate; String? get startTime; String? get endTime;@JsonKey(fromJson: _parseBool) bool get read; String? get createdAt;/// PTNID liên quan (chỉ với `MICOM_LINK_STALE`).
 String? get micomPtnid;/// Chỉ với `NEW_BOOKING`: lịch làm ca vượt sức chứa tham khảo.
@JsonKey(fromJson: _parseBool) bool get overCapacity;/// Phiếu hẹn cần xoá/sửa trên MICOM (luôn có với `MICOM_FIX_*`).
 String? get micomRelid;/// Hội thoại chat của `CHAT_WAITING`.
 int? get chatConversationId;
/// Create a copy of StaffNotificationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffNotificationModelCopyWith<StaffNotificationModel> get copyWith => _$StaffNotificationModelCopyWithImpl<StaffNotificationModel>(this as StaffNotificationModel, _$identity);

  /// Serializes this StaffNotificationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffNotificationModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffNotificationModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.facilityId, _this.facilityId) || other.facilityId == _this.facilityId)&&(identical(other.appointmentId, _this.appointmentId) || other.appointmentId == _this.appointmentId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.patientName, _this.patientName) || other.patientName == _this.patientName)&&(identical(other.patientPhone, _this.patientPhone) || other.patientPhone == _this.patientPhone)&&(identical(other.appointmentCode, _this.appointmentCode) || other.appointmentCode == _this.appointmentCode)&&(identical(other.appointmentDate, _this.appointmentDate) || other.appointmentDate == _this.appointmentDate)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.read, _this.read) || other.read == _this.read)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.micomPtnid, _this.micomPtnid) || other.micomPtnid == _this.micomPtnid)&&(identical(other.overCapacity, _this.overCapacity) || other.overCapacity == _this.overCapacity)&&(identical(other.micomRelid, _this.micomRelid) || other.micomRelid == _this.micomRelid)&&(identical(other.chatConversationId, _this.chatConversationId) || other.chatConversationId == _this.chatConversationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffNotificationModel;
  return Object.hash(runtimeType,_this.id,_this.facilityId,_this.appointmentId,_this.type,_this.message,_this.patientName,_this.patientPhone,_this.appointmentCode,_this.appointmentDate,_this.startTime,_this.endTime,_this.read,_this.createdAt,_this.micomPtnid,_this.overCapacity,_this.micomRelid,_this.chatConversationId);
}

@override
String toString() {
  final _this = this as StaffNotificationModel;
  return 'StaffNotificationModel(id: ${_this.id}, facilityId: ${_this.facilityId}, appointmentId: ${_this.appointmentId}, type: ${_this.type}, message: ${_this.message}, patientName: ${_this.patientName}, patientPhone: ${_this.patientPhone}, appointmentCode: ${_this.appointmentCode}, appointmentDate: ${_this.appointmentDate}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, read: ${_this.read}, createdAt: ${_this.createdAt}, micomPtnid: ${_this.micomPtnid}, overCapacity: ${_this.overCapacity}, micomRelid: ${_this.micomRelid}, chatConversationId: ${_this.chatConversationId})';
}


}

/// @nodoc
abstract mixin class $StaffNotificationModelCopyWith<$Res>  {
  factory $StaffNotificationModelCopyWith(StaffNotificationModel value, $Res Function(StaffNotificationModel) _then) = _$StaffNotificationModelCopyWithImpl;
@useResult
$Res call({
 int id, int? facilityId, int? appointmentId, String? type, String message, String? patientName, String? patientPhone, String? appointmentCode, String? appointmentDate, String? startTime, String? endTime,@JsonKey(fromJson: _parseBool) bool read, String? createdAt, String? micomPtnid,@JsonKey(fromJson: _parseBool) bool overCapacity, String? micomRelid, int? chatConversationId
});




}
/// @nodoc
class _$StaffNotificationModelCopyWithImpl<$Res>
    implements $StaffNotificationModelCopyWith<$Res> {
  _$StaffNotificationModelCopyWithImpl(this._self, this._then);

  final StaffNotificationModel _self;
  final $Res Function(StaffNotificationModel) _then;

/// Create a copy of StaffNotificationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? facilityId = freezed,Object? appointmentId = freezed,Object? type = freezed,Object? message = null,Object? patientName = freezed,Object? patientPhone = freezed,Object? appointmentCode = freezed,Object? appointmentDate = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? read = null,Object? createdAt = freezed,Object? micomPtnid = freezed,Object? overCapacity = null,Object? micomRelid = freezed,Object? chatConversationId = freezed,}) {
  return _then(StaffNotificationModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,facilityId: freezed == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int?,appointmentId: freezed == appointmentId ? _self.appointmentId : appointmentId // ignore: cast_nullable_to_non_nullable
as int?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,patientName: freezed == patientName ? _self.patientName : patientName // ignore: cast_nullable_to_non_nullable
as String?,patientPhone: freezed == patientPhone ? _self.patientPhone : patientPhone // ignore: cast_nullable_to_non_nullable
as String?,appointmentCode: freezed == appointmentCode ? _self.appointmentCode : appointmentCode // ignore: cast_nullable_to_non_nullable
as String?,appointmentDate: freezed == appointmentDate ? _self.appointmentDate : appointmentDate // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,micomPtnid: freezed == micomPtnid ? _self.micomPtnid : micomPtnid // ignore: cast_nullable_to_non_nullable
as String?,overCapacity: null == overCapacity ? _self.overCapacity : overCapacity // ignore: cast_nullable_to_non_nullable
as bool,micomRelid: freezed == micomRelid ? _self.micomRelid : micomRelid // ignore: cast_nullable_to_non_nullable
as String?,chatConversationId: freezed == chatConversationId ? _self.chatConversationId : chatConversationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffNotificationModel].
extension StaffNotificationModelPatterns on StaffNotificationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffNotificationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffNotificationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffNotificationModel value)  $default,){
final _that = this;
switch (_that) {
case _StaffNotificationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffNotificationModel value)?  $default,){
final _that = this;
switch (_that) {
case _StaffNotificationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int? facilityId,  int? appointmentId,  String? type,  String message,  String? patientName,  String? patientPhone,  String? appointmentCode,  String? appointmentDate,  String? startTime,  String? endTime, @JsonKey(fromJson: _parseBool)  bool read,  String? createdAt,  String? micomPtnid, @JsonKey(fromJson: _parseBool)  bool overCapacity,  String? micomRelid,  int? chatConversationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffNotificationModel() when $default != null:
return $default(_that.id,_that.facilityId,_that.appointmentId,_that.type,_that.message,_that.patientName,_that.patientPhone,_that.appointmentCode,_that.appointmentDate,_that.startTime,_that.endTime,_that.read,_that.createdAt,_that.micomPtnid,_that.overCapacity,_that.micomRelid,_that.chatConversationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int? facilityId,  int? appointmentId,  String? type,  String message,  String? patientName,  String? patientPhone,  String? appointmentCode,  String? appointmentDate,  String? startTime,  String? endTime, @JsonKey(fromJson: _parseBool)  bool read,  String? createdAt,  String? micomPtnid, @JsonKey(fromJson: _parseBool)  bool overCapacity,  String? micomRelid,  int? chatConversationId)  $default,) {final _that = this;
switch (_that) {
case _StaffNotificationModel():
return $default(_that.id,_that.facilityId,_that.appointmentId,_that.type,_that.message,_that.patientName,_that.patientPhone,_that.appointmentCode,_that.appointmentDate,_that.startTime,_that.endTime,_that.read,_that.createdAt,_that.micomPtnid,_that.overCapacity,_that.micomRelid,_that.chatConversationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int? facilityId,  int? appointmentId,  String? type,  String message,  String? patientName,  String? patientPhone,  String? appointmentCode,  String? appointmentDate,  String? startTime,  String? endTime, @JsonKey(fromJson: _parseBool)  bool read,  String? createdAt,  String? micomPtnid, @JsonKey(fromJson: _parseBool)  bool overCapacity,  String? micomRelid,  int? chatConversationId)?  $default,) {final _that = this;
switch (_that) {
case _StaffNotificationModel() when $default != null:
return $default(_that.id,_that.facilityId,_that.appointmentId,_that.type,_that.message,_that.patientName,_that.patientPhone,_that.appointmentCode,_that.appointmentDate,_that.startTime,_that.endTime,_that.read,_that.createdAt,_that.micomPtnid,_that.overCapacity,_that.micomRelid,_that.chatConversationId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffNotificationModel extends StaffNotificationModel {
  const _StaffNotificationModel({this.id = 0, this.facilityId, this.appointmentId, this.type, this.message = '', this.patientName, this.patientPhone, this.appointmentCode, this.appointmentDate, this.startTime, this.endTime, @JsonKey(fromJson: _parseBool) this.read = false, this.createdAt, this.micomPtnid, @JsonKey(fromJson: _parseBool) this.overCapacity = false, this.micomRelid, this.chatConversationId}): super._();
  factory _StaffNotificationModel.fromJson(Map<String, dynamic> json) => _$StaffNotificationModelFromJson(json);

@override@JsonKey() final  int id;
@override final  int? facilityId;
/// `null` với `MICOM_LINK_STALE`.
@override final  int? appointmentId;
@override final  String? type;
@override@JsonKey() final  String message;
@override final  String? patientName;
@override final  String? patientPhone;
@override final  String? appointmentCode;
/// `dd/MM/yyyy`.
@override final  String? appointmentDate;
@override final  String? startTime;
@override final  String? endTime;
@override@JsonKey(fromJson: _parseBool) final  bool read;
@override final  String? createdAt;
/// PTNID liên quan (chỉ với `MICOM_LINK_STALE`).
@override final  String? micomPtnid;
/// Chỉ với `NEW_BOOKING`: lịch làm ca vượt sức chứa tham khảo.
@override@JsonKey(fromJson: _parseBool) final  bool overCapacity;
/// Phiếu hẹn cần xoá/sửa trên MICOM (luôn có với `MICOM_FIX_*`).
@override final  String? micomRelid;
/// Hội thoại chat của `CHAT_WAITING`.
@override final  int? chatConversationId;

/// Create a copy of StaffNotificationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffNotificationModelCopyWith<_StaffNotificationModel> get copyWith => __$StaffNotificationModelCopyWithImpl<_StaffNotificationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffNotificationModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffNotificationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId)&&(identical(other.appointmentId, appointmentId) || other.appointmentId == appointmentId)&&(identical(other.type, type) || other.type == type)&&(identical(other.message, message) || other.message == message)&&(identical(other.patientName, patientName) || other.patientName == patientName)&&(identical(other.patientPhone, patientPhone) || other.patientPhone == patientPhone)&&(identical(other.appointmentCode, appointmentCode) || other.appointmentCode == appointmentCode)&&(identical(other.appointmentDate, appointmentDate) || other.appointmentDate == appointmentDate)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.read, read) || other.read == read)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.micomPtnid, micomPtnid) || other.micomPtnid == micomPtnid)&&(identical(other.overCapacity, overCapacity) || other.overCapacity == overCapacity)&&(identical(other.micomRelid, micomRelid) || other.micomRelid == micomRelid)&&(identical(other.chatConversationId, chatConversationId) || other.chatConversationId == chatConversationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,facilityId,appointmentId,type,message,patientName,patientPhone,appointmentCode,appointmentDate,startTime,endTime,read,createdAt,micomPtnid,overCapacity,micomRelid,chatConversationId);
}

@override
String toString() {
    return 'StaffNotificationModel(id: $id, facilityId: $facilityId, appointmentId: $appointmentId, type: $type, message: $message, patientName: $patientName, patientPhone: $patientPhone, appointmentCode: $appointmentCode, appointmentDate: $appointmentDate, startTime: $startTime, endTime: $endTime, read: $read, createdAt: $createdAt, micomPtnid: $micomPtnid, overCapacity: $overCapacity, micomRelid: $micomRelid, chatConversationId: $chatConversationId)';
}


}

/// @nodoc
abstract mixin class _$StaffNotificationModelCopyWith<$Res> implements $StaffNotificationModelCopyWith<$Res> {
  factory _$StaffNotificationModelCopyWith(_StaffNotificationModel value, $Res Function(_StaffNotificationModel) _then) = __$StaffNotificationModelCopyWithImpl;
@override @useResult
$Res call({
 int id, int? facilityId, int? appointmentId, String? type, String message, String? patientName, String? patientPhone, String? appointmentCode, String? appointmentDate, String? startTime, String? endTime,@JsonKey(fromJson: _parseBool) bool read, String? createdAt, String? micomPtnid,@JsonKey(fromJson: _parseBool) bool overCapacity, String? micomRelid, int? chatConversationId
});




}
/// @nodoc
class __$StaffNotificationModelCopyWithImpl<$Res>
    implements _$StaffNotificationModelCopyWith<$Res> {
  __$StaffNotificationModelCopyWithImpl(this._self, this._then);

  final _StaffNotificationModel _self;
  final $Res Function(_StaffNotificationModel) _then;

/// Create a copy of StaffNotificationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? facilityId = freezed,Object? appointmentId = freezed,Object? type = freezed,Object? message = null,Object? patientName = freezed,Object? patientPhone = freezed,Object? appointmentCode = freezed,Object? appointmentDate = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? read = null,Object? createdAt = freezed,Object? micomPtnid = freezed,Object? overCapacity = null,Object? micomRelid = freezed,Object? chatConversationId = freezed,}) {
  return _then(_StaffNotificationModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,facilityId: freezed == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int?,appointmentId: freezed == appointmentId ? _self.appointmentId : appointmentId // ignore: cast_nullable_to_non_nullable
as int?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,patientName: freezed == patientName ? _self.patientName : patientName // ignore: cast_nullable_to_non_nullable
as String?,patientPhone: freezed == patientPhone ? _self.patientPhone : patientPhone // ignore: cast_nullable_to_non_nullable
as String?,appointmentCode: freezed == appointmentCode ? _self.appointmentCode : appointmentCode // ignore: cast_nullable_to_non_nullable
as String?,appointmentDate: freezed == appointmentDate ? _self.appointmentDate : appointmentDate // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,micomPtnid: freezed == micomPtnid ? _self.micomPtnid : micomPtnid // ignore: cast_nullable_to_non_nullable
as String?,overCapacity: null == overCapacity ? _self.overCapacity : overCapacity // ignore: cast_nullable_to_non_nullable
as bool,micomRelid: freezed == micomRelid ? _self.micomRelid : micomRelid // ignore: cast_nullable_to_non_nullable
as String?,chatConversationId: freezed == chatConversationId ? _self.chatConversationId : chatConversationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
