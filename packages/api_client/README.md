# api_client

The one HTTP client of every app. Built on Dio. It adds token refresh,
retry, an offline check and logging, and turns **every** error into a `core`
`Failure`, so repositories and blocs never see a `DioException`.

```
request ─► NetworkGuard ─► Auth ─► Retry ─► app interceptors ─► Logging ─► server
             offline?       Bearer   502/503/504   (tenant header,   debug only,
             fail fast      + refresh timeouts     consent gate...)  redacted
                            on 401
                         │
any error ──► ApiErrorMapper ──► Failure (Network, Timeout, Unauthorized,
                                          Validation, Server, Parse, Cancelled, Unknown)
```

Pure Dart (depends on `core` and `dio`). The package knows nothing about the backend, the token store or the device:
the token source (`AuthTokenProvider`), the offline check (`isOnline`) and
the error body format (`ErrorBodyParser`) are all passed in.

## Layout

```
lib/
  api_client.dart                       public API (+ re-exports CancelToken, FormData, MultipartFile, Options, ProgressCallback)
  src/api_client.dart                   ApiClient, ApiClientConfig
  src/decoders.dart                     ResponseDecoder, Decoders
  src/api_options.dart                  apiOptions(), ApiExtra keys (per-request switches)
  src/error_mapper.dart                 ApiErrorMapper, ErrorBodyParser, defaultErrorBodyParser
  src/interceptors/
    network_guard_interceptor.dart      fail fast when offline
    auth_interceptor.dart               AuthTokenProvider port, Bearer token, refresh on 401
    retry_interceptor.dart              backoff + jitter, idempotent methods only
    logging_interceptor.dart            request/response log with secrets redacted
```

## With AppBootstrap (normal case)

`app_core` builds the single `ApiClient` (`NetworkModule`) and registers it
in `getIt`. The `auth` package plugs itself in as the token provider
(`AuthModule` calls `api.setTokenProvider(authManager)`). An app only
overrides bootstrap hooks:

```dart
final class PatientBootstrap extends AppBootstrap {
  @override
  Map<String, String> get defaultHeaders => {'X-App-Id': 'patient'};

  @override
  List<Interceptor> get extraInterceptors => [
        const FacilityCodeInterceptor(),
        ConsentRequiredInterceptor(onConsentRequired: ...),
      ];

  // Only if the backend's error body differs from the default shapes.
  @override
  ErrorBodyParser get errorBodyParser => (body) => ParsedErrorBody(...);
}
```

Base URL, timeouts and logging come from `AppConfig`
(`--dart-define=API_BASE_URL=...`). Logging is on only when
`AppConfig.enableNetworkLogs` is true, and `AppLogger` is off in release
builds anyway.

## Making requests

Inject `ApiClient` into a data source / repository and pass a decoder:

```dart
final class DoctorApi {
  const DoctorApi(this._api);
  final ApiClient _api;

  // { "data": { ...doctor } }
  Future<DoctorModel> byId(int id) => _api.get(
        'doctors/$id',
        decoder: Decoders.enveloped(Decoders.object(DoctorModel.fromJson)),
      );

  // { "data": [ ... ], "meta": { "page": 1, "pageSize": 20, "total": 95 } }
  Future<Paginated<DoctorModel>> list({int page = 1}) => _api.get(
        'doctors',
        query: {'page': page},
        decoder: Decoders.paginated(DoctorModel.fromJson),
      );

  Future<void> rate(int id, int stars) => _api.post(
        'doctors/$id/ratings',
        data: {'stars': stars},
        decoder: Decoders.none,
      );
}
```

Every method throws a `Failure`. Repositories turn that into a `Result`
with `RepositoryMixin.safeCall` (package `repositories`):

```dart
AsyncResult<DoctorModel> byId(int id) => safeCall(() => _doctorApi.byId(id));
```

| Decoder | Body shape |
|---|---|
| `Decoders.object(fromJson)` | `{...}` |
| `Decoders.list(fromJson)` | `[...]` |
| `Decoders.enveloped(inner, key: 'data')` | `{"data": ...}` |
| `Decoders.paginated(fromJson, itemsKey:, metaKey:, ...)` | `{"data": [...], "meta": {"page", "pageSize", "total"?, "hasMore"?}}` |
| `Decoders.none` | ignore body (204) |
| no decoder | raw body cast to `T` |

A decoder that throws (wrong shape) becomes `ParseFailure`.

### Upload, download, cancel

```dart
final cancel = CancelToken();

await api.upload<JsonMap>(
  'files',
  data: FormData.fromMap({'file': await MultipartFile.fromFile(path)}),
  query: {'folder': 'avatars'},
  options: apiOptions(receiveTimeout: const Duration(minutes: 2)),
  onSendProgress: (sent, total) => ...,
  cancelToken: cancel,
);

await api.download('reports/42.pdf', savePath);
await api.download('https://cdn.example.com/a.pdf', savePath); // no token sent

cancel.cancel(); // e.g. in Bloc.close()
```

A cancelled request throws `CancelledFailure`. It is not an error: blocs
ignore it, the UI shows nothing, crash reporting skips it.

```dart
final result = await repo.list();
result.fold(
  (f) => f is CancelledFailure ? null : emit(state.copyWith(failure: f)),
  (items) => emit(state.copyWith(items: items)),
);
```

### Retrofit

Generated services share the same Dio (same interceptors). Wrap calls in
`guard` to get `Failure`s instead of `DioException`s:

