import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_bloc.freezed.dart';
part 'login_event.dart';
part 'login_state.dart';

/// State of a login form: submitting and the last error.
///
/// The session itself is not here: on success [AuthManager] emits
/// `Authenticated` and `SessionBloc` takes over. Create it on the login
/// screen, `BlocProvider(create: (_) => LoginBloc(getIt()))`.
final class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc(this._auth) : super(const LoginState()) {
    on<LoginSubmitted>(_onSubmitted);
  }

  final AuthManager _auth;

  Future<void> _onSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    if (state.isSubmitting) return;
    emit(const LoginState(isSubmitting: true));
    final result = await _auth.login(event.credentials);
    emit(LoginState(error: result.getLeft().toNullable()));
  }
}
