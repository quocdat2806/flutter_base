import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:customer_support/features/appointment/data/cskh_appointment_filter.dart';
import 'package:customer_support/features/appointment/data/cskh_appointment_repository.dart';
import 'package:customer_support/features/notification/data/notification_repository.dart';
import 'package:customer_support/main.dart';
import 'package:customer_support/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repositories/repositories.dart';
import 'package:storage/storage.dart';

import 'fakes.dart';

class _Api implements AuthApi {
  @override
  Future<AuthTokens> login(LoginCredentials c) async => const AuthTokens(
    accessToken: 'a',
    refreshToken: 'r',
    user: {'id': 7, 'fullName': 'Nguyễn An', 'role': 'CSKH'},
  );

  @override
  Future<AuthTokens> refresh(String r) async =>
      throw const UnauthorizedFailure();

  @override
  Future<void> logout({String? refreshToken}) async {}
}

void main() {
  testWidgets('list → status tab → detail → filter', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    FlutterSecureStorage.setMockInitialValues({});
    final auth = AuthManager(
      api: _Api(),
      storage: SecureTokenStorage(SecureStorageService()),
    );
    await tester.runAsync(auth.restoreSession);
    await tester.runAsync(
      () => auth.login(const PasswordCredentials(username: 'u', password: 'p')),
    );
    final calls = Calls();
    getIt
      ..registerSingleton<AuthManager>(auth)
      ..registerSingleton<CskhAppointmentRepository>(FakeCskhRepo(calls))
      ..registerSingleton<FacilityRepository>(FakeFacilityRepo())
      ..registerSingleton<AppointmentRepository>(FakeAppointmentRepo())
      ..registerSingleton<NotificationRepository>(FakeNotificationRepo());
    addTearDown(getIt.reset);

    await tester.pumpWidget(const CustomerSupportApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lịch hẹn').last);
    await tester.pumpAndSettle();

    expect(find.text('Danh sách đặt lịch'), findsOneWidget);
    expect(find.text('LH10'), findsOneWidget);
    expect(find.text('Đang hỗ trợ: Lan'), findsNothing); // booked: not held
    expect(find.text('Tiếp nhận: Lan'), findsOneWidget);

    await tester.ensureVisible(find.text('Đã xác nhận'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Đã xác nhận'));
    await tester.pumpAndSettle();
    expect(calls.list.last.filter.status, AppointmentStatus.confirmed);

    await tester.tap(find.text('LH10'));
    await tester.pumpAndSettle();
    expect(find.text('Chi tiết lịch hẹn'), findsOneWidget);
    expect(find.text('full'), findsOneWidget); // full record's CSKH note
    expect(find.byKey(const Key('cskh-call-patient')), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('cskh-open-filter')));
    await tester.pumpAndSettle();
    expect(find.text('Bộ lọc'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Mới đặt trước'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Mới đặt trước'));
    await tester.pump();
    await tester.tap(find.byKey(const Key('filter-apply')));
    await tester.pumpAndSettle();

    expect(calls.list.last.filter.sort, CskhAppointmentSort.createdDesc);
    expect(calls.list.last.filter.status, AppointmentStatus.confirmed);
    expect(find.text('Sắp xếp: Mới đặt trước'), findsOneWidget);
  });

  testWidgets('deep link while signed out ⇒ login ⇒ that appointment', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    FlutterSecureStorage.setMockInitialValues({});
    final auth = AuthManager(
      api: _Api(),
      storage: SecureTokenStorage(SecureStorageService()),
    );
    await tester.runAsync(auth.restoreSession);
    final details = FakeAppointmentRepo();
    getIt
      ..registerSingleton<AuthManager>(auth)
      ..registerSingleton<CskhAppointmentRepository>(FakeCskhRepo(Calls()))
      ..registerSingleton<FacilityRepository>(FakeFacilityRepo())
      ..registerSingleton<AppointmentRepository>(details)
      ..registerSingleton<NotificationRepository>(FakeNotificationRepo());
    addTearDown(getIt.reset);

    await tester.pumpWidget(const CustomerSupportApp());
    await tester.pumpAndSettle();
    final router = GoRouter.of(tester.element(find.byType(LoginPage)));

    router.go('/appointments/42');
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    expect(
      router.routerDelegate.currentConfiguration.uri.toString(),
      '/login?from=%2Fappointments%2F42',
    );

    await tester.enterText(find.byType(EditableText).first, '0912345678');
    await tester.enterText(find.byType(EditableText).last, 'secret');
    await tester.tap(find.widgetWithText(FilledButton, 'Đăng nhập'));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();

    expect(find.text('Chi tiết lịch hẹn'), findsOneWidget);
    expect(details.requestedIds, [42]);

    router.go('/appointments/abc');
    await tester.pumpAndSettle();
    expect(find.text('Không tìm thấy trang'), findsOneWidget);
  });
}
