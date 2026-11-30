# app_core

The Flutter-side foundation every app starts from: startup sequence, DI,
the shared session bloc and the shared caches. An app extends
`AppBootstrap`, overrides a few hooks and adds its own modules; it never
rebuilds this wiring.

```
main() ─► XxxBootstrap.run(config)
            1. logger (off in release), Bloc observer, registerErrors()
            2. AnalyticsService + CrashReportingService into getIt
            3. global error handlers ─► log + crash reporting
            4. Injection.init: AppConfig, coreModules, appModules
            5. onInit(config)          (Firebase, printer...)
            6. attach analyticsProviders / crashReporters
            7. AuthManager.restoreSession()
            8. SessionCacheGuard.start: wipe or claim the cache for this account
            9. runApp(app)
```

Depends on `core`, `api_client`, `storage`, `auth`, `telemetry`. Never on
`repositories` or an app: shared domain code and app code plug in through
hooks.

## Layout

```
lib/src/
  bootstrap/app_bootstrap.dart      startup sequence + hooks
  di/                               getIt, Injection, DIModule
    modules/                        Storage, Connectivity, Network, Auth, Cache modules
  blocs/session/                    SessionBloc<U> (signed-in user for UI / router)
  blocs/login/                      LoginBloc (login form: submitting + error)
  blocs/theme/                      ThemeModeBloc (light / dark / system, persisted)
  cache/                            FileCacheService, DioFileService, AppNetworkImage, SessionCacheGuard
  network/network_info.dart         NetworkInfo (connectivity_plus), isOnlineFromNetworkInfo
  observers/app_bloc_observer.dart  logs transitions, sends bloc bugs to crash reporting
  dev/dev_session_screens.dart      TEMPORARY login / home, exported only by `package:app_core/dev.dart`
```

## Start an app

```dart
// apps/patient/lib/main.dart
void main() => PatientBootstrap().run(AppConfig.fromEnvironment());

final class PatientBootstrap extends AppBootstrap {
  @override
  String get namespace => 'patient';          // prefix of every storage key

  @override
  AuthEndpoints get authEndpoints => sharedAuthEndpoints;

  @override
  List<Interceptor> get extraInterceptors => [const FacilityCodeInterceptor()];

  @override
  void registerErrors() {
    registerDomainErrors();
    registerPatientErrors();
  }

  @override
  List<DIModule> get appModules => [PatientRepoModule()];

  @override
  Widget get app => const PatientApp();
}
```

```bash
flutter run --dart-define=API_BASE_URL=https://<host>/v1/ --dart-define=FLAVOR=dev
```

## Hooks

Override only what differs. Everything has a default except `namespace` and
`app`.

| Hook | Default | Use it for |
|---|---|---|
| `namespace` | required | storage key prefix, one per app |
| `authEndpoints` | `AuthEndpoints()` | login / refresh paths and response shape |
| `createAuthApi(api)` | `RestAuthApi` | SSO, badge, PIN login |
| `createCacheStore()` | `MemoryCacheStore` | another cache backend (none needed today: the cache stays in RAM) |
| `defaultHeaders` | none | headers on every request (app id, version) |
| `extraInterceptors` | none | tenant header, consent gate, any app rule |
| `errorBodyParser` | `defaultErrorBodyParser` | backend error body format |
| `registerErrors()` | nothing | `ErrorMessages.register`, domain / app error codes |
| `coreModules` | storage, connectivity, network, auth, cache | change the shared set itself (rare) |
| `cacheOwnerId(user)` | `user['id']` | account id in the user JSON; the cache is wiped when it changes |
| `appModules` | none | the app's repositories, data sources |
| `onInit(config)` | nothing | Firebase, printers, anything before the first frame |
| `analyticsProviders` | logger outside release | Firebase / Mixpanel adapters (see `telemetry`) |
| `crashReporters` | none | Crashlytics / Sentry adapters |
| `onFlutterError` / `onUncaughtError` | log | extra handling of uncaught errors |
| `app` | required | root widget |

## DI

`getIt` is the container. Shared modules register, in order:

| Module | Registers |
|---|---|
| `StorageModule(namespace, createCacheStore:)` | `StorageService` (prefs), `SecureStorage`, `CacheStore`, `JsonCache` |
| `ConnectivityModule()` | `NetworkInfo` |
| `NetworkModule(...)` | `ApiClient` |
| `AuthModule(createApi:)` | `AuthManager` (also the `ApiClient` token provider) |
| `CacheModule()` | `FileCacheService`, `SessionCacheGuard` (lazy) |
| bootstrap itself | `AppConfig`, `AnalyticsService`, `CrashReportingService` |

An app module:

```dart
final class PatientRepoModule implements DIModule {
  @override
  Future<void> register(AppConfig config) async {
    getIt
      ..registerLazySingleton(() => DoctorApi(getIt()))
      ..registerLazySingleton<DoctorRepository>(
        () => DoctorRepositoryImpl(getIt(), getIt()),
      );
  }
}
```

Blocs are not singletons: create them in the widget tree,
`BlocProvider(create: (_) => DoctorListBloc(getIt()))`.

## SessionBloc<U>

The signed-in user as the UI and router see it. `U` is the app's user model;
`parseUser` turns the user JSON returned with the tokens into it.

```dart
BlocProvider(
  create: (_) => SessionBloc<PatientUserModel>(
    getIt(),
    parseUser: PatientUserModel.fromJson,
  ),
  child: const AppRouter(),
);
```

