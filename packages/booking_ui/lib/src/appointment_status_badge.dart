import 'package:flutter/material.dart';
import 'package:repositories/appointment.dart';
import 'package:ui_kit/ui_kit.dart';

import 'l10n/booking_localizations.dart';

/// Status shown for an appointment: [AppointmentModel.status] merged with
/// `waitingStatus` (a missed visit stays `CONFIRMED` with `MISSED`).
enum AppointmentDisplayStatus {
  booked(AppTone.warning),
  accepted(AppTone.success),
  confirmed(AppTone.info),
  arrived(AppTone.info),
  missed(AppTone.neutral),
  cancelled(AppTone.error);

  const AppointmentDisplayStatus(this.tone);

  final AppTone tone;

  String label(BookingLocalizations l10n) => switch (this) {
    booked => l10n.statusBooked,
    accepted => l10n.statusAccepted,
    confirmed => l10n.statusConfirmed,
    arrived => l10n.statusArrived,
    missed => l10n.statusMissed,
    cancelled => l10n.statusCancelled,
  };

  /// `null` for an unknown status: no badge.
  static AppointmentDisplayStatus? of(
    AppointmentStatus status,
    WaitingStatus? waitingStatus,
  ) {
    if (status == AppointmentStatus.cancelled ||
        waitingStatus == WaitingStatus.cancelled) {
      return cancelled;
    }
    if (waitingStatus == WaitingStatus.missed) return missed;
    return switch (status) {
      AppointmentStatus.waitingForExam => arrived,
      AppointmentStatus.confirmed => confirmed,
      AppointmentStatus.accepted => accepted,
      AppointmentStatus.booked => booked,
      _ => null,
    };
  }
}

class AppointmentStatusBadge extends StatelessWidget {
  const AppointmentStatusBadge({
    required this.status,
    this.waitingStatus,
    super.key,
  });

  AppointmentStatusBadge.of(AppointmentModel item, {Key? key})
    : this(status: item.status, waitingStatus: item.waitingStatus, key: key);

  final AppointmentStatus status;
  final WaitingStatus? waitingStatus;

  @override
  Widget build(BuildContext context) {
    final s = AppointmentDisplayStatus.of(status, waitingStatus);
    if (s == null) return const SizedBox.shrink();
    return AppStatusBadge(
      label: s.label(BookingLocalizations.of(context)),
      tone: s.tone,
    );
  }
}

/// Tag for appointments booked by staff ([AppointmentModel.isBookedByStaff]).
class StaffBookedBadge extends StatelessWidget {
  const StaffBookedBadge({super.key});

  @override
  Widget build(BuildContext context) => AppStatusBadge(
    label: BookingLocalizations.of(context).staffBooked,
    tone: AppTone.info,
  );
}
