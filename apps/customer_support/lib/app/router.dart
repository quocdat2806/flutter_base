import 'package:app_core/app_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

import 'routes.dart';

export 'routes.dart';

/// Which accounts may sign in to this app is decided by the backend, so the
/// only guard is the shared login gate.
GoRouter createRouter(SessionBloc<UserModel> session, Listenable refresh) =>
    GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: const HomeRoute().location,
      refreshListenable: refresh,
      debugLogDiagnostics: kDebugMode,
      redirect: (_, state) => sessionRedirect(
        session.state,
        state.uri,
        loginPath: const LoginRoute().location,
        homePath: const HomeRoute().location,
      ),
      routes: $appRoutes,
      // Unknown path or a bad parameter (e.g. `/appointments/abc`).
      errorBuilder: (_, _) => const AppBrandHeader(
        title: 'Không tìm thấy',
        child: AppEmptyState(
          icon: Icons.link_off,
          title: 'Không tìm thấy trang',
        ),
      ),
    );
