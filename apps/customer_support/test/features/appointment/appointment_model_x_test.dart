import 'package:customer_support/features/appointment/data/appointment_model_x.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repositories/appointment.dart';

void main() {
  AppointmentModel withStatus(String s) =>
      AppointmentModel.fromJson({'id': 1, 'status': s});

  test('buttons per status', () {
    final booked = withStatus('BOOKED');
    final confirmed = withStatus('CONFIRMED');
    final done = withStatus('CANCELLED');

    expect(booked.canStaffAccept, isTrue);
    expect(withStatus('ACCEPTED').canStaffAccept, isFalse);
    expect(booked.canStaffNote && booked.canStaffConfirm, isTrue);
    expect(confirmed.canStaffConfirm || confirmed.canStaffNote, isFalse);
    expect(confirmed.canStaffCancel && confirmed.canStaffReschedule, isTrue);
    expect(done.canStaffCancel || done.canStaffReschedule, isFalse);
  });
}
