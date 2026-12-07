import 'package:repositories/appointment.dart';

/// Staff actions available per status. The backend still enforces them;
/// these only decide which buttons are shown.
extension StaffAppointmentX on AppointmentModel {
  bool get _bookedOrAccepted =>
      status == AppointmentStatus.booked ||
      status == AppointmentStatus.accepted;

  /// "Accept" (`PUT cskh/appointments/{id}/accept`).
  bool get canStaffAccept => status == AppointmentStatus.booked;

  /// "Confirm": `BOOKED` / `ACCEPTED` ⇒ `CONFIRMED`.
  bool get canStaffConfirm => _bookedOrAccepted;

  /// Reschedule from `BOOKED`, `ACCEPTED` or `CONFIRMED` (a pushed one
  /// can't change facility).
  bool get canStaffReschedule =>
      _bookedOrAccepted || status == AppointmentStatus.confirmed;

  /// Cancel `BOOKED` / `ACCEPTED` / `CONFIRMED`, missed ones included;
  /// a pushed one also needs the MICOM fix ([cancelNeedsMicomFix]).
  bool get canStaffCancel =>
      _bookedOrAccepted || status == AppointmentStatus.confirmed;

  /// Staff note (`PUT cskh/appointments/{id}/note`).
  bool get canStaffNote => _bookedOrAccepted;
}

/// Who holds an appointment in the "accept" sense: only `ACCEPTED` ones are
/// held.
enum CskhClaimState { free, mine, other }

extension CskhClaimX on AppointmentModel {
  CskhClaimState get claimState => status != AppointmentStatus.accepted
      ? CskhClaimState.free
      : acceptedByMe
      ? CskhClaimState.mine
      : CskhClaimState.other;

  /// Someone accepted it; kept after confirm / visit / cancel.
  bool get hasAccepter =>
      acceptedByMe || (acceptedByName?.trim().isNotEmpty ?? false);

  /// The backend only cancels from `APP` (patient) or `CSKH` (staff).
  bool? get cancelledByPatient => status != AppointmentStatus.cancelled
      ? null
      : switch (statusSource?.trim().toUpperCase()) {
          'APP' => true,
          'CSKH' => false,
          _ => null,
        };

  /// Status set by the end-of-day job (from MICOM check-ins).
  bool get isAutoStatus => statusSource?.trim().toUpperCase() == 'JOB';
}
