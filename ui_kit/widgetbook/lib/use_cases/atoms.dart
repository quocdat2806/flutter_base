import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:widgetbook/widgetbook.dart';

import 'helpers.dart';

final atomsFolder = WidgetbookFolder(
  name: 'Atoms',
  children: [
    component('AppButton', {
      'Playground': (context) {
        final k = context.knobs;
        final enabled = k.boolean(label: 'Enabled', initialValue: true);
        return Center(
          child: AppButton(
            label: k.string(label: 'Label', initialValue: 'Đặt lịch khám'),
            variant: k.object.dropdown(
              label: 'Variant',
              options: AppButtonVariant.values,
              labelBuilder: (v) => v.name,
            ),
            size: k.object.segmented(
              label: 'Size',
              options: AppButtonSize.values,
              initialOption: AppButtonSize.medium,
              labelBuilder: (v) => v.name,
            ),
            icon: k.boolean(label: 'Icon', initialValue: false)
                ? Icons.event
                : null,
            isLoading: k.boolean(label: 'Loading', initialValue: false),
            expanded: k.boolean(label: 'Expanded', initialValue: false),
            onPressed: enabled ? () => log('AppButton pressed') : null,
          ),
        );
      },
      'All variants': (context) => Showcase(
        children: [
          for (final v in AppButtonVariant.values)
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                AppButton(label: v.name, variant: v, onPressed: () {}),
                AppButton(
                  label: 'Icon',
                  variant: v,
                  icon: Icons.add,
                  onPressed: () {},
                ),
                AppButton(label: 'Disabled', variant: v, onPressed: null),
                AppButton(
                  label: 'Loading',
                  variant: v,
                  isLoading: true,
                  onPressed: () {},
                ),
              ],
            ),
        ],
      ),
    }),
    component('AppIconButton', {
      'All variants': (context) => Showcase(
        children: [
          Wrap(
            spacing: 12,
            children: [
              for (final v in AppIconButtonVariant.values)
                AppIconButton(
                  icon: Icons.favorite_border,
                  variant: v,
                  tooltip: v.name,
                  onPressed: () {},
                ),
            ],
          ),
          Text('Toggle', style: context.textTheme.titleSmall),
          Stateful<bool>(
            initial: false,
            builder: (context, selected, set) => Wrap(
              spacing: 12,
              children: [
                for (final v in AppIconButtonVariant.values)
                  AppIconButton(
                    icon: Icons.favorite_border,
                    selectedIcon: Icons.favorite,
                    selected: selected,
                    variant: v,
                    onPressed: () => set(!selected),
                  ),
              ],
            ),
          ),
        ],
      ),
    }),
    component('AppBadge', {
      'Notification badge': (context) {
        final count = context.knobs.intOrNull.slider(
          label: 'Count (null = dot)',
          initialValue: 5,
          min: 0,
          max: 150,
        );
        return Center(
          child: AppBadge(
            count: count,
            child: const Icon(Icons.notifications_outlined, size: 32),
          ),
        );
      },
      'Status badge': (context) => Showcase(
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in AppTone.values)
                AppStatusBadge(label: t.name, tone: t),
            ],
          ),
          const Wrap(
            spacing: 8,
            children: [
              AppStatusBadge(
                label: 'Đã xác nhận',
                tone: AppTone.success,
                icon: Icons.check,
              ),
              AppStatusBadge(
                label: 'Chờ thanh toán',
                tone: AppTone.warning,
                icon: Icons.schedule,
              ),
              AppStatusBadge(
                label: 'Đã huỷ',
                tone: AppTone.error,
                icon: Icons.close,
              ),
            ],
          ),
        ],
      ),
    }),
  ],
);
