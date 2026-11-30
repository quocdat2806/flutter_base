/// Appointment status (`status`). Read case-insensitively; unknown values
/// map to [unknown].
enum AppointmentStatus {
  booked('BOOKED'),
  accepted('ACCEPTED'),
  confirmed('CONFIRMED'),
  waitingForExam('WAITING_FOR_EXAM'),
  cancelled('CANCELLED'),
  unknown('');

  const AppointmentStatus(this.apiValue);

  final String apiValue;

  static AppointmentStatus fromJson(Object? json) {
    final code = _code(json);
    return values.firstWhere(
      (v) => v != unknown && v.apiValue == code,
      orElse: () => unknown,
    );
  }
}

/// MICOM push state (`micomPushStatus`); `null` = not in the push flow yet
/// (appointment not confirmed).
enum MicomPushStatus {
  pending('PENDING'),
  sent('SENT'),
  waitingPatient('WAITING_PATIENT'),
  failed('FAILED'),
  skippedCancelled('SKIPPED_CANCELLED'),
  unknown('');

  const MicomPushStatus(this.apiValue);

  final String apiValue;

  /// Blank ⇒ `null`.
  static MicomPushStatus? fromJson(Object? json) {
    final code = _code(json);
    if (code == null || code.isEmpty) return null;
    return values.firstWhere(
      (v) => v != unknown && v.apiValue == code,
      orElse: () => unknown,
    );
  }
}

/// Waiting state (`waitingStatus`); [missed] = the patient did not come.
enum WaitingStatus {
  waiting('WAITING'),
  missed('MISSED'),
  cancelled('CANCELLED'),
  unknown('');

  const WaitingStatus(this.apiValue);

  final String apiValue;

  /// Blank ⇒ `null`.
  static WaitingStatus? fromJson(Object? json) {
    final code = _code(json);
    if (code == null || code.isEmpty) return null;
    return values.firstWhere(
      (v) => v != unknown && v.apiValue == code,
      orElse: () => unknown,
    );
  }
}

/// `period` filter of the appointment search.
enum AppointmentPeriod {
  /// Still valid from today on, nearest first.
  next('NEXT'),

  /// Past date, cancelled, missed or visited; newest first.
  history('HISTORY'),

  /// Legacy date-only filters kept by the backend for the old app.
  upcoming('UPCOMING'),
  past('PAST');

  const AppointmentPeriod(this.apiValue);

  final String apiValue;
}

String? _code(Object? json) =>
    json is String ? json.trim().toUpperCase() : null;
