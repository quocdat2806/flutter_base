import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

import 'app/router.dart';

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

class CustomerSupportApp extends StatefulWidget {
  const CustomerSupportApp({super.key});

  @override
  State<CustomerSupportApp> createState() => _CustomerSupportAppState();
}

class _CustomerSupportAppState extends State<CustomerSupportApp> {
  // The backend only lets staff accounts sign in to this app.
  late final _session = SessionBloc<UserModel>(
    getIt(),
    parseUser: UserModel.fromJson,
  );
  late final _refresh = StreamListenable(_session.stream);
  late final _router = createRouter(_session, _refresh);

  @override
  void dispose() {
    _router.dispose();
    _refresh.dispose();
    unawaited(_session.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    value: _session,
    child: MaterialApp.router(
      title: 'Vietlife CSKH',
      // Light only, like the current production app.
      theme: AppTheme.light(),
      routerConfig: _router,
      locale: const Locale('vi'),
      supportedLocales: const [Locale('vi'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
    ),
  );
}
