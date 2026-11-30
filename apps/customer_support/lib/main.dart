import 'package:app_core/app_core.dart';
import 'package:app_core/dev.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

/// `flutter run --dart-define=API_BASE_URL=https://<host>/v1/ [--dart-define=FLAVOR=dev]`
void main() => CustomerSupportBootstrap().run(AppConfig.fromEnvironment());

/// Staff accounts are provisioned: no sign-up, no terms of use, so no
/// account flows or consent gate here — only the shared login.
final class CustomerSupportBootstrap extends AppBootstrap {
  @override
  String get namespace => 'cskh';

  @override
  AuthEndpoints get authEndpoints => sharedAuthEndpoints;

  @override
  List<Interceptor> get extraInterceptors => const [FacilityCodeInterceptor()];

  @override
  void registerErrors() => registerDomainErrors();

  @override
  Widget get app => const CustomerSupportApp();
}

class CustomerSupportApp extends StatelessWidget {
  const CustomerSupportApp({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The backend only lets staff accounts sign in to this app.
    create: (_) =>
        SessionBloc<UserModel>(getIt(), parseUser: UserModel.fromJson),
    child: MaterialApp(
      title: 'Vietlife CSKH',
      // Light only, like the current production app.
      theme: AppTheme.light(),
      home: DevSessionGate<UserModel>(
        title: 'Vietlife CSKH',
        describe: (u) => [
          'Xin chào ${u.fullName}',
          'Vai trò: ${u.role ?? '-'}',
        ],
      ),
    ),
  );
}
