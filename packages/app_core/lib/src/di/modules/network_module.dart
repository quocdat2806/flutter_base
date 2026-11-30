import 'package:api_client/api_client.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';

import '../di.dart';
import 'di_module.dart';

/// The single [ApiClient] of the app, built from [AppConfig].
final class NetworkModule implements DIModule {
  const NetworkModule({
    this.defaultHeaders = const {},
    this.extraInterceptors = const [],
    this.isOnline,
    this.parseErrorBody = defaultErrorBodyParser,
  });

  /// Headers sent with every request (e.g. app id / platform).
  final Map<String, String> defaultHeaders;

  /// App-specific interceptors, run after auth and retry.
  final List<Interceptor> extraInterceptors;

  /// Offline check; when set, requests fail fast while offline.
  final Future<bool> Function()? isOnline;

  /// Reads message / `errorCode` / field errors from the backend's error body.
  final ErrorBodyParser parseErrorBody;

  @override
  Future<void> register(AppConfig config) async {
    getIt.registerSingleton<ApiClient>(
      ApiClient(
        config: ApiClientConfig.fromAppConfig(
          config,
          defaultHeaders: defaultHeaders,
        ),
        extraInterceptors: extraInterceptors,
        isOnline: isOnline,
        errorMapper: ApiErrorMapper(parseBody: parseErrorBody),
      ),
    );
  }
}
