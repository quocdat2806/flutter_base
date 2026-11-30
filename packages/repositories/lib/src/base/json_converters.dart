import 'package:json_annotation/json_annotation.dart';

/// Reads a date the backend may send as ISO-8601 (`1990-05-01`,
/// `2026-01-01T08:00:00Z`), `dd/MM/yyyy` or epoch milliseconds. Anything
/// else reads as `null` instead of failing the whole model. Writes ISO-8601.
final class LenientDateTimeConverter
    implements JsonConverter<DateTime?, Object?> {
  const LenientDateTimeConverter();

  static final _dmy = RegExp(r'^(\d{1,2})/(\d{1,2})/(\d{4})$');

  @override
  DateTime? fromJson(Object? json) => switch (json) {
    final int ms => DateTime.fromMillisecondsSinceEpoch(ms),
    final String s when _dmy.hasMatch(s.trim()) => _fromDmy(s.trim()),
    final String s => DateTime.tryParse(s.trim()),
    _ => null,
  };

  @override
  Object? toJson(DateTime? date) => date?.toIso8601String();

  static DateTime? _fromDmy(String s) {
    final m = _dmy.firstMatch(s)!;
    final day = int.parse(m[1]!);
    final month = int.parse(m[2]!);
    final date = DateTime(int.parse(m[3]!), month, day);
    // Reject overflow such as 31/02 (DateTime would roll it into March).
    return date.month == month && date.day == day ? date : null;
  }
}

/// Reads an id the backend may send as `7`, `7.0` or `"7"`; anything else
/// reads as `null`.
final class LenientIntConverter implements JsonConverter<int?, Object?> {
  const LenientIntConverter();

  @override
  int? fromJson(Object? json) => switch (json) {
    final num n => n.toInt(),
    final String s => int.tryParse(s.trim()),
    _ => null,
  };

  @override
  Object? toJson(int? value) => value;
}

/// Reads `true`, `"true"` or a non-zero number as `true`; anything else
/// (including `null`) as `false`.
final class LenientBoolConverter implements JsonConverter<bool, Object?> {
  const LenientBoolConverter();

  @override
  bool fromJson(Object? json) => switch (json) {
    final bool b => b,
    final String s => s.trim().toLowerCase() == 'true',
    final num n => n != 0,
    _ => false,
  };

  @override
  Object? toJson(bool value) => value;
}
