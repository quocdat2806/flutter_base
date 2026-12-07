import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const signedIn = SessionState<String>.authenticated('u');
  const signedOut = SessionState<String>.unauthenticated();
  String? go(SessionState<String> s, String location) => sessionRedirect(
    s,
    Uri.parse(location),
    loginPath: '/login',
    homePath: '/home',
    publicPaths: const {'/about'},
  );

  test('signed out: protected ⇒ login with from; public / login stay', () {
    expect(
      go(signedOut, '/appointments/42?tab=1'),
      '/login?from=%2Fappointments%2F42%3Ftab%3D1',
    );
    expect(
      go(const SessionState.expired(), '/account'),
      '/login?from=%2Faccount',
    );
    expect(go(signedOut, '/home'), '/login');
    expect(go(signedOut, '/about'), isNull);
    expect(go(signedOut, '/login?from=/x'), isNull);
  });

  test('signed in at login ⇒ back to from, else home', () {
    expect(
      go(signedIn, '/login?from=/appointments/42?tab=1'),
      '/appointments/42?tab=1',
    );
    expect(go(signedIn, '/login'), '/home');
    expect(go(signedIn, '/appointments/42'), isNull);
  });

  test('from outside the app or back to login ⇒ home', () {
    for (final from in [
      'https://evil.com/x',
      '//evil.com/x',
      'evil.com',
      '/login',
      '',
    ]) {
      expect(
        go(
          signedIn,
          Uri(path: '/login', queryParameters: {'from': from}).toString(),
        ),
        '/home',
        reason: from,
      );
    }
  });

  test('unknown session ⇒ stay', () {
    expect(go(const SessionState.unknown(), '/account'), isNull);
  });
}
