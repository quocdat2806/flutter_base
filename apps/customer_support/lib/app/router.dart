import 'package:app_core/app_core.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:repositories/identity.dart';

import '../features/account/presentation/pages/account_page.dart';
import '../features/auth/presentation/pages/login_page.dart';
import 'coming_soon_page.dart';
import 'main_shell.dart';

abstract final class AppRoutes {
  static const login = '/login';
  static const home = '/home';
  static const appointments = '/appointments';
  static const notifications = '/notifications';
  static const account = '/account';
}

/// Signed out (or expired) ⇒ login; signed in ⇒ away from login. Which
/// accounts may sign in to this app is decided by the backend.
String? sessionRedirect(SessionState<UserModel> session, String location) {
  final atLogin = location == AppRoutes.login;
  return switch (session) {
    SessionUnknown() => null,
    SessionAuthenticated() => atLogin ? AppRoutes.home : null,
    SessionUnauthenticated() ||
    SessionExpired() => atLogin ? null : AppRoutes.login,
  };
}

GoRouter createRouter(SessionBloc<UserModel> session, Listenable refresh) =>
    GoRouter(
      initialLocation: AppRoutes.home,
      refreshListenable: refresh,
      redirect: (_, state) =>
          sessionRedirect(session.state, state.matchedLocation),
      routes: [
        GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginPage()),
        StatefulShellRoute.indexedStack(
          builder: (_, _, shell) => MainShell(shell: shell),
          branches: [
            _branch(AppRoutes.home, const ComingSoonPage(title: 'Trang chủ')),
            _branch(
              AppRoutes.appointments,
              const ComingSoonPage(title: 'Lịch hẹn'),
            ),
            _branch(
              AppRoutes.notifications,
              const ComingSoonPage(title: 'Thông báo'),
            ),
            _branch(AppRoutes.account, const AccountPage()),
          ],
        ),
      ],
    );

StatefulShellBranch _branch(String path, Widget page) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (_, _) => page)],
);
