import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:customer_support/features/appointment/data/cskh_appointment_repository.dart';
import 'package:customer_support/features/notification/data/notification_repository.dart';
import 'package:customer_support/main.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repositories/repositories.dart';
import 'package:storage/storage.dart';

import '../appointment/fakes.dart';

class _Api implements AuthApi {
  @override
  Future<AuthTokens> login(LoginCredentials c) async =>
      throw const UnauthorizedFailure();

  @override
  Future<AuthTokens> refresh(String refreshToken) async =>
      throw const UnauthorizedFailure();

  @override
  Future<void> logout({String? refreshToken}) async {}
}

void main() {
  testWidgets('cold start without a session lands on login, no 401 calls', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({});
    final auth = AuthManager(
      api: _Api(),
      storage: SecureTokenStorage(SecureStorageService()),
    );
    await tester.runAsync(auth.restoreSession);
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

    // The login screen is shown…
    expect(find.text('Đăng nhập CSKH'), findsOneWidget);
    // …and no protected screen (Home, appointments, notifications) fired a
    // request while the session was unknown.
    expect(calls.list, isEmpty);
  });
}
