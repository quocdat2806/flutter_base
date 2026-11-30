import 'package:freezed_annotation/freezed_annotation.dart';

part 'facility_model.freezed.dart';
part 'facility_model.g.dart';

/// A facility (`GET facilities`).
@freezed
abstract class FacilityModel with _$FacilityModel {
  const factory FacilityModel({
    required int id,
    @Default('') String name,
    @Default('') String address,
    @Default('') String phone,
    @Default(true) bool active,
    @Default('') String imageUrl,

    /// MICOM facility code (`S006`…), value of `X-Facility-Code`.
    String? code,

    /// Short name (`LTN`…).
    String? shortName,

    /// Google Maps link of the facility.
    String? location,
    bool? linkAvailable,
    String? linkUnavailableReason,
  }) = _FacilityModel;

  factory FacilityModel.fromJson(Map<String, dynamic> json) =>
      _$FacilityModelFromJson(json);
}
