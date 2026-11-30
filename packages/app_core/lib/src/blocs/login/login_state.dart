part of 'login_bloc.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    /// A login request is in flight.
    @Default(false) bool isSubmitting,

    /// Why the last attempt failed; cleared on the next one.
    Failure? error,
  }) = _LoginState;
}
