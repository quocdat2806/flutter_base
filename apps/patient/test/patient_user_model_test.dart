import 'package:flutter_test/flutter_test.dart';
import 'package:patient/features/profile/data/patient_user_model.dart';
import 'package:patient/features/profile/data/patient_user_x.dart';
import 'package:repositories/identity.dart';

void main() {
  final json = {
    'id': 1,
    'fullName': 'Nguyễn Văn A',
    'phone': '0912345678',
    'consentRequired': true,
    'linkedFacilities': [
      1,
      '2',
      {'facilityId': 3},
      'x',
    ],
    'facilityLinks': [
      {'facilityId': 1, 'facilityCode': 'S001'},
      {
        'facilityId': 1,
        'facilityCode': 'S001',
        'isPrimary': true,
        'contactPhone': '0912345678',
      },
      {'facilityId': 'oops'},
    ],
  };

  test('flat backend JSON: common part in user, patient part alongside', () {
    final p = PatientUserModel.fromJson(json);
    expect(p.user.fullName, 'Nguyễn Văn A');
    expect(p.consentRequired, isTrue);
    expect(p.linkedFacilities, [1, 2, 3]);
    expect(p.facilityLinks, hasLength(2)); // malformed item skipped
  });

  test('is an AppUser (shared code sees common fields)', () {
    final AppUser user = PatientUserModel.fromJson(json);
    expect(
      (user.id, user.fullName, user.phone),
      ('1', 'Nguyễn Văn A', '0912345678'),
    );
  });

  test('patient helpers live in the app extension', () {
    final p = PatientUserModel.fromJson(json);
    expect(p.facilityLinkOf(1)!.isPrimary, isTrue);
    expect(p.facilityCodeOf(1), 'S001');
    expect(p.contactPhonesByFacility, {1: '0912345678'});
  });
}
