/// What every signed-in account has, whatever the app (patient, staff,
/// doctor, nurse...). Shared code (widgets, blocs, logging) depends on this,
/// so it accepts any app's user model.
abstract interface class AppUser {
  /// Backend id, normalised to a string (`7` and `"7"` both give `"7"`).
  String? get id;
  String get fullName;
  String get phone;
  String get email;
  String get avatar;
  String? get role;
  String? get userType;
}
