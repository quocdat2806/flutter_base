import 'package:reactive_forms/reactive_forms.dart';
import 'package:utils/utils.dart' show AppRegex, InputMessages;

/// Validator presets for reactive form controls. The rules live in
/// `package:utils` (`AppRegex`); here they are attached to controls.
///
/// Use them when building the group — or pass them to [AppFormField], which
/// applies them when the control has none:
///
/// ```dart
/// FormGroup({'phone': FormControl<String>(validators: AppFormValidators.phone)})
/// ```
abstract final class AppFormValidators {
  /// `0` + 9 digits (10 total) or `+84` + 9 digits.
  static final List<Validator> phone = [
    Validators.required,
    Validators.pattern(AppRegex.phone),
  ];

  /// Letters and single spaces, no digits / special characters.
  static final List<Validator> fullName = [
    Validators.required,
    Validators.minLength(2),
    Validators.pattern(AppRegex.fullName),
  ];

  static final List<Validator> email = [
    Validators.required,
    Validators.email,
  ];

  /// 12-digit CCCD.
  static final List<Validator> cccd = [
    Validators.required,
    Validators.pattern(AppRegex.cccd),
  ];
}

/// Default Vietnamese validation messages, keyed like reactive_forms'
/// [ValidationMessage].
abstract final class AppFormMessages {
  static const phone = <String, ValidationMessageFunction>{
    ValidationMessage.required: _phoneRequired,
    ValidationMessage.pattern: _phoneInvalid,
  };

  static const fullName = <String, ValidationMessageFunction>{
    ValidationMessage.required: _nameRequired,
    ValidationMessage.minLength: _nameInvalid,
    ValidationMessage.pattern: _nameInvalid,
  };

  static const email = <String, ValidationMessageFunction>{
    ValidationMessage.required: _emailRequired,
    ValidationMessage.email: _emailInvalid,
  };

  static const cccd = <String, ValidationMessageFunction>{
    ValidationMessage.required: _cccdRequired,
    ValidationMessage.pattern: _cccdInvalid,
  };

  static String _phoneRequired(Object _) => InputMessages.phoneRequired;
  static String _phoneInvalid(Object _) => InputMessages.phoneInvalid;
  static String _nameRequired(Object _) => 'Vui lòng nhập họ và tên';
  static String _nameInvalid(Object _) => 'Họ tên chỉ gồm chữ cái, không có số';
  static String _emailRequired(Object _) => 'Vui lòng nhập email';
  static String _emailInvalid(Object _) => 'Email không hợp lệ';
  static String _cccdRequired(Object _) => 'Vui lòng nhập số CCCD';
  static String _cccdInvalid(Object _) => 'Số CCCD phải gồm 12 chữ số';
}
