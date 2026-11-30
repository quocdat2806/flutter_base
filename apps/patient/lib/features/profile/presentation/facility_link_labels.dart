import '../data/facility_link_model.dart';
import '../data/patient_user_model.dart';

/// Display text for [FacilityLinkModel] ("Hồ sơ đã liên kết", filters).
extension FacilityLinkLabels on FacilityLinkModel {
  /// Tên hiển thị trong bộ lọc: tên cơ sở, không có thì mã cơ sở.
  String get displayName {
    final name = facilityName.trim();
    if (name.isNotEmpty) return name;
    return code ?? 'Cơ sở ${facilityId ?? ''}'.trim();
  }

  /// Mã hiển thị cho bệnh nhân như MICOM in trên phiếu: bỏ 4 ký tự mã cơ sở (`S006…` ⇒ phần sau `S006`);
  /// `null` nếu chưa có.
  String? get shortPid {
    final value = micomPatientId?.trim();
    if (value == null || value.isEmpty) return null;
    return RegExp(r'^S\d{3}[A-Z0-9]').hasMatch(value.toUpperCase())
        ? value.substring(4)
        : value;
  }

  /// Nhãn cách liên kết cho màn "Hồ sơ đã liên kết".
  String get linkedByLabel => linkMethodLabel(linkedBy);

  /// Nhãn cách xác minh; `null` khi chưa xác minh hoặc liên kết không mở kết quả (R10: dòng CCCD/OTP cũ giữ `verifiedBy` nhưng
  /// chỉ để đặt lịch — không hiện "Đã xác minh bằng" cạnh "Chỉ đặt lịch").
  String? get verifiedByLabel {
    final value = verifiedBy?.trim().toUpperCase();
    if (value == null || value.isEmpty || !canViewResults) return null;
    return switch (value) {
      'PID' => 'mã bệnh nhân (PID)',
      'CCCD' => 'CCCD',
      'OTP' => 'OTP số điện thoại',
      _ => value,
    };
  }
}

/// Nhãn tiếng Việt của `linkedBy` (§2; `CSKH` chỉ thấy ở màn CSKH §9.3).
String linkMethodLabel(String? linkedBy) =>
    switch (linkedBy?.trim().toUpperCase()) {
      'PHONE' => 'Số điện thoại',
      'PID' => 'Mã bệnh nhân (PID)',
      'CCCD' => 'CCCD',
      'BOOKING' => 'Tự động khi đặt lịch',
      'CSKH' => 'CSKH chọn khi đẩy lịch',
      null || '' => 'Không rõ',
      final String other => other,
    };

/// Order of the "Hồ sơ đã liên kết" screen.
extension PatientUserDisplay on PatientUserModel {
  /// Thứ tự hiển thị ở màn "Hồ sơ đã liên kết" (06 §11 mục 12b): theo cơ sở (thứ tự liên kết), trong mỗi cơ sở hồ sơ chính
  /// (`isPrimary`) đứng trước.
  List<FacilityLinkModel> get facilityLinksForDisplay {
    final order = <int?>[];
    final groups = <int?, List<FacilityLinkModel>>{};
    for (final link in facilityLinks) {
      if (!groups.containsKey(link.facilityId)) order.add(link.facilityId);
      groups.putIfAbsent(link.facilityId, () => []).add(link);
    }
    return [
      for (final facilityId in order) ...[
        ...groups[facilityId]!.where((l) => l.isPrimary),
        ...groups[facilityId]!.where((l) => !l.isPrimary),
      ],
    ];
  }
}
