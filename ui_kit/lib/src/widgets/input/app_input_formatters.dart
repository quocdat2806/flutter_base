import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:utils/utils.dart';

/// Capitalises the first letter of each word once IME composing finishes,
/// keeping the other characters and the cursor.
class CapitalizeWordsFormatter extends TextInputFormatter {
  const CapitalizeWordsFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.composing.isValid && !newValue.composing.isCollapsed) {
      return newValue;
    }
    final text = AppFormatter.capitalizeWords(newValue.text);
    if (text == newValue.text) return newValue;
    int offsetAfterFormatting(int offset) => offset < 0
        ? offset
        : AppFormatter.capitalizeWords(
            newValue.text.substring(0, offset),
          ).length;
    return newValue.copyWith(
      text: text,
      selection: newValue.selection.copyWith(
        baseOffset: offsetAfterFormatting(newValue.selection.baseOffset),
        extentOffset: offsetAfterFormatting(newValue.selection.extentOffset),
      ),
      composing: TextRange.empty,
    );
  }
}

/// `dd/MM/yyyy` date field: inserts `/` automatically as the user types.
class DateSlashInputFormatter extends TextInputFormatter {
  const DateSlashInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final typingAtEnd =
        newValue.text.length > oldValue.text.length &&
        newValue.selection.isCollapsed &&
        newValue.selection.baseOffset == newValue.text.length;
    if (!typingAtEnd) return newValue;
    final parts = ['', '', ''];
    var field = 0;
    for (final char in newValue.text.split('')) {
      if (char == '/') {
        if (field < 2 && parts[field].length == 1) {
          parts[field] = '0${parts[field]}';
          field++;
        }
        continue;
      }
      final digit = int.tryParse(char);
      if (digit == null) continue;
      if (field == 2) {
        if (parts[2].length < 4) parts[2] += char;
        continue;
      }
      final padNow = parts[field].isEmpty && digit >= (field == 0 ? 4 : 2);
      parts[field] = padNow ? '0$char' : parts[field] + char;
      if (parts[field].length == 2) field++;
    }
    final buffer = StringBuffer(parts[0]);
    if (field > 0) buffer.write('/${parts[1]}');
    if (field > 1) buffer.write('/${parts[2]}');
    final text = buffer.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// Blocks a leading whitespace character.
class NoLeadingSpaceFormatter extends TextInputFormatter {
  const NoLeadingSpaceFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.startsWith(' ')) {
      final text = newValue.text.replaceFirst(AppRegex.leadingWhitespace, '');
      final diff = newValue.text.length - text.length;
      final offset = (newValue.selection.end - diff).clamp(0, text.length);
      return TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: offset),
      );
    }
    return newValue;
  }
}

/// Keeps only letters and single spaces for a full-name field.
class FullNameInputFormatter extends TextInputFormatter {
  const FullNameInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.composing.isValid && !newValue.composing.isCollapsed) {
      return newValue;
    }

    final normalized = newValue.text
        .replaceAll(AppRegex.fullNameInvalidCharacter, '')
        .replaceAll(AppRegex.whitespace, ' ')
        .replaceFirst(RegExp(r'^ +'), '');
    if (normalized == newValue.text) return newValue;

    int normalizedOffset(int offset) {
      if (offset < 0) return offset;
      return newValue.text
          .substring(0, offset)
          .replaceAll(AppRegex.fullNameInvalidCharacter, '')
          .replaceAll(AppRegex.whitespace, ' ')
          .replaceFirst(RegExp(r'^ +'), '')
          .length;
    }

    return newValue.copyWith(
      text: normalized,
      selection: newValue.selection.copyWith(
        baseOffset: normalizedOffset(newValue.selection.baseOffset),
        extentOffset: normalizedOffset(newValue.selection.extentOffset),
      ),
      composing: TextRange.empty,
    );
  }
}

/// Caps text length and runs a callback when the limit is exceeded.
class MaxLengthNotifierFormatter extends TextInputFormatter {
  const MaxLengthNotifierFormatter({
    required this.onExceeded,
    required this.onNormal,
    required this.maxLength,
  });

  final VoidCallback onExceeded;
  final VoidCallback onNormal;
  final int maxLength;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.length > maxLength) {
      onExceeded();
      if (oldValue.text.length == maxLength) {
        return oldValue;
      }
      return TextEditingValue(
        text: newValue.text.substring(0, maxLength),
        selection: TextSelection.collapsed(offset: maxLength),
      );
    } else {
      onNormal();
      return newValue;
    }
  }
}

/// Blocks non-ASCII characters without touching an iOS IME composing string.
class AsciiPasswordInputFormatter extends TextInputFormatter {
  const AsciiPasswordInputFormatter({this.onVietnameseFolded});