| State | Meaning |
|---|---|
| `SessionState.unknown()` | before the first status (splash) |
| `SessionState.authenticated(user)` | signed in, `user` parsed |
| `SessionState.unauthenticated(rejected:)` | signed out; `rejected: true` if the account was refused |
| `SessionState.expired()` | refresh failed without the user asking: show a dialog |

- Sign out: `context.read<SessionBloc<U>>().add(const SessionEvent.logoutRequested())`.
- Current user anywhere below: `context.read<SessionBloc<U>>().user`.
- A user JSON that cannot be parsed signs the account out (`rejected: true`).
- `accepts: (u) => ...` refuses accounts on the client. Prefer letting the
  backend reject the login per app (Keycloak client, `loginExtras`).

## LoginBloc

State of a login form only. On success `AuthManager` emits `Authenticated`
and `SessionBloc` takes over; there is no session state here.

```dart
BlocProvider(
  create: (_) => LoginBloc(getIt()),
  child: BlocBuilder<LoginBloc, LoginState>(
    builder: (context, s) => FilledButton(
      onPressed: s.isSubmitting
          ? null
          : () => context.read<LoginBloc>().add(LoginEvent.submitted(
                PasswordCredentials(username: phone, password: password),
              )),
      child: const Text('Đăng nhập'),
    ),
  ),
);
// s.error?.displayMessage under the form
```

Works for OTP too: `LoginEvent.submitted(OtpCredentials(...))`.

## ThemeModeBloc

```dart
BlocProvider(
  create: (_) => ThemeModeBloc(getIt()), // loads the saved choice itself
  child: BlocBuilder<ThemeModeBloc, ThemeMode>(
    builder: (_, mode) => MaterialApp(themeMode: mode, ...),
  ),
);
// change
context.read<ThemeModeBloc>().add(const ThemeModeEvent.changed(ThemeMode.dark));
```

## File cache and session cleanup

Both are registered by `CacheModule` and run without app code.

- `FileCacheService` (`getIt<FileCacheService>()`):
  - **public files** (doctor photos, banners): disk cache `publicFiles`, no
    token, kept on logout. `publicFilePath(url)` for players that need a path.
  - **private files** (prescriptions, results, invoices): `PrivateFileCache`,
    **RAM only** (25 MB, least recently used dropped first, re-downloaded
    after `CacheTtl.privateFilesMaxAge`). Token sent to the API origin only.
    Reopening in the same session is instant; after a restart the file is
    downloaded once more. Nothing reaches the disk or OS backups.

    ```dart
    final bytes = await files.privateBytes(prescription.pdfUrl); // viewer taking bytes
    await files.withPrivateFile(prescription.pdfUrl, extension: '.pdf',
        (path) => Navigator.of(context).push(           // viewer taking a path:
          MaterialPageRoute<void>(builder: (_) => PdfScreen(path: path)),
        ));                                             // temp file deleted on close
    ```

    To keep a document, offer an explicit "Save / Share" action: the user's
    choice, not a silent copy.
- `AppNetworkImage(url)`: public images through the disk cache;
  `AppNetworkImage(url, private: true)`: `Image.memory` from the RAM cache.
- `SessionCacheGuard`, started by the bootstrap before the first frame:
  - signed out (logout or expired): wipes user JSON cache (keeps `public.*`
    keys), private files and the owner marker;
  - signed in: claims the cache for `cacheOwnerId(user)`, wiping it first if
    another account wrote it;
  - start: drops leftover private files (e.g. a viewer's temp file);
  - start and every resume: purges expired JSON rows.

## Network status

`NetworkInfo` (connectivity_plus): `isConnected`, `onStatusChange`.
`NetworkModule` uses `isOnlineFromNetworkInfo` so requests fail fast while
the OS reports no network. It does not probe the internet (a probe host can
be blocked on hospital networks and adds latency); Wi-Fi without internet
shows up as `NetworkFailure` from the request itself.

## Errors and logs

- Uncaught Flutter, platform and zone errors are logged (debug) and sent to
  `CrashReportingService` as fatal.
- `UnexpectedErrors.handler` (core) is set to `CrashReportingService`, so
  bugs that repositories turn into a `Failure` are reported too.
- `AppBlocObserver` (all builds) logs state type changes (debug) and sends
  bloc errors that are bugs to crash reporting: any non-`Failure` error,
  `UnknownFailure`, `ParseFailure`. Expected failures (network, validation,
  4xx, cancel) are not sent. It logs state *types*, never their content.
- `AppLogger` is disabled in release builds.

## Testing

```dart
setUp(() {
  FlutterSecureStorage.setMockInitialValues({});
  SharedPreferencesAsyncPlatform.instance =
      InMemorySharedPreferencesAsync.empty();
});
tearDown(Injection.reset);

test('my module', () async {
  await Injection.init(config, [const StorageModule('t'), const NetworkModule(), MyModule()]);
  expect(getIt<MyRepository>(), isNotNull);
});
```

`SessionBloc` / `LoginBloc` tests use a real `AuthManager` with a fake
`AuthApi` and the mocked secure storage above (see `test/session_test.dart`).

`SessionCacheGuard` takes `clearPrivateFiles` as a function, so tests pass a
counter instead of a real file cache (see `test/cache_test.dart`).

## Temporary dev screens

```dart
import 'package:app_core/dev.dart';

home: DevSessionGate<PatientUserModel>(title: 'App', describe: (u) => [u.fullName]),
```

Replace with the app's router and real screens; then drop the import.

```bash
cd packages/app_core && fvm flutter test
```
