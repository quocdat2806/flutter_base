import 'package:flutter_test/flutter_test.dart';
import 'package:repositories/appointment.dart';

import 'helpers/json_adapter.dart';

void main() {
  group('AppointmentModel', () {
    test('bookedBy set ⇒ booked by staff; blank / missing ⇒ not', () {
      expect(
        AppointmentModel.fromJson({
          'id': 1,
          'bookedBy': 'cskh01',
        }).isBookedByStaff,
        isTrue,
      );
      expect(AppointmentModel.fromJson({'id': 1}).isBookedByStaff, isFalse);
      expect(
        AppointmentModel.fromJson({'id': 1, 'bookedBy': ''}).isBookedByStaff,
        isFalse,
      );
    });

    test('lenient parsing of ids, flags, dates, enums', () {
      final a = AppointmentModel.fromJson({
        'id': 9,
        'status': ' confirmed ',
        'micomPushStatus': 'SENT',
        'facilityId': '3',
        'patientId': 42,
        'canCancel': 'true',
        'acceptedByMe': 1,
        'appointmentDate': '2026-12-01',
        'patientDob': '01/05/1990',
        'startTime': '08:30:00',
        'micomRegid': ' S006BA260925014 ',
        'micomCandidates': [
          {'ptnid': 'P1', 'fullName': 'A'},
          {'fullName': 'no ptnid'},
          'broken',
        ],
      });
      expect(a.status, AppointmentStatus.confirmed);
      expect(a.facilityId, 3);
      expect(a.patientId, '42');
      expect(a.canCancel, isTrue);
      expect(a.acceptedByMe, isTrue);
      expect(a.appointmentDate, DateTime(2026, 12));
      expect(a.patientDob, DateTime(1990, 5));
      expect(a.formattedTime, '08:30');
      expect(a.micomCandidates.map((c) => c.ptnid), ['P1']);
      expect(a.isPushedToMicom, isTrue);
      expect(a.cancelNeedsMicomFix, isTrue);
      expect(a.visitRegid, 'S006BA260925014');
      expect(a.visitFacilityCode, 'S006');
    });

    test('unknown status / push status do not crash', () {
      final a = AppointmentModel.fromJson({
        'id': 1,
        'status': 'NEW_STATE',
        'micomPushStatus': 'SOMETHING',
      });
      expect(a.status, AppointmentStatus.unknown);
      expect(a.micomPushStatus, MicomPushStatus.unknown);
      expect(
        AppointmentModel.fromJson({
          'id': 1,
          'micomPushStatus': ' ',
        }).micomPushStatus,
        isNull,
      );
    });
  });

  group('SlotSessionModel / TimeSlotModel', () {
    test('remaining places, crowded (warn only) and full (hard limit)', () {
      const open = SlotSessionModel(capacity: 72, booked: 15, remaining: 57);
      const crowded = SlotSessionModel(capacity: 72, booked: 80, remaining: 0);
      const full = SlotSessionModel(
        capacity: 72,
        booked: 72,
        remaining: 0,
        hardLimit: true,
      );
      const unlimited = SlotSessionModel(booked: 3);

      expect(open.remainingSlots, 57);
      expect(open.isOverCapacity, isFalse);
      expect(crowded.isCrowded, isTrue);
      expect(crowded.isFull, isFalse);
      expect(full.isFull, isTrue);
      expect(unlimited.remainingSlots, isNull);
      expect(
        const SlotSessionModel(capacity: 10, booked: 12).remainingSlots,
        0,
      );
    });

    test('selectable unless past or in a full hard-limit session', () {
      const fullSession = SlotSessionModel(
        capacity: 1,
        booked: 1,
        hardLimit: true,
      );
      expect(const TimeSlotModel(id: 1).isSelectable, isTrue);
      expect(const TimeSlotModel(id: 1, past: true).isSelectable, isFalse);
      expect(
        const TimeSlotModel(id: 1, session: fullSession).isSelectable,
        isFalse,
      );
    });

    test('period from session code, else from the start hour', () {
      expect(
        const TimeSlotModel(
          id: 1,
          startTime: '08:00',
          session: SlotSessionModel(code: 'evening'),
        ).periodCode,
        SlotSessionModel.evening,
      );
      expect(
        [
          '08:00',
          '13:30',
          '18:00',
        ].map((t) => TimeSlotModel(id: 1, startTime: t).periodCode),
        ['MORNING', 'AFTERNOON', 'EVENING'],
      );
    });
  });

  group('AppointmentRepositoryImpl', () {
    test('create sends dates in backend formats, omits nulls', () async {
      final adapter = JsonAdapter((_) => ok({'id': 5, 'status': 'BOOKED'}));
      final result = await AppointmentRepositoryImpl(apiWith(adapter))
          .createAppointment(
            CreateAppointmentRequest(
              facilityId: 1,
              slotId: 2,
              fullName: 'Nguyễn Văn A',
              phone: '0912345678',
              reason: 'Khám tổng quát',
              patientDob: DateTime(1990, 5, 1),
              patientGender: 'MALE',
            ),
          );

      expect(result.getRight().toNullable()?.status, AppointmentStatus.booked);
      expect(adapter.requests.single.data, {
        'facilityId': 1,
        'slotId': 2,
        'fullName': 'Nguyễn Văn A',
        'phone': '0912345678',
        'reason': 'Khám tổng quát',
        'patientDob': '01/05/1990',
        'patientGender': 'MALE',
      });
    });

    test('search body: dd/MM/yyyy dates, enum values, no nulls', () async {
      final adapter = JsonAdapter(
        (_) => ok(
          page([
            {'id': 1},
          ]),
        ),
      );
      await AppointmentRepositoryImpl(apiWith(adapter)).searchAppointments(
        dateFrom: DateTime(2026, 1, 9),
        period: AppointmentPeriod.next,
      );
      expect(adapter.requests.single.data, {
        'appointmentDateFrom': '09/01/2026',
        'period': 'NEXT',
        'page': 1,
        'size': 20,
      });
    });

    test('upcoming: data null ⇒ Right(null)', () async {
      final repo = AppointmentRepositoryImpl(
        apiWith(JsonAdapter((_) => ok(null))),
      );
      final result = await repo.getUpcomingAppointment();
      expect(result.isRight(), isTrue);
      expect(result.getRight().toNullable(), isNull);
    });

    test('cancel sends the trimmed reason only when not blank', () async {
      final adapter = JsonAdapter((_) => ok(null));
      final repo = AppointmentRepositoryImpl(apiWith(adapter));
      await repo.cancelAppointment(4, reason: '  ');
      await repo.cancelAppointment(4, reason: ' bận ');
      expect(adapter.requests[0].uri.path, '/v1/appointments/4/cancel');
      expect(adapter.requests[0].data, <String, Object?>{});
      expect(adapter.requests[1].data, {'reason': 'bận'});
    });

    test('available dates: follows pages, parses formats, sorts', () async {
      final adapter = JsonAdapter((o) {
        final p = o.queryParameters['page'] as int;
        return ok(
          p == 1
              ? page(
                  [
                    '2026-12-05',
                    [2026, 12, 2],
                  ],
                  size: 2,
                  total: 5,
                )
              : page(
                  ['03/12/2026', 'bad', '2026/12/04'],
                  page: 2,
                  size: 3,
                  total: 5,
                ),
        );
      });
      final result = await AppointmentRepositoryImpl(apiWith(adapter))
          .getAvailableDates(
            facilityId: 1,
            from: DateTime(2026, 12),
            to: DateTime(2026, 12, 31),
          );
      expect(adapter.requests, hasLength(2));
      expect(adapter.requests.first.queryParameters['from'], '2026-12-01');
      expect(result.getRight().toNullable(), [
        DateTime(2026, 12, 2),
        DateTime(2026, 12, 3),
        DateTime(2026, 12, 4),
        DateTime(2026, 12, 5),
      ]);
    });

    test('slots always ask for past ones of today', () async {
      final adapter = JsonAdapter(
        (_) => ok(
          page([
            {'id': 1, 'startTime': '07:30:00', 'date': '2026-12-03'},
          ]),
        ),
      );
      final result = await AppointmentRepositoryImpl(
        apiWith(adapter),
      ).getSlots(date: DateTime(2026, 12, 3), facilityId: 6);
      expect(adapter.requests.single.queryParameters, {
        'date': '2026-12-03',
        'facilityId': 6,
        'includePast': true,
        'page': 1,
        'size': 100,
      });
      expect(
        result.getRight().toNullable()!.items.single.formattedTime,
        '07:30',
      );
    });
  });
}
