import 'package:freezed_annotation/freezed_annotation.dart';

part 'family_link_model.freezed.dart';
part 'family_link_model.g.dart';

/// Hồ sơ người thân đã xác minh tại một cơ sở (`user.familyFacilityLinks[]`).
@freezed
abstract class FamilyLinkModel with _$FamilyLinkModel {
  const factory FamilyLinkModel({
    required int familyMemberId,
    required String patientName,
    required int facilityId,
    required String facilityCode,
    String? facilityName,
    String? micomPatientId,
    String? contactPhone,
    String? verifiedAt,
    @JsonKey(fromJson: _isTrue) @Default(false) bool canViewResults,
  }) = _FamilyLinkModel;

  factory FamilyLinkModel.fromJson(Map<String, dynamic> json) =>
      _$FamilyLinkModelFromJson(json);
}

bool _isTrue(Object? value) => value == true;
