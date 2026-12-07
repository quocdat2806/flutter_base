import 'package:app_core/app_core.dart';
import 'package:app_core/dev.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repositories/repositories.dart';

import 'features/auth/data/patient_error_codes.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/consent/consent_required_interceptor.dart';
import 'features/profile/data/patient_user_model.dart';
import 'package:ui_kit/ui_kit.dart';

/// `flutter run --dart-define-from-file=env/dev.json` (or `--dart-define=API_BASE_URL=...`).
void main() => PatientBootstrap().run(AppConfig.fromEnvironment());

final class PatientBootstrap extends AppBootstrap {
  @override
  String get namespace => 'patient';

  @override
  AuthEndpoints get authEndpoints => sharedAuthEndpoints;

  @override
  List<Interceptor> get extraInterceptors => [
    const FacilityCodeInterceptor(),
    // TODO(phase 4): navigate to the consent screen.
    ConsentRequiredInterceptor(
      onConsentRequired: () => log.w('[consent] required'),
    ),
  ];

  @override
  void registerErrors() {
    registerDomainErrors();
    registerPatientErrors();
  }

  @override
  Widget get app => const PatientApp();
}

class PatientApp extends StatelessWidget {
  const PatientApp({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The backend only lets patient accounts sign in to this app.
    create: (_) => SessionBloc<PatientUserModel>(
      getIt(),
      parseUser: PatientUserModel.fromJson,
    ),
    child: MaterialApp(
      title: 'Vietlife',
      // Light only, like the current production app.
      theme: AppTheme.light(),
      // iOS custom password keyboard (see AppPasswordField).
      builder: (context, child) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: InAppKeyboardHost(child: child),
      ),
      home: const _PatientGate(),
    ),
  );
}

/// Signed out ⇒ the shared login page; signed in ⇒ the temporary dev home
/// (until the real patient router/home exist).
class _PatientGate extends StatelessWidget {
  const _PatientGate();

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<SessionBloc<PatientUserModel>, SessionState<PatientUserModel>>(
        builder: (context, state) => switch (state) {
          SessionUnknown<PatientUserModel>() => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
          SessionAuthenticated<PatientUserModel>() =>
            DevSessionGate<PatientUserModel>(
              title: 'Vietlife',
              describe: (u) => ['Xin chào ${u.fullName}', 'SĐT: ${u.phone}'],
            ),
          _ => const PatientLoginPage(),
        },
      );
}
