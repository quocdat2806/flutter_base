import 'package:freezed_annotation/freezed_annotation.dart';

import 'specialty_model.dart';

part 'medical_service_model.freezed.dart';
part 'medical_service_model.g.dart';

/// Examination service of a facility (`GET facilities/{id}/services`).
@freezed
abstract class MedicalServiceModel with _$MedicalServiceModel {
  const factory MedicalServiceModel({
    required int id,
    @Default('') String name,
    @Default(0) num price,
    @Default(0) int durationMinutes,
    SpecialtyModel? specialty,
  }) = _MedicalServiceModel;

  factory MedicalServiceModel.fromJson(Map<String, dynamic> json) =>
      _$MedicalServiceModelFromJson(json);
}
