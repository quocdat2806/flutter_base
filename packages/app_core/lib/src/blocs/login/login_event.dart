part of 'login_bloc.dart';

@freezed
sealed class LoginEvent with _$LoginEvent {
  const factory LoginEvent.submitted(LoginCredentials credentials) =
      LoginSubmitted;
}
