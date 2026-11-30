## 0.2.3

* `Decoders.paginated` reads `meta.hasMore` (`hasMoreKey`).

## 0.2.2

* Bugs are reported to `UnexpectedErrors` where they become a `Failure`:
  non-Dio errors in `guard`, Dart `Error`s in `DioExceptionType.unknown`,
  undecodable responses.

## 0.2.1

* `apiOptions(extra:)` for app interceptor switches, merged with the
  built-in ones.

## 0.2.0

* Security: `AuthInterceptor` only sends the token to the API's own origin.
* Cancelled requests throw `CancelledFailure` (new in `core`) instead of
  `UnknownFailure`.
* `guard` and decode errors keep the original stack trace.
* `RetryInterceptor` reads `errorCode` with the client's `ErrorBodyParser`.
* `upload` takes `query` and `options`; `download` takes `query` and `options`.
* `AppBootstrap.errorBodyParser` hook (app_core) to plug in a backend format.
* Logger redacts secrets inside list bodies and logs a retried error once.
* `Decoders` / `ResponseDecoder` moved to `src/decoders.dart` (same exports).
* Pure Dart: no Flutter SDK dependency.

## 0.1.0

* `ApiClient` on Dio: verbs, upload, download, `guard` for Retrofit; every
  error becomes a `core` `Failure`.
* Interceptors: offline guard, Bearer token + single refresh on 401, retry
  with backoff for idempotent requests, redacting logger.
* `ApiErrorMapper` + pluggable `ErrorBodyParser`; bytes / string bodies,
  `Retry-After`, non-retryable error codes.
* `Decoders` for object, list, envelope, paginated and empty bodies.
