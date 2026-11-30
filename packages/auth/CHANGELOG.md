## 0.2.1

* `AuthManager` reports non-`Failure` errors (bugs) to `UnexpectedErrors`
  with their stack trace instead of hiding them in `UnknownFailure`.

## 0.2.0

* Login persists tokens before the session starts: a secure-storage failure
  returns `Left` instead of leaving a half signed-in state.
* Refresh token expiry (`refreshExpiresIn` / `refreshExpiresAt`, Keycloak
  `refresh_expires_in`): an expired session is signed out at restore.
  Relative expiries win over absolute ones (device clock skew).
* `AuthApi` no longer requires OTP: `OtpAuthApi` adds `requestOtp`;
  `AuthManager.requestOtp` returns `BusinessFailure` when unsupported.
* Credentials are data only; `RestAuthApi` builds every body from
  `AuthEndpoints` keys (`passwordKey`, `phoneKey`, `otpKey`, `requestIdKey`,
  `refreshTokenKey`). `copyWith` covers every field.
* A refresh finishing during logout no longer re-emits `Authenticated`.
* `status` subscribes synchronously (no change lost right after `listen`).
* Pure Dart: no Flutter SDK or `storage` runtime dependency.

## 0.1.0

* `AuthManager`: restore, password / OTP login, single-flight refresh,
  logout, `status` stream; implements `AuthTokenProvider`.
* `RestAuthApi` + `AuthEndpoints` (envelope, nested tokens / user, login
  extras); `SecureTokenStorage`.
