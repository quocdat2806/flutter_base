import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

/// Bottom tabs: Home, Appointments, Notifications, Account.
class MainShell extends StatelessWidget {
  const MainShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: shell,
    bottomNavigationBar: AppBottomNav(
      currentIndex: shell.currentIndex,
      // Tapping the current tab goes back to its root.
      onTap: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
      items: const [
        AppNavItem(
          icon: Icons.home_outlined,
          selectedIcon: Icons.home,
          label: 'Trang chủ',
        ),
        AppNavItem(
          icon: Icons.event_outlined,
          selectedIcon: Icons.event,
          label: 'Lịch hẹn',
        ),
        AppNavItem(
          icon: Icons.notifications_outlined,
          selectedIcon: Icons.notifications,
          label: 'Thông báo',
        ),
        AppNavItem(
          icon: Icons.account_circle_outlined,
          selectedIcon: Icons.account_circle,
          label: 'Tài khoản',
        ),
      ],
    ),
  );
}
