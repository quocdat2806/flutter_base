// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'facility_link_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FacilityLinkModel {

 int? get facilityId;/// Mã cơ sở MICOM (`S001`, `S003`, `S006`, `S007`) — giá trị cho header `X-Facility-Code`.
 String? get facilityCode; String get facilityName;/// PTNID MICOM tại cơ sở này, luôn bắt đầu bằng [facilityCode]. `null` với liên kết chưa xác minh (R5: backend không trả PID
/// của hồ sơ chỉ tìm được theo SĐT — PID là bằng chứng mở kết quả).
 String? get micomPatientId;/// Cách TẠO liên kết: `PHONE` | `PID` | `CCCD` | `BOOKING` (R5/E1: không còn `LEGACY`). Hồ sơ do CSKH chọn khi đẩy lịch
/// không bao giờ có ở đây (§2).
 String? get linkedBy; String? get linkedAt;/// Hồ sơ chính của cơ sở (PTNID dùng cho phiếu hẹn MICOM); đúng một phần tử `true` mỗi cơ sở.
/// Một cơ sở có thể có nhiều hồ sơ (09 P1-1).
@JsonKey(fromJson: _parseBool) bool get isPrimary;/// Liên kết mở xem kết quả (§5–§7). R10: chỉ liên kết xác minh bằng PID; `PHONE`/`BOOKING` và liên kết CCCD/OTP cũ chỉ để đặt
/// lịch (`false`) tới khi liên kết lại cùng hồ sơ bằng PID.
@JsonKey(fromJson: _parseBool) bool get canViewResults;/// `PID` | `null` (R10; dòng cũ còn có thể là `CCCD` | `OTP` nhưng không mở kết quả) — cách xác minh (liên kết `PHONE` nâng
/// bằng PID giữ `linkedBy = PHONE`).
 String? get verifiedBy; String? get verifiedAt;/// R25: "Số điện thoại đăng ký khám" đã khớp hồ sơ MICOM khi liên kết PID (dạng `PhoneNormalizer`: VN `0…`, nước ngoài mã
/// nước + số, không `+`); `null` với liên kết cũ. Là SĐT liên hệ mặc định khi tài khoản tự đặt lịch tại cơ sở này (§10.2).
 String? get contactPhone;
/// Create a copy of FacilityLinkModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FacilityLinkModelCopyWith<FacilityLinkModel> get copyWith => _$FacilityLinkModelCopyWithImpl<FacilityLinkModel>(this as FacilityLinkModel, _$identity);

  /// Serializes this FacilityLinkModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FacilityLinkModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FacilityLinkModel&&(identical(other.facilityId, _this.facilityId) || other.facilityId == _this.facilityId)&&(identical(other.facilityCode, _this.facilityCode) || other.facilityCode == _this.facilityCode)&&(identical(other.facilityName, _this.facilityName) || other.facilityName == _this.facilityName)&&(identical(other.micomPatientId, _this.micomPatientId) || other.micomPatientId == _this.micomPatientId)&&(identical(other.linkedBy, _this.linkedBy) || other.linkedBy == _this.linkedBy)&&(identical(other.linkedAt, _this.linkedAt) || other.linkedAt == _this.linkedAt)&&(identical(other.isPrimary, _this.isPrimary) || other.isPrimary == _this.isPrimary)&&(identical(other.canViewResults, _this.canViewResults) || other.canViewResults == _this.canViewResults)&&(identical(other.verifiedBy, _this.verifiedBy) || other.verifiedBy == _this.verifiedBy)&&(identical(other.verifiedAt, _this.verifiedAt) || other.verifiedAt == _this.verifiedAt)&&(identical(other.contactPhone, _this.contactPhone) || other.contactPhone == _this.contactPhone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FacilityLinkModel;
  return Object.hash(runtimeType,_this.facilityId,_this.facilityCode,_this.facilityName,_this.micomPatientId,_this.linkedBy,_this.linkedAt,_this.isPrimary,_this.canViewResults,_this.verifiedBy,_this.verifiedAt,_this.contactPhone);
}

