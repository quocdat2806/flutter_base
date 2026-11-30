import 'package:auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/session/session_bloc.dart';
import '../di/di.dart';

/// TEMPORARY (migration phase 1): bare login / home to check that sign-in,
/// role filtering and logout work against the real backend. Replace with
/// each app's real router and screens in phases 3–4.
class DevSessionGate<U> extends StatelessWidget {
  const DevSessionGate({
    required this.title,
    required this.describe,
    super.key,
  });

  final String title;

  /// Lines shown on the temporary home screen for the signed-in user.
  final List<String> Function(U user) describe;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<SessionBloc<U>, SessionState<U>>(
        builder: (context, state) => switch (state) {
          SessionUnknown<U>() => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
          SessionAuthenticated<U>(:final user) => _DevHome<U>(
            title,
            describe(user),
          ),
          SessionUnauthenticated<U>(:final rejected) => _DevLogin(
            title,
            rejected: rejected,
          ),
          SessionExpired<U>() => _DevLogin(title, expired: true),
        },
      );
}

class _DevLogin extends StatefulWidget {
  const _DevLogin(this.title, {this.expired = false, this.rejected = false});

  final String title;
  final bool expired;
  final bool rejected;

  @override
  State<_DevLogin> createState() => _DevLoginState();
}

class _DevLoginState extends State<_DevLogin> {
  final _phone = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final result = await getIt<AuthManager>().login(
      PasswordCredentials(
        username: _phone.text.trim(),
        password: _password.text,
      ),
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = result.getLeft().toNullable()?.displayMessage;
    });
  }

  @override
  Widget build(BuildContext context) {
    final notice =
        _error ??
        (widget.rejected
            ? 'Tài khoản không dùng được ứng dụng này'
            : widget.expired
            ? 'Phiên đăng nhập hết hạn, vui lòng đăng nhập lại'
            : null);
    return Scaffold(
      appBar: AppBar(title: Text('${widget.title} – đăng nhập (tạm)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Số điện thoại'),
          ),
          TextField(
            controller: _password,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Mật khẩu'),
          ),
          if (notice != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                notice,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: Text(_busy ? 'Đang đăng nhập…' : 'Đăng nhập'),
          ),
        ],
      ),
    );
  }
}

class _DevHome<U> extends StatelessWidget {
  const _DevHome(this.title, this.lines);

  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final line in lines) Text(line),
        const SizedBox(height: 16),
        OutlinedButton(
          onPressed: () => context.read<SessionBloc<U>>().add(
            const SessionEvent.logoutRequested(),
          ),
          child: const Text('Đăng xuất'),
        ),
      ],
    ),
  );
}
