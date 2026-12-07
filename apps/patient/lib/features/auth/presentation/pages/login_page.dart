import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:utils/utils.dart';

import '../../../profile/data/patient_user_model.dart';

/// Patient sign-in: same shared scaffold + form as the staff app, with the
/// "forgot password" and "register" links (the staff app has neither).
class PatientLoginPage extends StatelessWidget {
  const PatientLoginPage({
    super.key,
    this.onForgotPassword,
    this.onRegister,
  });

  final VoidCallback? onForgotPassword;
  final VoidCallback? onRegister;

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionBloc<PatientUserModel>>().state;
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
            title: 'Đăng nhập',
            isSubmitting: state.isSubmitting,
            errorText: state.error?.displayMessage ?? notice,
            usernameValidator: Validators.compose([
              Validators.required(message: InputMessages.phoneRequired),
              Validators.vnPhone(message: InputMessages.phoneInvalid),
            ]),
            passwordValidator: Validators.compose([
              Validators.required(message: 'Vui lòng nhập mật khẩu'),
              Validators.minLength(8),
            ]),
            belowPassword: Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: onForgotPassword,
                child: const Text('Quên mật khẩu?'),
              ),
            ),
            footer: Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text('Chưa có tài khoản? '),
                TextButton(
                  onPressed: onRegister,
                  child: const Text('Đăng ký'),
                ),
              ],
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
