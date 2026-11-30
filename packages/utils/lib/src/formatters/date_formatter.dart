import 'package:intl/intl.dart';

import '../extensions/date_time_extensions.dart';

/// Date formatting with numeric patterns. They need no locale data, so no
/// `initializeDateFormatting` call is required and nothing can throw.
abstract final class DateFormatter {
  static final _date = DateFormat('dd/MM/yyyy');
  static final _time = DateFormat('HH:mm');
  static final _dateTime = DateFormat('HH:mm dd/MM/yyyy');
  static final _api = DateFormat('yyyy-MM-dd');

  /// `14/11/2026`.
  static String date(DateTime d) => _date.format(d);

  /// `14:05`.
  static String time(DateTime d) => _time.format(d);

  /// `14:05 14/11/2026`.
  static String dateTime(DateTime d) => _dateTime.format(d);

  /// ISO-8601 date only (`2026-11-14`) for API payloads.
  static String apiDate(DateTime d) => _api.format(d);

  /// Human relative label for chat / notifications. Labels are Vietnamese
  /// by default; pass [labels] for another language.
  static String relative(
    DateTime d, {
    DateTime? now,
    RelativeLabels labels = const RelativeLabels(),
  }) {
    final ref = now ?? DateTime.now();
    final diff = ref.difference(d);
    if (diff.isNegative) return dateTime(d);
    if (diff.inSeconds < 60) return labels.justNow;
    if (diff.inMinutes < 60) return labels.minutesAgo(diff.inMinutes);
    if (d.isSameDay(ref)) return labels.hoursAgo(diff.inHours);
    if (d.isSameDay(ref.subtract(const Duration(days: 1)))) {
      return '${labels.yesterday} ${time(d)}';
    }
    if (diff.inDays < 7) return labels.daysAgo(diff.inDays);
    return date(d);
  }
}

/// Strings used by [DateFormatter.relative].
final class RelativeLabels {
  const RelativeLabels({
    this.justNow = 'Vừa xong',
    this.yesterday = 'Hôm qua',
    this.minutesSuffix = 'phút trước',
    this.hoursSuffix = 'giờ trước',
    this.daysSuffix = 'ngày trước',
  });

  final String justNow;
  final String yesterday;
  final String minutesSuffix;
  final String hoursSuffix;
  final String daysSuffix;

  String minutesAgo(int n) => '$n $minutesSuffix';
  String hoursAgo(int n) => '$n $hoursSuffix';
  String daysAgo(int n) => '$n $daysSuffix';
}
