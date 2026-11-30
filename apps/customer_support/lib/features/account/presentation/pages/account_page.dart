import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repositories/identity.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:utils/utils.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final user = context.select((SessionBloc<UserModel> b) => b.user);
    if (user == null) return const SizedBox.shrink();
    return AppBrandHeader(
      title: 'Tài khoản',
      centerTitle: true,
      child: ListView(
        padding: EdgeInsets.all(t.space.md),
        children: [
          Text(
            'Thông tin cá nhân',
            style: t.text.title.copyWith(color: t.color.textPrimary),
          ),
          SizedBox(height: t.space.sm),
          _InfoRow('Họ và tên', user.fullName),
          _InfoRow('Số điện thoại', PhoneFormatter.display(user.phone)),
          _InfoRow('Email', user.email),
          _InfoRow('Vai trò', user.role ?? ''),
          SizedBox(height: t.space.md),
          AppListTile(
            leadingIcon: Icons.logout,
            title: 'Đăng xuất',
            onTap: () => unawaited(_logout(context)),
          ),
        ],
      ),
    );
  }

  Future<void> _logout(BuildContext context) async {
    final session = context.read<SessionBloc<UserModel>>();
    final ok = await AppDialog.confirm(
      context,
      title: 'Đăng xuất',
      message: 'Bạn có chắc muốn đăng xuất?',
      confirmLabel: 'Đăng xuất',
      isDestructive: true,
    );
    if (ok ?? false) session.add(const SessionEvent.logoutRequested());
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final empty = value.isEmpty;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: t.space.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: t.text.bodySmall.copyWith(color: t.color.textSecondary),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              empty ? 'Chưa cập nhật' : value,
              textAlign: TextAlign.end,
              style: t.text.bodyEmphasis.copyWith(
                color: empty ? t.color.textSecondary : t.color.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