@override
String toString() {
  final _this = this as FacilityLinkModel;
  return 'FacilityLinkModel(facilityId: ${_this.facilityId}, facilityCode: ${_this.facilityCode}, facilityName: ${_this.facilityName}, micomPatientId: ${_this.micomPatientId}, linkedBy: ${_this.linkedBy}, linkedAt: ${_this.linkedAt}, isPrimary: ${_this.isPrimary}, canViewResults: ${_this.canViewResults}, verifiedBy: ${_this.verifiedBy}, verifiedAt: ${_this.verifiedAt}, contactPhone: ${_this.contactPhone})';
}


}

/// @nodoc
abstract mixin class $FacilityLinkModelCopyWith<$Res>  {
  factory $FacilityLinkModelCopyWith(FacilityLinkModel value, $Res Function(FacilityLinkModel) _then) = _$FacilityLinkModelCopyWithImpl;
@useResult
$Res call({
 int? facilityId, String? facilityCode, String facilityName, String? micomPatientId, String? linkedBy, String? linkedAt,@JsonKey(fromJson: _parseBool) bool isPrimary,@JsonKey(fromJson: _parseBool) bool canViewResults, String? verifiedBy, String? verifiedAt, String? contactPhone
});




}
/// @nodoc
class _$FacilityLinkModelCopyWithImpl<$Res>
    implements $FacilityLinkModelCopyWith<$Res> {
  _$FacilityLinkModelCopyWithImpl(this._self, this._then);

  final FacilityLinkModel _self;
  final $Res Function(FacilityLinkModel) _then;

/// Create a copy of FacilityLinkModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? facilityId = freezed,Object? facilityCode = freezed,Object? facilityName = null,Object? micomPatientId = freezed,Object? linkedBy = freezed,Object? linkedAt = freezed,Object? isPrimary = null,Object? canViewResults = null,Object? verifiedBy = freezed,Object? verifiedAt = freezed,Object? contactPhone = freezed,}) {
  return _then(FacilityLinkModel(
facilityId: freezed == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int?,facilityCode: freezed == facilityCode ? _self.facilityCode : facilityCode // ignore: cast_nullable_to_non_nullable
as String?,facilityName: null == facilityName ? _self.facilityName : facilityName // ignore: cast_nullable_to_non_nullable
as String,micomPatientId: freezed == micomPatientId ? _self.micomPatientId : micomPatientId // ignore: cast_nullable_to_non_nullable
as String?,linkedBy: freezed == linkedBy ? _self.linkedBy : linkedBy // ignore: cast_nullable_to_non_nullable
as String?,linkedAt: freezed == linkedAt ? _self.linkedAt : linkedAt // ignore: cast_nullable_to_non_nullable
as String?,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,canViewResults: null == canViewResults ? _self.canViewResults : canViewResults // ignore: cast_nullable_to_non_nullable
as bool,verifiedBy: freezed == verifiedBy ? _self.verifiedBy : verifiedBy // ignore: cast_nullable_to_non_nullable
as String?,verifiedAt: freezed == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as String?,contactPhone: freezed == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FacilityLinkModel].
extension FacilityLinkModelPatterns on FacilityLinkModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FacilityLinkModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FacilityLinkModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FacilityLinkModel value)  $default,){
final _that = this;
switch (_that) {
case _FacilityLinkModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FacilityLinkModel value)?  $default,){
final _that = this;
switch (_that) {
case _FacilityLinkModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? facilityId,  String? facilityCode,  String facilityName,  String? micomPatientId,  String? linkedBy,  String? linkedAt, @JsonKey(fromJson: _parseBool)  bool isPrimary, @JsonKey(fromJson: _parseBool)  bool canViewResults,  String? verifiedBy,  String? verifiedAt,  String? contactPhone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FacilityLinkModel() when $default != null:
return $default(_that.facilityId,_that.facilityCode,_that.facilityName,_that.micomPatientId,_that.linkedBy,_that.linkedAt,_that.isPrimary,_that.canViewResults,_that.verifiedBy,_that.verifiedAt,_that.contactPhone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? facilityId,  String? facilityCode,  String facilityName,  String? micomPatientId,  String? linkedBy,  String? linkedAt, @JsonKey(fromJson: _parseBool)  bool isPrimary, @JsonKey(fromJson: _parseBool)  bool canViewResults,  String? verifiedBy,  String? verifiedAt,  String? contactPhone)  $default,) {final _that = this;
switch (_that) {
case _FacilityLinkModel():
return $default(_that.facilityId,_that.facilityCode,_that.facilityName,_that.micomPatientId,_that.linkedBy,_that.linkedAt,_that.isPrimary,_that.canViewResults,_that.verifiedBy,_that.verifiedAt,_that.contactPhone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? facilityId,  String? facilityCode,  String facilityName,  String? micomPatientId,  String? linkedBy,  String? linkedAt, @JsonKey(fromJson: _parseBool)  bool isPrimary, @JsonKey(fromJson: _parseBool)  bool canViewResults,  String? verifiedBy,  String? verifiedAt,  String? contactPhone)?  $default,) {final _that = this;
switch (_that) {
case _FacilityLinkModel() when $default != null:
return $default(_that.facilityId,_that.facilityCode,_that.facilityName,_that.micomPatientId,_that.linkedBy,_that.linkedAt,_that.isPrimary,_that.canViewResults,_that.verifiedBy,_that.verifiedAt,_that.contactPhone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FacilityLinkModel extends FacilityLinkModel {
  const _FacilityLinkModel({this.facilityId, this.facilityCode, this.facilityName = '', this.micomPatientId, this.linkedBy, this.linkedAt, @JsonKey(fromJson: _parseBool) this.isPrimary = false, @JsonKey(fromJson: _parseBool) this.canViewResults = false, this.verifiedBy, this.verifiedAt, this.contactPhone}): super._();
  factory _FacilityLinkModel.fromJson(Map<String, dynamic> json) => _$FacilityLinkModelFromJson(json);

@override final  int? facilityId;
/// Mã cơ sở MICOM (`S001`, `S003`, `S006`, `S007`) — giá trị cho header `X-Facility-Code`.
@override final  String? facilityCode;
@override@JsonKey() final  String facilityName;
/// PTNID MICOM tại cơ sở này, luôn bắt đầu bằng [facilityCode]. `null` với liên kết chưa xác minh (R5: backend không trả PID
/// của hồ sơ chỉ tìm được theo SĐT — PID là bằng chứng mở kết quả).
@override final  String? micomPatientId;
/// Cách TẠO liên kết: `PHONE` | `PID` | `CCCD` | `BOOKING` (R5/E1: không còn `LEGACY`). Hồ sơ do CSKH chọn khi đẩy lịch
/// không bao giờ có ở đây (§2).
@override final  String? linkedBy;
@override final  String? linkedAt;
/// Hồ sơ chính của cơ sở (PTNID dùng cho phiếu hẹn MICOM); đúng một phần tử `true` mỗi cơ sở.
/// Một cơ sở có thể có nhiều hồ sơ (09 P1-1).
@override@JsonKey(fromJson: _parseBool) final  bool isPrimary;
/// Liên kết mở xem kết quả (§5–§7). R10: chỉ liên kết xác minh bằng PID; `PHONE`/`BOOKING` và liên kết CCCD/OTP cũ chỉ để đặt
/// lịch (`false`) tới khi liên kết lại cùng hồ sơ bằng PID.
@override@JsonKey(fromJson: _parseBool) final  bool canViewResults;
/// `PID` | `null` (R10; dòng cũ còn có thể là `CCCD` | `OTP` nhưng không mở kết quả) — cách xác minh (liên kết `PHONE` nâng
/// bằng PID giữ `linkedBy = PHONE`).
@override final  String? verifiedBy;
@override final  String? verifiedAt;
/// R25: "Số điện thoại đăng ký khám" đã khớp hồ sơ MICOM khi liên kết PID (dạng `PhoneNormalizer`: VN `0…`, nước ngoài mã
/// nước + số, không `+`); `null` với liên kết cũ. Là SĐT liên hệ mặc định khi tài khoản tự đặt lịch tại cơ sở này (§10.2).
@override final  String? contactPhone;

/// Create a copy of FacilityLinkModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FacilityLinkModelCopyWith<_FacilityLinkModel> get copyWith => __$FacilityLinkModelCopyWithImpl<_FacilityLinkModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FacilityLinkModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FacilityLinkModel&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId)&&(identical(other.facilityCode, facilityCode) || other.facilityCode == facilityCode)&&(identical(other.facilityName, facilityName) || other.facilityName == facilityName)&&(identical(other.micomPatientId, micomPatientId) || other.micomPatientId == micomPatientId)&&(identical(other.linkedBy, linkedBy) || other.linkedBy == linkedBy)&&(identical(other.linkedAt, linkedAt) || other.linkedAt == linkedAt)&&(identical(other.isPrimary, isPrimary) || other.isPrimary == isPrimary)&&(identical(other.canViewResults, canViewResults) || other.canViewResults == canViewResults)&&(identical(other.verifiedBy, verifiedBy) || other.verifiedBy == verifiedBy)&&(identical(other.verifiedAt, verifiedAt) || other.verifiedAt == verifiedAt)&&(identical(other.contactPhone, contactPhone) || other.contactPhone == contactPhone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,facilityId,facilityCode,facilityName,micomPatientId,linkedBy,linkedAt,isPrimary,canViewResults,verifiedBy,verifiedAt,contactPhone);
}

@override
String toString() {
    return 'FacilityLinkModel(facilityId: $facilityId, facilityCode: $facilityCode, facilityName: $facilityName, micomPatientId: $micomPatientId, linkedBy: $linkedBy, linkedAt: $linkedAt, isPrimary: $isPrimary, canViewResults: $canViewResults, verifiedBy: $verifiedBy, verifiedAt: $verifiedAt, contactPhone: $contactPhone)';
}


}

/// @nodoc
abstract mixin class _$FacilityLinkModelCopyWith<$Res> implements $FacilityLinkModelCopyWith<$Res> {
  factory _$FacilityLinkModelCopyWith(_FacilityLinkModel value, $Res Function(_FacilityLinkModel) _then) = __$FacilityLinkModelCopyWithImpl;
@override @useResult
$Res call({
 int? facilityId, String? facilityCode, String facilityName, String? micomPatientId, String? linkedBy, String? linkedAt,@JsonKey(fromJson: _parseBool) bool isPrimary,@JsonKey(fromJson: _parseBool) bool canViewResults, String? verifiedBy, String? verifiedAt, String? contactPhone
});




}
/// @nodoc
class __$FacilityLinkModelCopyWithImpl<$Res>
    implements _$FacilityLinkModelCopyWith<$Res> {
  __$FacilityLinkModelCopyWithImpl(this._self, this._then);

  final _FacilityLinkModel _self;
  final $Res Function(_FacilityLinkModel) _then;

/// Create a copy of FacilityLinkModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? facilityId = freezed,Object? facilityCode = freezed,Object? facilityName = null,Object? micomPatientId = freezed,Object? linkedBy = freezed,Object? linkedAt = freezed,Object? isPrimary = null,Object? canViewResults = null,Object? verifiedBy = freezed,Object? verifiedAt = freezed,Object? contactPhone = freezed,}) {
  return _then(_FacilityLinkModel(
facilityId: freezed == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as int?,facilityCode: freezed == facilityCode ? _self.facilityCode : facilityCode // ignore: cast_nullable_to_non_nullable
as String?,facilityName: null == facilityName ? _self.facilityName : facilityName // ignore: cast_nullable_to_non_nullable
as String,micomPatientId: freezed == micomPatientId ? _self.micomPatientId : micomPatientId // ignore: cast_nullable_to_non_nullable
as String?,linkedBy: freezed == linkedBy ? _self.linkedBy : linkedBy // ignore: cast_nullable_to_non_nullable
as String?,linkedAt: freezed == linkedAt ? _self.linkedAt : linkedAt // ignore: cast_nullable_to_non_nullable
as String?,isPrimary: null == isPrimary ? _self.isPrimary : isPrimary // ignore: cast_nullable_to_non_nullable
as bool,canViewResults: null == canViewResults ? _self.canViewResults : canViewResults // ignore: cast_nullable_to_non_nullable
as bool,verifiedBy: freezed == verifiedBy ? _self.verifiedBy : verifiedBy // ignore: cast_nullable_to_non_nullable
as String?,verifiedAt: freezed == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as String?,contactPhone: freezed == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
