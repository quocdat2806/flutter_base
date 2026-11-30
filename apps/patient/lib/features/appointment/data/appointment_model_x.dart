import 'package:repositories/appointment.dart';

extension PatientAppointmentX on AppointmentModel {
  /// "View results": the account holder's own visit, already matched to a
  /// MICOM visit and not marked missed. A family member's results are not
  /// opened through this account.
  bool get canViewVisitResults =>
      visitRegid != null &&
      familyMemberId == null &&
      relationship == null &&
      status == AppointmentStatus.waitingForExam &&
      !isMissed;
}
