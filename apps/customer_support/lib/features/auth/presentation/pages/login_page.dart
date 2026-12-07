import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repositories/identity.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:utils/utils.dart';

/// Staff sign-in: phone + password only — no "forgot password", no "register"
/// (accounts are provisioned by an admin).
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionBloc<UserModel>>().state;
    final notice = switch (session) {
      SessionExpired() => 'Phiên đăng nhập hết hạn, vui lòng đăng nhập lại',
      SessionUnauthenticated(rejected: true) =>
        'Tài khoản không dùng được ứng dụng này',
      _ => null,
    };
    return BlocProvider(
      create: (_) => LoginBloc(getIt()),
      child: AppLoginScaffold(
        child: BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) => AppLoginForm(
            glass: true,
            logo: Image.asset(
              AppImages.logo,
              package: AppAssets.package,
              height: 56,
            ),
            title: 'Đăng nhập CSKH',
            isSubmitting: state.isSubmitting,
            errorText: state.error?.displayMessage ?? notice,
            usernameValidator: Validators.compose([
              Validators.required(message: InputMessages.phoneRequired),
              Validators.vnPhone(message: InputMessages.phoneInvalid),
            ]),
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
    );
  }
}
