import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:repositories/repositories.dart';

part 'staff_option_model.freezed.dart';
part 'staff_option_model.g.dart';

/// A staff account in pickers (`GET cskh/staff`, `CskhStaffOption`).
@freezed
abstract class StaffOptionModel with _$StaffOptionModel {
  const factory StaffOptionModel({
    required int staffId,
    @Default('') String fullName,
    String? role,
    @LenientBoolConverter() @Default(true) bool active,
  }) = _StaffOptionModel;

  factory StaffOptionModel.fromJson(Map<String, dynamic> json) =>
      _$StaffOptionModelFromJson(json);
}
