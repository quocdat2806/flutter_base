import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repositories/identity.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:utils/utils.dart';

/// Staff sign-in: phone + password only (accounts are provisioned, no
/// sign-up / forgot password in this app).
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final session = context.watch<SessionBloc<UserModel>>().state;
    final notice = switch (session) {
      SessionExpired() => 'Phiên đăng nhập hết hạn, vui lòng đăng nhập lại',
      SessionUnauthenticated(rejected: true) =>
        'Tài khoản không dùng được ứng dụng này',
      _ => null,
    };
    return BlocProvider(
      create: (_) => LoginBloc(getIt()),
      child: Scaffold(
        backgroundColor: t.color.interactivePrimary,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(t.space.md),
              child: BlocBuilder<LoginBloc, LoginState>(
                builder: (context, state) => AppLoginForm(
                  logo: Image.asset('assets/images/logo.png', height: 56),
                  title: 'Đăng nhập CSKH',
                  isSubmitting: state.isSubmitting,
                  errorText: state.error?.displayMessage ?? notice,
                  usernameValidator: Validators.vnPhone(),
                  passwordValidator: Validators.required(
                    message: 'Vui lòng nhập mật khẩu',
                  ),
                  onSubmit: (phone, password) => context.read<LoginBloc>().add(
                    LoginEvent.submitted(
                      PasswordCredentials(
                        username: PhoneFormatter.toLocal(phone),
                        password: password,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
