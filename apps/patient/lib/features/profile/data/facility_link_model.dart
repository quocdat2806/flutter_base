import 'package:freezed_annotation/freezed_annotation.dart';

part 'facility_link_model.freezed.dart';
part 'facility_link_model.g.dart';

/// Một liên kết giữa tài khoản app và hồ sơ MICOM tại một cơ sở
/// (`user.facilityLinks[]` trong login/profile — hợp đồng API §2). Một cơ sở có thể có nhiều phần tử.
///
/// Mọi field đều tuỳ chọn để app vẫn parse được payload thiếu field.
@freezed
abstract class FacilityLinkModel with _$FacilityLinkModel {
  const FacilityLinkModel._();

  const factory FacilityLinkModel({
    int? facilityId,

    /// Mã cơ sở MICOM (`S001`, `S003`, `S006`, `S007`) — giá trị cho header `X-Facility-Code`.
    String? facilityCode,
    @Default('') String facilityName,

    /// PTNID MICOM tại cơ sở này, luôn bắt đầu bằng [facilityCode]. `null` với liên kết chưa xác minh (R5: backend không trả PID
    /// của hồ sơ chỉ tìm được theo SĐT — PID là bằng chứng mở kết quả).
    String? micomPatientId,

    /// Cách TẠO liên kết: `PHONE` | `PID` | `CCCD` | `BOOKING` (R5/E1: không còn `LEGACY`). Hồ sơ do CSKH chọn khi đẩy lịch
    /// không bao giờ có ở đây (§2).
    String? linkedBy,
    String? linkedAt,

    /// Hồ sơ chính của cơ sở (PTNID dùng cho phiếu hẹn MICOM); đúng một phần tử `true` mỗi cơ sở.
    /// Một cơ sở có thể có nhiều hồ sơ (09 P1-1).
    @JsonKey(fromJson: _parseBool) @Default(false) bool isPrimary,

    /// Liên kết mở xem kết quả (§5–§7). R10: chỉ liên kết xác minh bằng PID; `PHONE`/`BOOKING` và liên kết CCCD/OTP cũ chỉ để đặt
    /// lịch (`false`) tới khi liên kết lại cùng hồ sơ bằng PID.
    @JsonKey(fromJson: _parseBool) @Default(false) bool canViewResults,

    /// `PID` | `null` (R10; dòng cũ còn có thể là `CCCD` | `OTP` nhưng không mở kết quả) — cách xác minh (liên kết `PHONE` nâng
    /// bằng PID giữ `linkedBy = PHONE`).
    String? verifiedBy,
    String? verifiedAt,

    /// R25: "Số điện thoại đăng ký khám" đã khớp hồ sơ MICOM khi liên kết PID (dạng `PhoneNormalizer`: VN `0…`, nước ngoài mã
    /// nước + số, không `+`); `null` với liên kết cũ. Là SĐT liên hệ mặc định khi tài khoản tự đặt lịch tại cơ sở này (§10.2).
    String? contactPhone,
  }) = _FacilityLinkModel;

  factory FacilityLinkModel.fromJson(Map<String, dynamic> json) =>
      _$FacilityLinkModelFromJson(json);

  /// Mã cơ sở đã chuẩn hoá; `null` khi backend chưa gửi.
  String? get code {
    final value = facilityCode?.trim();
    return (value == null || value.isEmpty) ? null : value;
  }

  /// [contactPhone] đã bỏ khoảng trắng; `null` khi backend chưa gửi.
  String? get contactPhoneOrNull {
    final value = contactPhone?.trim();
    return (value == null || value.isEmpty) ? null : value;
  }

  /// Liên kết chỉ dùng để đặt lịch (chưa mở kết quả) ⇒ app gợi ý liên kết bằng PID (§2, §11 mục 12b).
  bool get bookingOnly => !canViewResults;
}

bool _parseBool(Object? json) => switch (json) {
  final bool b => b,
  final String s => s.trim().toLowerCase() == 'true',
  final num n => n != 0,
  _ => false,
};