```dart
final service = DoctorService(api.dio);
final doctor = await api.guard(() => service.byId(id));
```

## Per-request switches

```dart
// Public endpoint: no token, no refresh on 401.
api.post('auth/login', data: body, options: apiOptions(requiresAuth: false));

// Allow retry of a POST the backend guarantees idempotent (e.g. idempotency key).
api.post('payments', data: body, options: apiOptions(forceRetry: true));

// Longer timeout / extra header for one call.
api.get('reports/big', options: apiOptions(
  receiveTimeout: const Duration(minutes: 2),
  headers: {'X-Trace': id},
));
```

App interceptors read their own switches from `options.extra`; pass them
with `apiOptions(extra: ...)`, which keeps the built-in switches:

```dart
api.get('results/1', options: apiOptions(
  requiresAuth: true,
  extra: FacilityCodeInterceptor.extra(code),
));
```

Change a default header at runtime (e.g. language):

```dart
api.setHeader('Accept-Language', 'en');
api.setHeader('Accept-Language', null); // remove
```

## Errors

| What happened | Failure |
|---|---|
| Offline (`isOnline` false) / connection error / bad certificate | `NetworkFailure` |
| Connect / send / receive timeout | `TimeoutFailure` |
| 401 (after refresh failed) | `UnauthorizedFailure` |
| 400 / 422 with field errors | `ValidationFailure` (`fieldErrors`) |
| Any other status | `ServerFailure` (`statusCode`, `errorCode`, `retryAfterSeconds`) |
| Decoder threw | `ParseFailure` |
| `CancelToken.cancel()` | `CancelledFailure` |
| Anything else | `UnknownFailure` |

The thrown `Failure` keeps the **original stack trace**, so crash reports
point at the real source. Errors that are bugs are also sent to
`UnexpectedErrors` (core) where they are turned into a `Failure`: a non-Dio
error thrown in `guard`, a Dart `Error` inside `DioExceptionType.unknown`
(interceptor / transformer bug), and a response the decoder cannot read.
Network and HTTP outcomes are not reported.

`defaultErrorBodyParser` reads `message` / `error` / `detail` / `title`,
`errorCode` / `code`, `errors: {field: [...]}`, nested `{"error": {...}}`,
`data.retryAfterSeconds`, and bodies that arrive as bytes or a JSON string.
For another format, override `AppBootstrap.errorBodyParser` (above), or
without bootstrap:

```dart
ApiClient(
  config: ...,
  errorMapper: ApiErrorMapper(parseBody: (body) => ParsedErrorBody(...)),
);
```

The same parser is used by the retry interceptor to read `errorCode`.

UI text: show `failure.displayMessage`; branch on `failure.errorCode`
(see `ErrorCodes`, `ErrorMessages.register` in `core`).

## Token refresh

`AuthInterceptor` adds `Authorization: Bearer <token>` to every request with
`requiresAuth` (default `true`) **whose origin is the API's `baseUrl`**. An
absolute URL to another host (CDN, S3 presigned link) never gets the token.
On a 401 it:

1. checks whether the token already changed (another request refreshed it);
   if so, replays with the new token;
2. otherwise calls `AuthTokenProvider.refreshToken()` once. The provider must
   be single-flight, so a burst of parallel 401s causes one refresh;
3. replays the original request once (`ApiExtra.authRetried`);
4. if refresh fails, calls `onSessionExpired()` and the caller gets
   `UnauthorizedFailure`. With parallel requests it may be called once per
   request, so implementations must be idempotent.

It is not a `QueuedInterceptor` on purpose: replaying through the same Dio
from a queued `onError` deadlocks when the replay fails.

Implement `AuthTokenProvider` only if you replace the `auth` package.

## Retry

- Retries connection errors, connect / receive timeouts and 502 / 503 / 504.
- `maxRetries` (default 2), delay `400ms × 2^attempt` + up to 250 ms jitter.
- Only `GET`, `HEAD`, `OPTIONS`, `PUT`, `DELETE`, unless `forceRetry`.
  A `POST` is never sent twice by accident.
- Never retries an offline rejection or an `errorCode` in
  `ErrorCodes.nonRetryableCodes` (register domain codes at startup).

## Logging

`LoggingInterceptor` logs method, URL, status, time and (by default) bodies,
cut at 2000 chars. It hides the headers `authorization`, `cookie`,
`x-api-key` and the body fields `password`, `accessToken`, `refreshToken`,
`otp` (and snake_case forms), at any depth in maps and lists. A failed
request that was retried or replayed is logged once. URLs and other fields (phone, CCCD, records)
are printed as is: logs are for debug builds only.

## Without AppBootstrap

```dart
final api = ApiClient(
  config: const ApiClientConfig(baseUrl: 'https://api.example.com/v1/'),
  extraInterceptors: [MyInterceptor()],
  isOnline: () async => true,
);
api.setTokenProvider(myTokenProvider);
```

## Testing

Pass a fake `HttpClientAdapter`; the whole interceptor chain still runs.
See `test/helpers/fake_adapter.dart`:

```dart
final adapter = FakeAdapter((req) async => const FakeResponse(200, {'id': 1}));
final api = ApiClient(
  config: const ApiClientConfig(baseUrl: 'https://x/', maxRetries: 0),
  httpClientAdapter: adapter,
);
expect(await api.get<JsonMap>('me'), {'id': 1});
expect(adapter.requests.single.path, 'me');
```

```bash
cd packages/api_client && fvm flutter test
```
