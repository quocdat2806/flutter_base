part of 'session_bloc.dart';

@freezed
sealed class SessionEvent with _$SessionEvent {
  /// Starts following [AuthManager.status]. Added by the bloc itself.
  const factory SessionEvent.started() = SessionStarted;

  const factory SessionEvent.logoutRequested() = SessionLogoutRequested;
}
