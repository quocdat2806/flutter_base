import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:widgetbook/widgetbook.dart';

import 'helpers.dart';

final moleculesFolder = WidgetbookFolder(
  name: 'Molecules',
  children: [
    component('AppPickerField', {
      'Paged': (context) {
        final k = context.knobs;
        return Stateful<String?>(
          initial: null,
          builder: (context, value, set) => Padding(
            padding: const EdgeInsets.all(16),
            child: AppPickerField<String>(
              label: 'Chuyên khoa',
              prefixIcon: Icons.medical_services_outlined,
              searchable: k.boolean(label: 'Searchable', initialValue: true),
              isLoading: k.boolean(label: 'Loading', initialValue: false),
              hasMore: k.boolean(label: 'Has more', initialValue: true),
              errorText: k.stringOrNull(label: 'Error', initialValue: null),
              items: [for (var i = 1; i <= 30; i++) 'Chuyên khoa $i'],
              itemTitle: (s) => s,
              value: value,
              onChanged: set,
              onLoadMore: () {},
            ),
          ),
        );
      },
    }),
    component('AppListTile', {
      'Variants': (context) => Material(
        color: context.colors.surface,
        child: ListView(
          children: [
            AppListTile(
              title: 'Hồ sơ cá nhân',
              leadingIcon: Icons.person_outline,
              showChevron: true,
              onTap: () {},
            ),
            AppListTile(
              title: 'BS. Lê Minh',
              subtitle: 'Tim mạch · 10 năm kinh nghiệm',
              leading: const Icon(Icons.person),
              trailing: const AppStatusBadge(
                label: 'Online',
                tone: AppTone.success,
              ),
              onTap: () {},
            ),
            AppListTile(
              title: 'Đã chọn',
              leadingIcon: Icons.check_circle_outline,
              selected: true,
              onTap: () {},
            ),
            const AppListTile(
              title: 'Disabled',
              leadingIcon: Icons.block,
              enabled: false,
            ),
          ],
        ),
      ),
    }),
    component('AppEmptyState', {
      'Playground': (context) {
        final k = context.knobs;
        return Material(
          color: context.colors.surface,
          child: AppEmptyState(
            title: k.string(label: 'Title', initialValue: 'Chưa có lịch hẹn'),
            message: k.stringOrNull(
              label: 'Message',
              initialValue: 'Đặt lịch khám để bắt đầu theo dõi sức khoẻ.',
            ),
            icon: Icons.event_busy_outlined,
            actionLabel: k.stringOrNull(
              label: 'Action',
              initialValue: 'Đặt lịch ngay',
            ),
            onAction: () => log('empty action'),
          ),
        );
      },
    }),
    component('AppDialog', {
      'Triggers': (context) => Showcase(
        children: [
          Builder(
            builder: (context) => Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                AppButton.tonal(
                  label: 'Confirm',
                  onPressed: () async => log(
                    'confirm: ${await AppDialog.confirm(context, title: 'Huỷ lịch hẹn?', message: 'Bạn sẽ không thể khôi phục lịch hẹn sau khi huỷ.', icon: Icons.event_busy, confirmLabel: 'Huỷ lịch', cancelLabel: 'Giữ lại', isDestructive: true)}',
                  ),
                ),
                AppButton.tonal(
                  label: 'Alert',
                  onPressed: () => AppDialog.alert(
                    context,
                    title: 'Đặt lịch thành công',
                    message: 'Chúng tôi sẽ nhắc bạn trước 1 giờ.',
                    icon: Icons.check_circle_outline,
                  ),
                ),
                AppButton.tonal(
                  label: 'Custom',
                  onPressed: () => AppDialog.custom<void>(
                    context,
                    title: 'Ghi chú',
                    content: const Text('Nội dung ghi chú'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Lưu'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    }),
    component('AppSnackbar', {
      'Tones': (context) => Showcase(
        children: [
          Builder(
            builder: (context) => Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final t in AppTone.values)
                  AppButton.outlined(
                    label: t.name,
                    onPressed: () => AppSnackbar.show(
                      context,
                      'Thông báo ${t.name}',
                      tone: t,
                      actionLabel: 'Hoàn tác',
                      onAction: () {},
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    }),
  ],
);
