import 'package:app_core/app_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

import '../features/notification/presentation/bloc/notification_bloc.dart';
import '../features/notification/presentation/widgets/notification_scope.dart';

/// Bottom tabs: Home, Appointments, Notifications, Account. One notification
/// bloc is shared between the tab and its unread badge via
/// [NotificationScope].
class MainShell extends StatelessWidget {
  const MainShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  static const int notificationTab = 2;

  @override
  Widget build(BuildContext context) {
    return NotificationScope(
      create: () => NotificationBloc(getIt(), getIt()),
      child: Builder(
        builder: (context) {
          final unread = context.select<NotificationBloc, int>(
            (b) => b.state.unreadCount,
          );
          return Scaffold(
            body: shell,
            bottomNavigationBar: AppBottomNav(
              currentIndex: shell.currentIndex,
              onTap: (i) {
                if (i == notificationTab) {
                  context.read<NotificationBloc>().add(
                    const NotificationLoadRequested(),
                  );
                }
                shell.goBranch(i, initialLocation: i == shell.currentIndex);
              },
              items: [
                AppNavItem(
                  label: 'Trang chủ',
                  iconBuilder: (context, color) =>
                      AppSvgIcon(AppSvgs.home, size: 22, color: color),
                ),
                AppNavItem(
                  label: 'Lịch hẹn',
                  iconBuilder: (context, color) =>
                      AppSvgIcon(AppSvgs.calendar, size: 22, color: color),
                ),
                AppNavItem(
                  label: 'Thông báo',
                  badgeCount: unread > 0 ? unread : null,
                  iconBuilder: (context, color) =>
                      AppSvgIcon(AppSvgs.notification, size: 22, color: color),
                ),
                AppNavItem(
                  label: 'Tài khoản',
                  iconBuilder: (context, color) =>
                      AppSvgIcon(AppSvgs.userSquare, size: 22, color: color),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
