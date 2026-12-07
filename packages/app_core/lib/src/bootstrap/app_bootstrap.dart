import 'dart:async';

import 'package:api_client/api_client.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storage/storage.dart';
import 'package:telemetry/telemetry.dart';

import '../cache/session_cache_guard.dart';
import '../di/di.dart';
import '../di/injection.dart';
import '../di/modules/auth_module.dart';
import '../di/modules/cache_module.dart';
import '../di/modules/connectivity_module.dart';
import '../di/modules/di_module.dart';
import '../di/modules/network_module.dart';
import '../di/modules/storage_module.dart';
import '../network/network_info.dart';
import '../observers/app_bloc_observer.dart';

/// Startup sequence shared by every app:
///
/// ```dart
/// final class PatientBootstrap extends AppBootstrap {
///   @override
///   String get namespace => 'patient';
///
///   @override
///   List<DIModule> get appModules => [PatientRepoModule()];
///
///   @override
///   Widget get app => const PatientApp();
/// }
///
/// void main() => PatientBootstrap().run(AppConfig.fromEnvironment());
/// ```
///
/// Telemetry: [AnalyticsService] and [CrashReportingService] are in [getIt];
/// override [analyticsProviders] / [crashReporters] to plug in vendors.
abstract class AppBootstrap {
  /// Prefix for every storage key of this app, e.g. `'patient'`.
  String get namespace;

  /// Auth endpoint paths / response shape of the backend (used by the
  /// default [createAuthApi]).
  AuthEndpoints get authEndpoints => const AuthEndpoints();

  /// Login backend. Override for SSO, badge or PIN login.
  AuthApi createAuthApi(ApiClient api) => RestAuthApi(api, endpoints: authEndpoints);

  /// Cache backend. Default keeps data in memory only; an app that must work
  /// offline would need its own (encrypted) store.
  CacheStore createCacheStore() => MemoryCacheStore();

  /// Headers sent with every request (e.g. app id, platform, version).
  Map<String, String> get defaultHeaders => const {};

  /// App interceptors, run after auth and retry. Register app-specific
  /// behaviour here without touching the shared packages, e.g. a tenant
  /// header added only to some requests, or a consent gate.
  List<Interceptor> get extraInterceptors => const [];

  /// Error body format of the backend. The default understands the common
  /// shapes (`message`, `errorCode`/`code`, `errors`, nested `error`);
  /// override for another contract.
  ErrorBodyParser get errorBodyParser => defaultErrorBodyParser;

  /// Shared modules. Override only to change the set itself; for endpoints
  /// and interceptors override the getters above.
  List<DIModule> get coreModules => [
    StorageModule(namespace, createCacheStore: createCacheStore),
    const ConnectivityModule(),
    NetworkModule(
      isOnline: isOnlineFromNetworkInfo,
      defaultHeaders: defaultHeaders,
      extraInterceptors: extraInterceptors,
      parseErrorBody: errorBodyParser,
    ),
    AuthModule(createApi: createAuthApi),
    const CacheModule(),
  ];

  /// Id of the signed-in account, from the user JSON returned with the
  /// tokens. The cache is wiped when a different account signs in.
  String? cacheOwnerId(JsonMap user) => user['id']?.toString();

  /// Registers app error codes / messages (`ErrorMessages.register`), before
  /// DI so every module sees them.
  void registerErrors() {}

  /// App-specific registrations (repositories, blocs...).
  List<DIModule> get appModules => const [];

  /// App-specific setup (Firebase, printer...), after DI, before first frame.
  Future<void> onInit(AppConfig config) async {}

  /// Analytics backends, read after [onInit] so vendor SDKs are initialised.
  /// Default: print events outside release builds.
  List<AnalyticsProvider> get analyticsProviders => [if (!kReleaseMode) LoggerAnalyticsProvider(log)];

  /// Crash backends (e.g. a Crashlytics adapter), read after [onInit].
  /// Uncaught errors are always logged in debug, so the default is none.
  List<CrashReporter> get crashReporters => const [];

  /// Root widget (usually a `MaterialApp.router`).
  Widget get app;

  Future<void> run(AppConfig config) async {
    await runZonedGuarded(() async {
      WidgetsFlutterBinding.ensureInitialized();
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
      await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent, systemNavigationBarColor: Colors.transparent),
      );
      // Logs may contain health data: never log in release builds.
      AppLogger.init(enabled: !kReleaseMode);
      Bloc.observer = AppBlocObserver(crash: _crash);
      registerErrors();

      // Registered before DI so startup errors are caught too; vendors are
      // attached after onInit.
      getIt
        ..registerSingleton(_analytics)
        ..registerSingleton(_crash);

      // Bugs that code turned into a Failure (e.g. RepositoryMixin.safeCall).
      UnexpectedErrors.handler = (error, stack) => unawaited(_crash.recordError(error, stack));

      FlutterError.onError = (details) {
        onFlutterError(details);
        unawaited(
          _crash.recordError(details.exception, details.stack, reason: details.context?.toString(), fatal: true),
        );
      };
      PlatformDispatcher.instance.onError = (error, stack) {
        _reportUncaught(error, stack);
        return true;
      };

      await Injection.init(config, [...coreModules, ...appModules]);
      await onInit(config);
      analyticsProviders.forEach(_analytics.addProvider);
      crashReporters.forEach(_crash.addReporter);

      // Resolve the session before the first frame so the router starts on
      // the right screen.
      final auth = getIt<AuthManager>();
      await auth.restoreSession();
      // Wipe or claim the cache for this account before any screen reads it.
      await getIt<SessionCacheGuard>().start(
        auth.status,
        current: auth.currentStatus,
        ownerId: () => switch (auth.user) {
          final user? => cacheOwnerId(user),
          null => null,
        },
      );

      runApp(app);
    }, _reportUncaught);
  }

  final _analytics = AnalyticsService();
  final _crash = CrashReportingService();

  void _reportUncaught(Object error, StackTrace stack) {
    onUncaughtError(error, stack);
    unawaited(_crash.recordError(error, stack, fatal: true));
  }

  void onFlutterError(FlutterErrorDetails details) {
    FlutterError.presentError(details);
    log.e('Flutter error', error: details.exception, stackTrace: details.stack);
  }

  void onUncaughtError(Object error, StackTrace stack) {
    log.e('Uncaught error', error: error, stackTrace: stack);
  }
}
