# auth

The user session for every app: sign in (password / OTP), keep tokens in
secure storage, refresh them, sign out, and tell the app when the session
changes. Pure Dart; knows nothing about Flutter, a specific backend or the
user model.

```
           AuthApi (port)                    TokenStorage (port)
   RestAuthApi ─ backend auth/* ◄──┐    ┌──► SecureTokenStorage ─ SecureStorage (core)
                                   │    │
                             ┌─────┴────┴─────┐
 ApiClient ── token? ───────►│  AuthManager   │──► status: Stream<AuthStatus>
 (AuthTokenProvider port)    │                │     (SessionBloc, router)
 401 ── refreshToken() ─────►│                │──► user: JsonMap? (profile JSON)
                             └────────────────┘
```

- `AuthManager` depends only on the two ports, so a backend change (another
  endpoint, SSO, PIN) is a new `AuthApi`, never a change here.
- It implements `AuthTokenProvider` from `api_client`: `api_client` does not
  know this package exists.

## Layout

```
lib/src/
  auth_manager.dart        AuthManager: restore, login, refresh, logout, status
  data/auth_api.dart       AuthApi, OtpAuthApi, AuthEndpoints, RestAuthApi
  data/token_storage.dart  TokenStorage, SecureTokenStorage
  models/auth_status.dart  AuthUnknown / Authenticated / Unauthenticated(reason)
  models/auth_tokens.dart  AuthTokens (access, refresh, expiries, user JSON)
  models/credentials.dart  PasswordCredentials, OtpCredentials, OtpChallenge
```

## With AppBootstrap (normal case)

`app_core` builds `AuthManager` (`AuthModule`), plugs it into `ApiClient`,
and calls `restoreSession()` before the first frame. An app only describes
its backend:

```dart
final class PatientBootstrap extends AppBootstrap {
  // Paths and response shape of the backend's auth/* endpoints.
  @override
  AuthEndpoints get authEndpoints => sharedAuthEndpoints;
}

final class CustomerSupportBootstrap extends AppBootstrap {
  // Same backend; tell it which app is signing in so it can refuse
  // accounts of another app (Keycloak client per app).
  @override
  AuthEndpoints get authEndpoints =>
      sharedAuthEndpoints.copyWith(loginExtras: {'type': 'STAFF'});
}
```

A completely different login (SSO, badge, PIN) is a new `AuthApi`:

```dart
@override
AuthApi createAuthApi(ApiClient api) => BadgeAuthApi(api);
```

The UI never reads tokens. It uses `SessionBloc<U>` (session + user) and
`LoginBloc` (login form) from `app_core`.

## Signing in and out

```dart
final auth = getIt<AuthManager>();

final r = await auth.login(
  const PasswordCredentials(username: '0912345678', password: '***'),
);
r.match((f) => showError(f.displayMessage), (_) {});   // success: status → Authenticated

// OTP (only if the AuthApi is an OtpAuthApi; otherwise Left(BusinessFailure))
final challenge = await auth.requestOtp('0912345678');
await auth.login(OtpCredentials(phone: '0912345678', otp: code, requestId: id));

// Tokens obtained elsewhere (sign-up, deep link)
await auth.signInWithTokens(tokens);

await auth.logout();   // server revoke (best effort, 5 s max) + local wipe
```

All methods return `AsyncResult` (`Either<Failure, T>`); nothing throws. A
non-`Failure` error (a bug) becomes `UnknownFailure` and is reported to
`UnexpectedErrors` with its stack trace.

## Status

```dart
auth.status.listen((s) => switch (s) {
  AuthUnknown() => ...,                                    // before restore
  Authenticated() => ...,
  Unauthenticated(reason: SignedOutReason.sessionExpired) => ..., // show dialog
  Unauthenticated() => ...,                                // initial / user logout
});
```

`status` emits the current value on listen, then every change.
`currentStatus`, `isAuthenticated` and `user` (profile JSON returned with
the tokens) are synchronous.

## Backend shape: `AuthEndpoints`

| Field | Default | Meaning |
|---|---|---|
| `loginPassword`, `loginOtp`, `requestOtp`, `refresh`, `logout` | `/auth/...` | paths |
| `envelopeKey` | none | response wrapped as `{"data": {...}}` |
| `tokensKey` | none | tokens nested, e.g. `data.auth` |
| `userKey` | none | profile next to the tokens, e.g. `data.user` |
| `usernameKey`, `passwordKey` | `username`, `password` | password login body |
| `phoneKey`, `otpKey`, `requestIdKey` | `phone`, `otp`, `requestId` | OTP bodies |
| `refreshTokenKey` | `refreshToken` | refresh / logout body |
| `loginExtras` | `{}` | merged into every login body, e.g. `{'type': 'STAFF'}` |

`copyWith` covers every field. Token JSON accepts camelCase or snake_case:
`accessToken`, `refreshToken`, `tokenType`, `expiresIn` / `expiresAt`,
`refreshExpiresIn` / `refreshExpiresAt`, `user`.

## How the session behaves

**Restore (startup).** Reads the tokens, no network call.
- No tokens → `Unauthenticated(initial)`.
- Access token expired **and** refresh token missing or past
  `refreshExpiresAt` → `Unauthenticated(sessionExpired)` at once (no home
  screen that fails on the first call).
- Otherwise → `Authenticated`; an expired access token is refreshed on the
  first request.

**Refresh.**
- Proactive: a token expiring within `refreshLeeway` (30 s) is refreshed
  before the request.
- On 401 (`AuthInterceptor`): one refresh, then the request is replayed.
- Single-flight: parallel callers share one refresh call.
- Signed out only when the server **rejects** the refresh token (401, 400,
  403, validation error). Offline, timeout or 5xx keep the session: a flaky
  network never logs the user out.
- A refresh that finishes while logging out is dropped.
- Access-only rotation keeps the old refresh token and its expiry.

**Expiry and clocks.** `expiresIn` / `refreshExpiresIn` (relative) win over
`expiresAt` / `refreshExpiresAt` (absolute), so a wrong device clock does not
break refresh timing. Keycloak's `refresh_expires_in: 0` (offline token)
means no expiry.

**Persistence.** Login saves the tokens **before** the session starts: if
secure storage fails, `login` returns `Left` and nothing changes. After a
refresh the new tokens stay in memory even if saving fails (the server
already rotated them); the next launch then asks to sign in.

**Sign out.** `logout()` revokes server-side (best effort, `logoutTimeout`)
and always wipes locally. `onSessionExpired()` (called by `ApiClient` after
a rejected refresh) is idempotent. `app_core`'s `SessionCacheGuard` wipes
the user's cached data on either.

## Security

- Tokens live only in `SecureStorage` (Keychain / Keystore); `SecureTokenStorage`
  does not accept plain prefs. Corrupt data reads as signed out.
- `AuthTokens.toString()` never prints token values.
- Login, OTP and refresh calls are sent with `requiresAuth: false`, so a
  refresh never triggers another refresh. Logout carries the access token.

## Testing

Use a real `AuthManager` with a fake `AuthApi` (or `OtpAuthApi`) and the
mocked secure storage:

```dart
setUp(() => FlutterSecureStorage.setMockInitialValues({}));

final auth = AuthManager(
  api: FakeAuthApi(),
  storage: SecureTokenStorage(SecureStorageService()),
);
await auth.restoreSession();
expect((await auth.login(creds)).isRight(), isTrue);
```

`RestAuthApi` is tested against `ApiClient` with a fake `HttpClientAdapter`
(see `test/auth_test.dart`).

```bash
cd packages/auth && fvm flutter test
```
