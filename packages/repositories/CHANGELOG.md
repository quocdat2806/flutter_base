## 0.2.2

* `UserModel.id` / `AppUser.id` are `String?`, normalised from a number or a
  string.

## 0.2.1

* `safeCall` reports only non-`Failure` errors; `ParseFailure`s are reported
  by `ApiClient` where they are created (no double report).

## 0.2.0

* `safeCall` reports bugs (non-`Failure` errors, `ParseFailure`) with their
  stack trace to `UnexpectedErrors` instead of hiding them.
* `UserModel.id` / `AppUser.id` are `dynamic`; `dob` / `createdAt` are
  `DateTime?` via `LenientDateTimeConverter` (ISO, `dd/MM/yyyy`, epoch ms;
  unparsable ⇒ `null`).
* `FacilityCodeInterceptor` is `final`; `extra()` returns
  `Map<String, Object?>` for `apiOptions(extra: ...)`.
* Pure Dart (no Flutter SDK, no `storage`); comments in English, no
  references to an external contract's section numbers.
* Tests for domain error registration and helpers.

## 0.1.0

* One library per domain: `identity`, `facility`, `appointment`, `billing`.
* `identity`: `AppUser` interface, `UserModel` (common fields),
  `sharedAuthEndpoints`, `IdentityErrorCodes`.
* `facility`: `FacilityCodeInterceptor` (per-request `X-Facility-Code`),
  `FacilityErrorCodes`.
* `appointment`, `billing`: error codes with messages and retry flags.
* `RepositoryMixin.safeCall` → `AsyncResult`; `registerDomainErrors()`.
