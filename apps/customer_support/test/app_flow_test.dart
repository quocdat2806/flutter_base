import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:customer_support/features/appointment/data/cskh_appointment_repository.dart';
import 'package:customer_support/features/notification/data/notification_repository.dart';
import 'package:customer_support/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repositories/repositories.dart';
import 'package:storage/storage.dart';

import 'features/appointment/fakes.dart';

class _Api implements AuthApi {
  LoginCredentials? last;

  @override
  Future<AuthTokens> login(LoginCredentials c) async {
    last = c;
    return const AuthTokens(
      accessToken: 'a',
      refreshToken: 'r',
      user: {'id': 7, 'fullName': 'Nguyễn An', 'role': 'CSKH'},
    );
  }

  @override
  Future<AuthTokens> refresh(String refreshToken) async =>
      throw const UnauthorizedFailure();

  @override
  Future<void> logout({String? refreshToken}) async {}
}

void main() {
  testWidgets('login → tabs → logout', (tester) async {
    FlutterSecureStorage.setMockInitialValues({});
    final api = _Api();
    final auth = AuthManager(
      api: api,
      storage: SecureTokenStorage(SecureStorageService()),
    );
    await tester.runAsync(auth.restoreSession);
    getIt.registerSingleton<AuthManager>(auth);
    getIt.registerSingleton<NotificationRepository>(FakeNotificationRepo());
    getIt.registerSingleton<AppointmentRepository>(FakeAppointmentRepo());
    getIt.registerSingleton<CskhAppointmentRepository>(FakeCskhRepo(Calls()));
    addTearDown(getIt.reset);

    await tester.pumpWidget(const CustomerSupportApp());
    await tester.pumpAndSettle();
    expect(find.text('Đăng nhập CSKH'), findsOneWidget);

    final fields = find.byType(EditableText);
    await tester.enterText(fields.first, '0912 345 678');
    await tester.enterText(fields.last, 'secret');
    await tester.tap(find.widgetWithText(FilledButton, 'Đăng nhập'));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();

    expect((api.last! as PasswordCredentials).username, '0912345678');
    expect(find.text('Tổng quan'), findsOneWidget);

    await tester.tap(find.text('Tài khoản').last);
    await tester.pumpAndSettle();
    expect(find.text('Nguyễn An'), findsOneWidget);

    await tester.tap(find.text('Đăng xuất').first);
    await tester.pumpAndSettle();
    await tester.tap(
      find
          .descendant(
            of: find.byType(AlertDialog),
            matching: find.text('Đăng xuất'),
          )
          .last,
    );
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(find.text('Đăng nhập CSKH'), findsOneWidget);
  });
}
