import 'package:freezed_annotation/freezed_annotation.dart';

import 'specialty_model.dart';

part 'doctor_model.freezed.dart';
part 'doctor_model.g.dart';

/// Doctor of a facility (`GET facilities/{id}/doctors`).
@freezed
abstract class DoctorModel with _$DoctorModel {
  const DoctorModel._();

  const factory DoctorModel({
    required int id,
    @Default('') String fullName,
    @Default(true) bool active,
    SpecialtyModel? specialty,

    /// Academic title (`ThS.BS`…), optional.
    String? title,
    String? avatarUrl,
  }) = _DoctorModel;

  factory DoctorModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorModelFromJson(json);

  /// Name with the title when there is one (`ThS.BS Nguyễn Văn A`).
  String get displayName {
    final prefix = title?.trim() ?? '';
    return prefix.isEmpty ? fullName : '$prefix $fullName';
  }
}
