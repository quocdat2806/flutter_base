import '../blocs/session/session_bloc.dart';

/// Login gate shared by every app's `GoRouter.redirect`; app-specific guards
/// (consent, roles) run after it when it returns `null`.
///
/// - Signed out / expired on a non-public path ⇒ [loginPath]`?from=<uri>`.
/// - Signed in on [loginPath] ⇒ back to `from`, else [homePath].
/// - Session not known yet ⇒ stay.
///
/// `from` is only followed when it is an in-app path, so a crafted link
/// cannot send the user to another site after sign-in.
String? sessionRedirect<U>(
  SessionState<U> session,
  Uri uri, {
  required String loginPath,
  required String homePath,
  Set<String> publicPaths = const {},
}) {
  final atLogin = uri.path == loginPath;
  return switch (session) {
    SessionUnknown() => null,
    SessionAuthenticated() when atLogin => _safeFrom(
      uri.queryParameters['from'],
      loginPath,
      homePath,
    ),
    SessionAuthenticated() => null,
    SessionUnauthenticated() ||
    SessionExpired() when atLogin || publicPaths.contains(uri.path) => null,
    SessionUnauthenticated() || SessionExpired() => Uri(
      path: loginPath,
      queryParameters: uri.path == homePath ? null : {'from': uri.toString()},
    ).toString(),
  };
}

String _safeFrom(String? from, String loginPath, String homePath) {
  final target = from == null ? null : Uri.tryParse(from);
  final inApp =
      target != null &&
      !target.hasScheme &&
      !target.hasAuthority &&
      target.path.startsWith('/') &&
      !target.path.startsWith('//') &&
      target.path != loginPath;
  return inApp ? from! : homePath;
}
