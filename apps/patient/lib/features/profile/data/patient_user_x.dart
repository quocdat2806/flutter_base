import 'facility_link_model.dart';
import 'patient_user_model.dart';

/// Patient business rules derived from the profile (booking, results).
extension PatientUserX on PatientUserModel {
  /// Liên kết của cơ sở [facilityId] — hồ sơ chính (`isPrimary`) nếu có, không thì liên kết đầu tiên;
  /// `null` nếu chưa liên kết cơ sở này. Một cơ sở có thể có nhiều hồ sơ (§2).
  FacilityLinkModel? facilityLinkOf(int? facilityId) {
    if (facilityId == null) return null;
    FacilityLinkModel? first;
    for (final link in facilityLinks) {
      if (link.facilityId != facilityId) continue;
      if (link.isPrimary) return link;
      first ??= link;
    }
    return first;
  }

  /// Cơ sở của hồ sơ chính đầu tiên (thứ tự liên kết) — cơ sở chọn sẵn khi đặt lịch (R25); `null` nếu chưa liên kết.
  int? get primaryLinkedFacilityId {
    for (final link in facilityLinks) {
      if (link.isPrimary && link.facilityId != null) return link.facilityId;
    }
    for (final link in facilityLinks) {
      if (link.facilityId != null) return link.facilityId;
    }
    return null;
  }

  /// `facilityId` ⇒ `contactPhone` của hồ sơ chính tại cơ sở (R25, §10.2); cơ sở chưa có số thì không có trong map.
  Map<int, String> get contactPhonesByFacility {
    final phones = <int, String>{};
    for (final link in facilityLinks) {
      final id = link.facilityId;
      if (id == null || phones.containsKey(id)) continue;
      final phone = facilityLinkOf(id)?.contactPhoneOrNull;
      if (phone != null) phones[id] = phone;
    }
    return phones;
  }

  /// Mã cơ sở (header `X-Facility-Code`) của [facilityId]; `null` nếu chưa biết.
  String? facilityCodeOf(int? facilityId) {
    if (facilityId == null) return null;
    for (final link in facilityLinks) {
      if (link.facilityId == facilityId && link.code != null) return link.code;
    }
    return null;
  }

  /// Có liên kết chỉ để đặt lịch (chưa mở kết quả) ⇒ gợi ý liên kết bằng PID (R5/E2).
  bool get hasBookingOnlyLinks => facilityLinks.any((l) => l.bookingOnly);

  /// Có ít nhất một liên kết mở xem kết quả.
  bool get hasResultLinks =>
      facilityLinks.any((l) => l.canViewResults) ||
      familyFacilityLinks.any((l) => l.canViewResults);
}