  final ValueChanged<bool>? onVietnameseFolded;

  static final FilteringTextInputFormatter _asciiOnly =
      FilteringTextInputFormatter.deny(AppRegex.nonAscii);

  static const Map<String, String> _vietnameseGroups = {
    'a': 'àáạảãâầấậẩẫăằắặẳẵ',
    'e': 'èéẹẻẽêềếệểễ',
    'i': 'ìíịỉĩ',
    'o': 'òóọỏõôồốộổỗơờớợởỡ',
    'u': 'ùúụủũưừứựửữ',
    'y': 'ỳýỵỷỹ',
    'd': 'đ',
  };

  static final Map<String, String> _toBase = {
    for (final MapEntry(key: base, value: chars) in _vietnameseGroups.entries)
      for (final char in chars.split('')) ...{
        char: base,
        char.toUpperCase(): base.toUpperCase(),
      },
  };

  /// Strips Vietnamese diacritics: `â` ⇒ `a`, `Đ` ⇒ `D`.
  static String foldVietnamese(String text) =>
      text.split('').map((c) => _toBase[c] ?? c).join();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      if (!AppRegex.nonAscii.hasMatch(newValue.text)) {
        if (newValue.text != oldValue.text) onVietnameseFolded?.call(false);
        return newValue;
      }
      onVietnameseFolded?.call(true);
      return _asciiOnly.formatEditUpdate(
        oldValue,
        newValue.copyWith(
          text: foldVietnamese(newValue.text),
          composing: TextRange.empty,
        ),
      );
    }
    if (newValue.composing.isValid && !newValue.composing.isCollapsed) {
      return newValue;
    }
    return _asciiOnly.formatEditUpdate(oldValue, newValue);
  }
}

/// Vietnamese phone number: keeps digits and a leading `+`, max [maxDigits].
class PhoneInputFormatter extends TextInputFormatter {
  const PhoneInputFormatter({
    this.maxDigits = AppRegex.phoneMaxDigits,
    this.onExceeded,
  });

  final int maxDigits;
  final VoidCallback? onExceeded;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    final effectiveMaxDigits = text.startsWith('+') ? maxDigits : maxDigits - 1;
    final cursor = newValue.selection.end;
    final out = StringBuffer();
    var digits = 0;
    var offset = 0;
    var exceeded = false;
    for (var i = 0; i < text.length; i++) {
      final ch = text[i];
      final isPlus = ch == '+' && i == 0;
      final isDigit = '0123456789'.contains(ch);
      final keep = isPlus || (isDigit && digits < effectiveMaxDigits);
      if (isDigit && !keep) exceeded = true;
      if (!keep) continue;
      out.write(ch);
      if (isDigit) digits++;
      if (i < cursor) offset++;
    }
    if (exceeded) {
      onExceeded?.call();
      if (_digitCount(oldValue.text) >= effectiveMaxDigits) return oldValue;
    }
    final result = out.toString();
    if (result == text) return newValue;
    return TextEditingValue(
      text: result,
      selection: TextSelection.collapsed(offset: offset),
    );
  }

  static int _digitCount(String text) =>
      text.replaceAll(AppRegex.nonDigit, '').length;
}

/// CCCD length cap (12 digits) with an exceeded callback.
class MaxCccdLengthFormatter extends MaxLengthNotifierFormatter {
  const MaxCccdLengthFormatter({
    required super.onExceeded,
    required super.onNormal,
    super.maxLength = 12,
  });
}

class AppFormatter {
  AppFormatter._();

  static final _wordInitial = RegExp(r'(^|\s)(\S)', unicode: true);

  static String capitalizeWords(String value) => value.replaceAllMapped(
    _wordInitial,
    (match) => '${match[1]}${match[2]!.toUpperCase()}',
  );

  /// Phone as the backend returns it: local stays; foreign (country code +
  /// digits, no `+`) gets a `+`.
  static String formatPhone(String value) {
    final trimmed = value.trim();
    return AppRegex.storedForeignPhone.hasMatch(trimmed)
        ? '+$trimmed'
        : trimmed;
  }

  /// Phone for the API: drop spaces; `+84`/`0084` + 9 digits ⇒ `0` + 9.
  static String phoneForApi(String value) => value
      .replaceAll(AppRegex.whitespace, '')
      .replaceFirstMapped(AppRegex.vnPhoneWithCountryCode, (m) => '0${m[1]}');

  static const int _timeLengthWithMinutes = 5;

  static String formatStartTime(String startTime) {
    final trimmed = startTime.trim();
    return trimmed.length >= _timeLengthWithMinutes
        ? trimmed.substring(0, _timeLengthWithMinutes)
        : trimmed;
  }
}
