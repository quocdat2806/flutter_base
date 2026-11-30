import 'package:booking_ui/booking_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:repositories/appointment.dart';
import 'package:ui_kit/ui_kit.dart';

Future<void> _pumpVi(WidgetTester tester, Widget child) => tester.pumpWidget(
  MaterialApp(
    theme: AppTheme.light(),
    locale: const Locale('vi'),
    supportedLocales: BookingLocalizations.supportedLocales,
    localizationsDelegates: const [
      BookingLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: Scaffold(body: SingleChildScrollView(child: child)),
  ),
);

void main() {
  group('SlotPeriodGroup', () {
    test('groups by session code, morning → afternoon → evening', () {
      const evening = SlotSessionModel(code: 'EVENING', capacity: 20);
      const morning = SlotSessionModel(code: 'MORNING', capacity: 72);
      final groups = SlotPeriodGroup.group(const [
        TimeSlotModel(id: 3, startTime: '17:30', session: evening),
        TimeSlotModel(id: 1, startTime: '07:00', session: morning),
        TimeSlotModel(id: 2, startTime: '07:30', session: morning),
      ]);
      expect(groups.map((g) => g.code), ['MORNING', 'EVENING']);
      expect(groups.first.slots.map((s) => s.id), [1, 2]);
      expect(groups.first.session, morning);
      expect(groups.last.session, evening);
    });

    test('without session the start time decides the period', () {
      final groups = SlotPeriodGroup.group(const [
        TimeSlotModel(id: 1, startTime: '08:00'),
        TimeSlotModel(id: 2, startTime: '13:30'),
        TimeSlotModel(id: 3, startTime: '18:00'),
        TimeSlotModel(id: 4, startTime: '11:30'),
      ]);
      expect(groups.map((g) => g.code), ['MORNING', 'AFTERNOON', 'EVENING']);
      expect(groups.first.slots.map((s) => s.id), [1, 4]);
      expect(groups.every((g) => g.session == null), isTrue);
    });
  });

  group('TimeSlotSelector', () {
    testWidgets('session hours + capacity; only full hard-limit blocks', (
      tester,
    ) async {
      TimeSlotModel? picked;
      final form = FormGroup({'timeSlot': FormControl<String>()});
      const slots = [
        TimeSlotModel(
          id: 1,
          startTime: '07:30:00',
          session: SlotSessionModel(
            code: 'MORNING',
            startTime: '06:00:00',
            endTime: '12:00:00',
            capacity: 72,
            booked: 15,
            remaining: 57,
          ),
        ),
        TimeSlotModel(
          id: 2,
          startTime: '13:30',
          session: SlotSessionModel(
            code: 'AFTERNOON',
            startTime: '13:00',
            endTime: '17:00',
            capacity: 40,
            booked: 41,
            remaining: 0,
          ),
        ),
        TimeSlotModel(
          id: 3,
          startTime: '18:00',
          session: SlotSessionModel(
            code: 'EVENING',
            startTime: '17:00',
            endTime: '20:00',
            capacity: 10,
            booked: 10,
            remaining: 0,
            hardLimit: true,
          ),
        ),
      ];
      await _pumpVi(
        tester,
        ReactiveForm(
          formGroup: form,
          child: TimeSlotSelector(
            formControlName: 'timeSlot',
            groups: SlotPeriodGroup.group(slots),
            selectedSlot: null,
            onSlotSelected: (slot) => picked = slot,
          ),
        ),
      );

      expect(find.text('Sáng'), findsOneWidget);
      expect(find.text('06:00 – 12:00'), findsOneWidget);
      expect(find.text('13:00 – 17:00'), findsOneWidget);
      expect(
        find.text('Ca đông, Chăm sóc khách hàng sẽ gọi xác nhận'),
        findsOneWidget,
      );
      expect(find.text('17:00 – 20:00'), findsOneWidget);
      expect(find.text('Ca này đã đủ chỗ'), findsOneWidget);
      expect(find.text('Đã đủ'), findsOneWidget);

      await tester.tap(find.text('18:00'));
      await tester.pump();
      expect(picked, isNull, reason: 'full hard-limit session');

      await tester.tap(find.text('13:30'));
      await tester.pump();
      expect(picked?.id, 2, reason: 'crowded session only warns');
      expect(form.control('timeSlot').value, '13:30');
    });

    testWidgets('booked count tag; past slot has none and is not pickable', (
      tester,
    ) async {
      TimeSlotModel? picked;
      final form = FormGroup({'timeSlot': FormControl<String>()});
      await _pumpVi(
        tester,
        ReactiveForm(
          formGroup: form,
          child: TimeSlotSelector(
            formControlName: 'timeSlot',
            groups: SlotPeriodGroup.group(const [
              TimeSlotModel(
                id: 1,
                startTime: '07:00',
                bookedCount: 2,
                past: true,
              ),
              TimeSlotModel(id: 2, startTime: '07:30', bookedCount: 3),
              TimeSlotModel(id: 3, startTime: '08:00'),
            ]),
            selectedSlot: null,
            onSlotSelected: (slot) => picked = slot,
          ),
        ),
      );

      expect(find.text('3 đã đặt'), findsOneWidget);
      expect(find.textContaining('đã đặt'), findsOneWidget);

      await tester.tap(find.text('07:00'));
      await tester.pump();
      expect(picked, isNull);
      expect(form.control('timeSlot').value, isNull);

      await tester.tap(find.text('07:30'));
      await tester.pump();
      expect(picked?.id, 2);
    });

    testWidgets('required error once touched; empty day message', (
      tester,
    ) async {
      final form = FormGroup({
        'timeSlot': FormControl<String>(validators: [Validators.required]),
      });
      Widget selector() => ReactiveForm(
        formGroup: form,
        child: TimeSlotSelector(
          formControlName: 'timeSlot',
          groups: SlotPeriodGroup.group(const [
            TimeSlotModel(id: 1, startTime: '08:00'),
          ]),
          selectedSlot: null,
          onSlotSelected: (_) {},
        ),
      );
      await _pumpVi(tester, selector());
      expect(find.text('Vui lòng chọn khung giờ khám'), findsNothing);

      // On submit the screen marks the form touched and rebuilds (bloc state).
      form.markAllAsTouched();
      await _pumpVi(tester, KeyedSubtree(key: UniqueKey(), child: selector()));
      expect(find.text('Vui lòng chọn khung giờ khám'), findsOneWidget);

      await _pumpVi(
        tester,
        TimeSlotSelector(
          groups: const [],
          selectedSlot: null,
          onSlotSelected: (_) {},
        ),
      );
      expect(
        find.text('Không có khung giờ khám trống cho ngày này'),
        findsOneWidget,
      );
    });
  });

  group('AppointmentDisplayStatus', () {
    test('merges status with waitingStatus', () {
      String? label(String s, [String? w]) {
        final l10n = lookupBookingLocalizations(const Locale('vi'));
        return AppointmentDisplayStatus.of(
          AppointmentStatus.fromJson(s),
          WaitingStatus.fromJson(w),
        )?.label(l10n);
      }

      expect(label('CONFIRMED', 'MISSED'), 'Bị nhỡ');
      expect(label('WAITING_FOR_EXAM', 'MISSED'), 'Bị nhỡ');
      expect(label('WAITING_FOR_EXAM', 'WAITING'), 'Đã đến khám');
      expect(label('CONFIRMED'), 'Đã xác nhận');
      expect(label('BOOKED'), 'Chờ tiếp nhận');
      expect(label('ACCEPTED'), 'Đã tiếp nhận');
      expect(label('CANCELLED'), 'Đã huỷ');
      expect(label('BOOKED', 'CANCELLED'), 'Đã huỷ');
      expect(label('INITIATED'), isNull);
    });

    testWidgets('badges render; unknown status renders nothing', (
      tester,
    ) async {
      await _pumpVi(
        tester,
        Column(
          children: [
            AppointmentStatusBadge.of(
              AppointmentModel.fromJson({'id': 1, 'status': 'BOOKED'}),
            ),
            const AppointmentStatusBadge(status: AppointmentStatus.unknown),
            const StaffBookedBadge(),
          ],
        ),
      );
      expect(find.text('Chờ tiếp nhận'), findsOneWidget);
      expect(find.text('Đặt bởi CSKH'), findsOneWidget);
      expect(find.byType(AppStatusBadge), findsNWidgets(2));
    });
  });

  testWidgets('PatientInfoFields shows read-only name and phone', (
    tester,
  ) async {
    final form = FormGroup({
      'fullName': FormControl<String>(value: 'Nguyễn Văn A'),
      'phone': FormControl<String>(value: '0912345678'),
    });
    await _pumpVi(
      tester,
      ReactiveForm(formGroup: form, child: const PatientInfoFields()),
    );
    expect(find.text('Họ và tên *', findRichText: true), findsOneWidget);
    expect(find.text('Nguyễn Văn A'), findsOneWidget);
    expect(find.text('0912345678'), findsOneWidget);
    await tester.enterText(find.text('Nguyễn Văn A'), 'X');
    expect(form.control('fullName').value, 'Nguyễn Văn A');
  });
}
