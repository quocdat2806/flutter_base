import 'package:freezed_annotation/freezed_annotation.dart';

import '../base/json_converters.dart';
import 'app_user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// Fields every account returns from login / refresh (`data.user`).
///
/// App-specific data lives in the app's own model that holds a [UserModel]
/// (composition), e.g. `PatientUserModel(user: ..., facilityLinks: ...)`.
@freezed
abstract class UserModel with _$UserModel implements AppUser {
  const factory UserModel({
    /// Backend id as a string, whether it arrives as `7` or `"7"`.
    // ignore: invalid_annotation_target
    @JsonKey(fromJson: _idFromJson) String? id,

    /// Staff id when the account is a CSKH/staff account.
    @LenientIntConverter() int? staffId,
    String? keycloakUserId,
    String? username,
    String? userType,
    String? role,
    @Default('') String fullName,
    @Default('') String phone,
    @Default('') String email,
    @Default('') String avatar,
    @Default('') String gender,
    @Default('') String status,
    @LenientDateTimeConverter() DateTime? dob,
    @LenientDateTimeConverter() DateTime? createdAt,
    bool? active,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

String? _idFromJson(Object? json) => json?.toString();
