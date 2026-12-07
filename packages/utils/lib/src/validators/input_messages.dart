/// User-facing input messages shared by every form field (plain and reactive).
///
/// One source of truth so the login form and the reactive `ui_kit` fields show
/// the exact same wording. Add other field messages here as they are needed.
abstract final class InputMessages {
  static const phoneRequired = 'Vui lòng nhập số điện thoại';
  static const phoneInvalid =
      'Số điện thoại không hợp lệ, vui lòng nhập 10 chữ số bắt đầu từ số 0 hoặc +84';

  /// Local `0…` number went past 10 digits.
  static const phoneMaxLocal = 'Nhập tối đa 10 chữ số';

  /// `+…` international number went past 11 digits.
  static const phoneMaxIntl = 'Nhập tối đa 11 chữ số';
}
