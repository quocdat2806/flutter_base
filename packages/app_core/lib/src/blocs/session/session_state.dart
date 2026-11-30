part of 'session_bloc.dart';

@freezed
sealed class SessionState<U> with _$SessionState<U> {
  /// Before the first [AuthManager] status arrives.
  const factory SessionState.unknown() = SessionUnknown<U>;

  const factory SessionState.authenticated(U user) = SessionAuthenticated<U>;

  /// Signed out. [rejected]: the account just signed in is not served by
  /// this app (wrong role / no profile).
  const factory SessionState.unauthenticated({@Default(false) bool rejected}) =
      SessionUnauthenticated<U>;

  /// The session died without the user asking (refresh rejected): show a
  /// dialog and offer to sign in again.
  const factory SessionState.expired() = SessionExpired<U>;
}
