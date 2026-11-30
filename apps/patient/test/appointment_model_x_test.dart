import 'package:flutter_test/flutter_test.dart';
import 'package:patient/features/appointment/data/appointment_model_x.dart';
import 'package:repositories/appointment.dart';

void main() {
  AppointmentModel visit([Map<String, Object?> extra = const {}]) =>
      AppointmentModel.fromJson({
        'id': 1,
        'status': 'WAITING_FOR_EXAM',
        'micomRegid': 'S006BA1',
        ...extra,
      });

  test('own matched visit ⇒ can view results', () {
    expect(visit().canViewVisitResults, isTrue);
  });

  test('not for family members, missed visits or unmatched visits', () {
    expect(visit({'familyMemberId': 3}).canViewVisitResults, isFalse);
    expect(visit({'waitingStatus': 'missed'}).canViewVisitResults, isFalse);
    expect(visit({'micomRegid': ' '}).canViewVisitResults, isFalse);
    expect(visit({'status': 'BOOKED'}).canViewVisitResults, isFalse);
  });
}
