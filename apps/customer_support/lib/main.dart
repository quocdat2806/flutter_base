import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:booking_ui/booking_ui.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

import 'app/repo_module.dart';
import 'app/router.dart';

/// `flutter run --dart-define-from-file=env/dev.json` (or `--dart-define=API_BASE_URL=...`).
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
  List<DIModule> get appModules => const [CustomerSupportRepoModule()];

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
  late final _session = SessionBloc<UserModel>(getIt(), parseUser: UserModel.fromJson);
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
    // Wait for the first auth status before routing: while the session is
    // unknown the router would stay on its initial (protected) route and the
    // Home page would fire unauthenticated requests → 401 instead of going
    // to login.
    child: BlocBuilder<SessionBloc<UserModel>, SessionState<UserModel>>(
      buildWhen: (previous, current) =>
          (previous is SessionUnknown<UserModel>) != (current is SessionUnknown<UserModel>),
      builder: (context, state) => state is SessionUnknown<UserModel>
          ? const _Splash()
          : MaterialApp.router(
              title: 'Vietlife CSKHK',
              theme: AppTheme.light(),
              routerConfig: _router,
              // iOS custom password keyboard (see AppPasswordField).
              builder: (context, child) => GestureDetector(
                onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                child: InAppKeyboardHost(child: child),
              ),
              locale: const Locale('vi'),
              supportedLocales: const [Locale('vi'), Locale('en')],
              localizationsDelegates: const [...GlobalMaterialLocalizations.delegates, BookingLocalizations.delegate],
            ),
    ),
  );
}

/// Shown for the first frame(s) until [AuthManager] status is restored.
class _Splash extends StatelessWidget {
  const _Splash();

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Vietlife CSKH',
    theme: AppTheme.light(),
    home: const Scaffold(body: Center(child: CircularProgressIndicator())),
  );
}
