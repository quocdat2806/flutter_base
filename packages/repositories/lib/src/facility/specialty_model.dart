import 'package:freezed_annotation/freezed_annotation.dart';

part 'specialty_model.freezed.dart';
part 'specialty_model.g.dart';

/// Bookable specialty of a facility (`GET facilities/{id}/specialties`).
/// Derived from MICOM by the backend; may be empty.
@freezed
abstract class SpecialtyModel with _$SpecialtyModel {
  const factory SpecialtyModel({
    required int id,
    @Default('') String name,

    /// Global specialty code (`noi`, `tai-mui-hong`…).
    String? code,
  }) = _SpecialtyModel;

  factory SpecialtyModel.fromJson(Map<String, dynamic> json) =>
      _$SpecialtyModelFromJson(json);
}
