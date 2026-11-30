import 'package:core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:repositories/identity.dart';

import 'facility_link_model.dart';
import 'family_link_model.dart';

part 'patient_user_model.freezed.dart';

/// Signed-in patient: the common [UserModel] plus what only patients have
/// (facility links, family links, consent).
///
/// The backend sends one flat `user` object; [PatientUserModel.fromJson]
/// reads the common part through [UserModel.fromJson] (hand-written, so
/// freezed's own JSON code is off).
@Freezed(fromJson: false, toJson: false)
abstract class PatientUserModel with _$PatientUserModel implements AppUser {
  const PatientUserModel._();

  const factory PatientUserModel({
    required UserModel user,
    Object? patientId,
    @Default('') String cccd,
    @Default(false) bool isLinked,
    @Default([]) List<int> linkedFacilities,
    @Default([]) List<FacilityLinkModel> facilityLinks,
    @Default([]) List<FamilyLinkModel> familyFacilityLinks,

    /// `true` ⇒ chưa đồng ý bản Chính sách bảo vệ dữ liệu cá nhân hiện hành
    /// (06 §10.4): app đưa vào màn `/consent`. `null` / `false` ⇒ không chặn.
    bool? consentRequired,
  }) = _PatientUserModel;

  factory PatientUserModel.fromJson(JsonMap json) => PatientUserModel(
    user: UserModel.fromJson(json),
    patientId: json['patientId'],
    cccd: json['cccd'] as String? ?? '',
    isLinked: json['isLinked'] == true,
    linkedFacilities: _parseLinkedFacilityIds(json['linkedFacilities']),
    facilityLinks: _parseFacilityLinks(json['facilityLinks']),
    familyFacilityLinks: _parseFamilyLinks(json['familyFacilityLinks']),
    consentRequired: json['consentRequired'] as bool?,
  );

  @override
  String? get id => user.id;
  @override
  String get fullName => user.fullName;
  @override
  String get phone => user.phone;
  @override
  String get email => user.email;
  @override
  String get avatar => user.avatar;
  @override
  String? get role => user.role;
  @override
  String? get userType => user.userType;
}

/// `linkedFacilities` theo hợp đồng là `number[]`. Chấp nhận thêm phần tử dạng
/// object `{facilityId}` để không vỡ app nếu backend gửi lệch kiểu.
List<int> _parseLinkedFacilityIds(Object? json) {
  if (json is! List) return const [];
  final ids = <int>[];
  for (final item in json) {
    final value = switch (item) {
      final num n => n.toInt(),
      final String s => int.tryParse(s.trim()),
      final Map<String, dynamic> m => switch (m['facilityId'] ?? m['id']) {
        final num n => n.toInt(),
        final String s => int.tryParse(s.trim()),
        _ => null,
      },
      _ => null,
    };
    if (value != null) ids.add(value);
  }
  return ids;
}

/// `facilityLinks` là field mới (§2); thiếu hoặc sai kiểu ⇒ `[]`. Một phần tử hỏng
/// (vd. `facilityId` là chuỗi) chỉ bị bỏ qua, không làm hỏng cả `UserModel` (tránh bị đăng xuất).
List<FacilityLinkModel> _parseFacilityLinks(Object? json) {
  if (json is! List) return const [];
  final links = <FacilityLinkModel>[];
  for (final item in json) {
    if (item is! Map) continue;
    try {
      links.add(FacilityLinkModel.fromJson(Map<String, dynamic>.from(item)));
    } catch (e) {
      log.w('Skip malformed facilityLinks item: $e');
    }
  }
  return links;
}

/// Một phần tử hỏng bị bỏ qua: liên kết lỗi không được mở quyền xem, cũng
/// không được làm hỏng cả phiên đăng nhập.
List<FamilyLinkModel> _parseFamilyLinks(Object? raw) {
  if (raw is! List) return const [];
  final links = <FamilyLinkModel>[];
  for (final value in raw.whereType<Map<Object?, Object?>>()) {
    try {
      links.add(FamilyLinkModel.fromJson(Map<String, dynamic>.from(value)));
    } catch (_) {
      // Bỏ qua phần tử hỏng.
    }
  }
  return links;
}
