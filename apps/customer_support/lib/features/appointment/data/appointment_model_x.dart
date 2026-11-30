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
