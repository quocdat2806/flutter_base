import 'package:app_core/app_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

import '../features/account/presentation/pages/account_page.dart';
import '../features/appointment/presentation/bloc/detail/cskh_appointment_detail_bloc.dart';
import '../features/appointment/presentation/bloc/filter_options/cskh_filter_options_bloc.dart';
import '../features/appointment/presentation/bloc/list/cskh_appointment_list_bloc.dart';
import '../features/appointment/presentation/bloc/reschedule/cskh_reschedule_bloc.dart';
import '../features/appointment/presentation/pages/cskh_appointment_detail_page.dart';
import '../features/appointment/presentation/pages/cskh_appointment_filter_page.dart';
import '../features/appointment/presentation/pages/cskh_appointment_list_page.dart';
import '../features/appointment/presentation/pages/cskh_appointment_reschedule_page.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/home/presentation/bloc/home_bloc.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/notification/presentation/pages/notification_page.dart';
import 'main_shell.dart';

part 'routes.g.dart';

/// Navigator above the tabs: routes with it as `$parentNavigatorKey` cover
/// the bottom bar.
final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Typed routes of this app (`go_router_builder` ⇒ `$appRoutes`). Navigate
/// with `const HomeRoute().go(context)`, `AppointmentDetailRoute(id: 1)
/// .push(context)`... never with path strings. Ids go in the path so every
/// screen opens from a link or a push; `$extra` only shows data sooner.

@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData with $LoginRoute {
  /// [from]: where to go back after sign-in (read by `sessionRedirect`).
  const LoginRoute({this.from});

  final String? from;

  @override
  Widget build(BuildContext context, GoRouterState state) => const LoginPage();
}

@TypedStatefulShellRoute<MainShellRoute>(
  branches: [
    TypedStatefulShellBranch<HomeBranch>(
      routes: [TypedGoRoute<HomeRoute>(path: '/home')],
    ),
    TypedStatefulShellBranch<AppointmentsBranch>(
      routes: [
        TypedGoRoute<AppointmentsRoute>(
          path: '/appointments',
          routes: [
            // Before ':id' so "filter" is not read as an id.
            TypedGoRoute<AppointmentFilterRoute>(path: 'filter'),
            TypedGoRoute<AppointmentRescheduleRoute>(path: ':id/reschedule'),
            TypedGoRoute<AppointmentDetailRoute>(path: ':id'),
          ],
        ),
      ],
    ),
    TypedStatefulShellBranch<NotificationsBranch>(
      routes: [TypedGoRoute<NotificationsRoute>(path: '/notifications')],
    ),
    TypedStatefulShellBranch<AccountBranch>(
      routes: [TypedGoRoute<AccountRoute>(path: '/account')],
    ),
  ],
)
class MainShellRoute extends StatefulShellRouteData {
  const MainShellRoute();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) => MainShell(shell: navigationShell);
}

class HomeBranch extends StatefulShellBranchData {
  const HomeBranch();
}

class AppointmentsBranch extends StatefulShellBranchData {
  const AppointmentsBranch();
}

class NotificationsBranch extends StatefulShellBranchData {
  const NotificationsBranch();
}

class AccountBranch extends StatefulShellBranchData {
  const AccountBranch();
}

class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) => HomeBloc(getIt()),
    child: const HomePage(),
  );
}

class AppointmentsRoute extends GoRouteData with $AppointmentsRoute {
  const AppointmentsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) =>
        CskhAppointmentListBloc(getIt(), getIt())
          ..add(const CskhAppointmentListEvent.started()),
    child: const CskhAppointmentListPage(),
  );
}

/// Pops a `CskhFilterResult` on "Apply". Without [$extra] (opened from a
/// link) it starts from an empty filter.
class AppointmentFilterRoute extends GoRouteData with $AppointmentFilterRoute {
  const AppointmentFilterRoute({this.$extra});

  final CskhFilterArgs? $extra;

  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) => CskhFilterOptionsBloc(getIt(), getIt()),
    child: CskhAppointmentFilterPage(args: $extra ?? const CskhFilterArgs()),
  );
}

class AppointmentRescheduleRoute extends GoRouteData
    with $AppointmentRescheduleRoute {
  /// [$extra]: the appointment, so the reschedule screen knows what to move.
  const AppointmentRescheduleRoute({required this.id, this.$extra});

  final int id;
  final AppointmentModel? $extra;

  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final item = $extra;
    if (item == null) {
      return const AppBrandHeader(
        title: 'Đổi lịch hẹn',
        child: AppEmptyState(title: 'Không tải được lịch hẹn'),
      );
    }
    return BlocProvider(
      create: (_) =>
          CskhRescheduleBloc(getIt(), getIt(), item)
            ..add(const CskhRescheduleEvent.started()),
      child: const CskhAppointmentReschedulePage(),
    );
  }
}

class AppointmentDetailRoute extends GoRouteData with $AppointmentDetailRoute {
  /// [$extra]: the list row, shown while the full record loads.
  const AppointmentDetailRoute({required this.id, this.$extra});

  final int id;
  final AppointmentModel? $extra;

  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) =>
        CskhAppointmentDetailBloc(getIt(), getIt(), id, initial: $extra)
          ..add(const CskhAppointmentDetailEvent.refreshRequested()),
    child: const CskhAppointmentDetailPage(),
  );
}

class NotificationsRoute extends GoRouteData with $NotificationsRoute {
  const NotificationsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const NotificationPage();
}

class AccountRoute extends GoRouteData with $AccountRoute {
  const AccountRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AccountPage();
}
