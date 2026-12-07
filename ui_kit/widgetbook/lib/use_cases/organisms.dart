import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:widgetbook/widgetbook.dart';

import 'helpers.dart';

final organismsFolder = WidgetbookFolder(
  name: 'Organisms',
  children: [
    component('AppBrandHeader', {
      'Playground': (context) {
        final k = context.knobs;
        return AppBrandHeader(
          title: k.string(label: 'Title', initialValue: 'Lịch hẹn'),
          subtitle: k.string(label: 'Subtitle', initialValue: 'Xin chào'),
          showBack: k.boolean(label: 'Back', initialValue: true),
          centerTitle: k.boolean(label: 'Center', initialValue: false),
          actions: [
            IconButton(
              tooltip: 'Thông báo',
              onPressed: () {},
              icon: Badge.count(
                count: k.int.slider(label: 'Unread', initialValue: 3, max: 120),
                child: const Icon(Icons.notifications_outlined),
              ),
            ),
          ],
          child: const Center(child: Text('Nội dung')),
        );
      },
    }),
    component('AppBottomNav', {
      'Default': (context) {
        return Stateful<int>(
          initial: 0,
          builder: (context, index, set) => Scaffold(
            body: Center(child: Text('Tab $index')),
            bottomNavigationBar: AppBottomNav(
              currentIndex: index,
              onTap: set,
              items: [
                AppNavItem(
                  label: 'Trang chủ',
                  iconBuilder: (context, color) => Icon(Icons.home, color: color),
                ),
                AppNavItem(
                  label: 'Lịch hẹn',
                  showDot: true,
                  iconBuilder: (context, color) => Icon(Icons.event, color: color),
                ),
                AppNavItem(
                  label: 'Tin nhắn',
                  badgeCount: 12,
                  iconBuilder: (context, color) =>
                      Icon(Icons.chat_bubble, color: color),
                ),
                AppNavItem(
                  label: 'Tài khoản',
                  iconBuilder: (context, color) => Icon(Icons.person, color: color),
                ),
              ],
            ),
          ),
        );
      },
    }),
    component('AppLoginForm', {
      'Playground': (context) {
        final k = context.knobs;
        return Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: AppLoginForm(
              isSubmitting: k.boolean(label: 'Submitting', initialValue: false),
              errorText: k.stringOrNull(label: 'Error', initialValue: null),
              logo: const FlutterLogo(size: 40),
              usernameValidator: (v) =>
                  (v ?? '').isEmpty ? 'Vui lòng nhập số điện thoại' : null,
              onSubmit: (_, _) {},
              belowPassword: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text('Quên mật khẩu?'),
                ),
              ),
            ),
          ),
        );
      },
    }),
  ],
);
