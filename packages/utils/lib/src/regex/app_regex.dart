/// Shared regular expressions for validation and input formatting.
///
/// Ported from the customer-care app so form fields in any app validate the
/// same way. Pure Dart (no Flutter).
abstract class AppRegex {
  // ==================== Validation ====================

  /// Most digits a phone field may hold: `0xxxxxxxxx` (10) or
  /// `+84xxxxxxxxx` (11, the `+` not counted).
  static const int phoneMaxDigits = 11;

  /// Vietnamese phone number, local (`0xxxxxxxxx`) or international
  /// (`+84xxxxxxxxx`).
  static final RegExp phone = RegExp(r'^(?:0\d{9}|\+84\d{9})$');

  /// `+84`/`0084` + 9 digits — app rewrites to `0…` before calling the API.
  static final RegExp vnPhoneWithCountryCode = RegExp(r'^(?:\+|00)84(\d{9})$');

  /// Foreign number as stored: country code + digits, no `+`.
  static final RegExp storedForeignPhone = RegExp(r'^[1-9]\d{9,14}$');

  /// Vietnamese full name: accented/Latin letters and single spaces.
  static final RegExp fullName = RegExp(
    r'^[a-zA-ZÀÁÂÃÈÉÊÌÍÒÓÔÕÙÚÝàáâãèéêìíòóôõùúýĂăĐđĨĩŨũƠơƯưẠ-ỹ]+(?: [a-zA-ZÀÁÂÃÈÉÊÌÍÒÓÔÕÙÚÝàáâãèéêìíòóôõùúýĂăĐđĨĩŨũƠơƯưẠ-ỹ]+)*$',
  );

  /// Characters allowed while typing a full name (one trailing space kept so
  /// the next word can be typed; trimmed on blur).
  static final RegExp fullNameInvalidCharacter = RegExp(
    r'[^a-zA-ZÀÁÂÃÈÉÊÌÍÒÓÔÕÙÚÝàáâãèéêìíòóôõùúýĂăĐđĨĩŨũƠơƯưẠ-ỹ ]',
  );

  /// 9 digits (CMND) or 12 digits (CCCD).
  static final RegExp cccdNineOrTwelveDigits = RegExp(r'^(\d{9}|\d{12})$');

  static final RegExp email = RegExp(
    r"^[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z]{2,}$",
    caseSensitive: false,
  );

  /// 12-digit CCCD.
  static final RegExp cccd = RegExp(r'^\d{12}$');

  /// Letters and digits only.
  static final RegExp pid = RegExp(r'^[a-zA-Z0-9]+$');

  // ==================== Formatter / sanitisation ====================

  /// Non-ASCII / accented characters (block Vietnamese IME in password fields).
  /// Exceptions `₫ ¥ € •`: present on the Vietnamese iPhone symbol keyboard.
  static final RegExp nonAscii = RegExp(r'[^\x00-\x7F₫¥€•]');

  /// Leading whitespace.
  static final RegExp leadingWhitespace = RegExp(r'^\s+');

  /// One or more consecutive whitespace characters.
  static final RegExp whitespace = RegExp(r'\s+');

  /// Any non-digit character.
  static final RegExp nonDigit = RegExp(r'\D');
}
