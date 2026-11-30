import 'package:core/core.dart';
import 'package:dio/dio.dart' hide ResponseDecoder;

import 'api_options.dart';
import 'decoders.dart';
import 'error_mapper.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/logging_interceptor.dart';
import 'interceptors/network_guard_interceptor.dart';
import 'interceptors/retry_interceptor.dart';

/// Static configuration for [ApiClient].
final class ApiClientConfig {
  const ApiClientConfig({
    required this.baseUrl,
    this.connectTimeout = const Duration(seconds: 15),
    this.receiveTimeout = const Duration(seconds: 30),
    this.sendTimeout = const Duration(seconds: 30),
    this.defaultHeaders = const {},
    this.enableLogging = false,
    this.maxRetries = 2,
  });

  factory ApiClientConfig.fromAppConfig(
    AppConfig config, {
    Map<String, String> defaultHeaders = const {},
  }) => ApiClientConfig(
    baseUrl: config.apiBaseUrl,
    connectTimeout: config.connectTimeout,
    receiveTimeout: config.receiveTimeout,
    enableLogging: config.enableNetworkLogs,
    defaultHeaders: defaultHeaders,
  );

  final String baseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;
  final Duration sendTimeout;
  final Map<String, String> defaultHeaders;
  final bool enableLogging;

  /// Transient-failure retries for idempotent requests. `0` disables.
  final int maxRetries;
}

/// Single HTTP entry point for the whole app.
///
/// * Every method throws a [Failure] subtype (never a [DioException]).
/// * Auth, retry and logging are wired in a fixed, correct order.
/// * [dio] is exposed so Retrofit services can share the same pipeline:
///   `UserService(apiClient.dio)`. Wrap those calls with [guard] to get the
///   same error mapping.
final class ApiClient {
  ApiClient({
    required this.config,
    AppLogger? logger,
    this.errorMapper = const ApiErrorMapper(),
    List<Interceptor> extraInterceptors = const [],
    HttpClientAdapter? httpClientAdapter,
    AuthTokenProvider? tokenProvider,
    Future<bool> Function()? isOnline,
  }) : _logger = logger ?? log,
       _isOnline = isOnline,
       _extraInterceptors = extraInterceptors,
       dio = Dio(
         BaseOptions(
           baseUrl: config.baseUrl,
           connectTimeout: config.connectTimeout,
           receiveTimeout: config.receiveTimeout,
           sendTimeout: config.sendTimeout,
           headers: {
             Headers.acceptHeader: Headers.jsonContentType,
             ...config.defaultHeaders,
           },
           contentType: Headers.jsonContentType,
         ),
       ) {
    if (httpClientAdapter != null) dio.httpClientAdapter = httpClientAdapter;
    _tokenProvider = tokenProvider;
    _rebuildInterceptors();
  }

  final ApiClientConfig config;
  final ApiErrorMapper errorMapper;
  final Dio dio;
  final AppLogger _logger;
  final List<Interceptor> _extraInterceptors;
  final Future<bool> Function()? _isOnline;
  AuthTokenProvider? _tokenProvider;

  /// Installs the auth provider after construction. Needed because the
  /// auth layer itself uses this client to log in / refresh.
  void setTokenProvider(AuthTokenProvider? provider) {
    _tokenProvider = provider;
    _rebuildInterceptors();
  }

  /// Updates a default header (e.g. `Accept-Language` after locale change).
  void setHeader(String name, String? value) => value == null
      ? dio.options.headers.remove(name)
      : dio.options.headers[name] = value;

  void _rebuildInterceptors() {
    final provider = _tokenProvider;
    final isOnline = _isOnline;
    dio.interceptors
      ..clear()
      ..addAll([
        // Order matters: auth decorates first, retry wraps transient errors,
        // custom interceptors next, logging last so it sees final headers.
        // The offline guard runs first so nothing else does work for nothing.
        if (isOnline != null) NetworkGuardInterceptor(isOnline: isOnline),
        if (provider != null)
          AuthInterceptor(tokenProvider: provider, dio: dio),
        if (config.maxRetries > 0)
          RetryInterceptor(
            dio: dio,
            maxRetries: config.maxRetries,
            parseBody: errorMapper.parseBody,
          ),
        ..._extraInterceptors,
        if (config.enableLogging) LoggingInterceptor(logger: _logger),
      ]);
  }

  // ---------------------------------------------------------------- verbs --

  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? query,
    ResponseDecoder<T>? decoder,
    Options? options,
    CancelToken? cancelToken,
  }) => _send(
    () => dio.get<Object?>(
      path,
      queryParameters: query,
      options: options,
      cancelToken: cancelToken,
    ),
    decoder,
  );

  Future<T> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    ResponseDecoder<T>? decoder,
    Options? options,
    CancelToken? cancelToken,
  }) => _send(
    () => dio.post<Object?>(
      path,
      data: data,
      queryParameters: query,
      options: options,
      cancelToken: cancelToken,
    ),
    decoder,
  );

  Future<T> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    ResponseDecoder<T>? decoder,
    Options? options,
    CancelToken? cancelToken,
  }) => _send(
    () => dio.put<Object?>(
      path,
      data: data,
      queryParameters: query,
      options: options,
      cancelToken: cancelToken,
    ),
    decoder,
  );

  Future<T> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    ResponseDecoder<T>? decoder,
    Options? options,
    CancelToken? cancelToken,
  }) => _send(
    () => dio.patch<Object?>(
      path,
      data: data,
      queryParameters: query,
      options: options,
      cancelToken: cancelToken,
    ),
    decoder,
  );

  Future<T> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    ResponseDecoder<T>? decoder,
    Options? options,
    CancelToken? cancelToken,
  }) => _send(
    () => dio.delete<Object?>(
      path,
      data: data,
      queryParameters: query,
      options: options,
      cancelToken: cancelToken,
    ),
    decoder,
  );

  /// Multipart upload with progress (`sent`, `total` in bytes). [options]
  /// (e.g. `apiOptions(requiresAuth: false)`) keep the multipart content type.
  Future<T> upload<T>(
    String path, {
    required FormData data,
    Map<String, dynamic>? query,
    ResponseDecoder<T>? decoder,
    Options? options,
    ProgressCallback? onSendProgress,
    CancelToken? cancelToken,
  }) => _send(
    () => dio.post<Object?>(
      path,
      data: data,
      queryParameters: query,
      options: (options ?? apiOptions()).copyWith(
        contentType: Headers.multipartFormDataContentType,
      ),
      onSendProgress: onSendProgress,
      cancelToken: cancelToken,
    ),
    decoder,
  );

  /// Downloads [url] (a path on the API, or an absolute URL) to [savePath].
  Future<void> download(
    String url,
    String savePath, {
    Map<String, dynamic>? query,
    Options? options,
    ProgressCallback? onReceiveProgress,
    CancelToken? cancelToken,
  }) => guard(
    () => dio.download(
      url,
      savePath,
      queryParameters: query,
      options: options,
      onReceiveProgress: onReceiveProgress,
      cancelToken: cancelToken,
    ),
  );

  /// Runs [body] and maps any thrown error to a [Failure], keeping the
  /// original stack trace (crash reports group by it).
  /// Use around Retrofit-generated calls.
  Future<T> guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } catch (e, st) {
      Error.throwWithStackTrace(errorMapper.map(e, st), st);
    }
  }

  Future<T> _send<T>(
    Future<Response<Object?>> Function() request,
    ResponseDecoder<T>? decoder,
  ) async {
    final response = await guard(request);
    final data = response.data;
    try {
      return decoder != null ? decoder(data) : data as T;
    } catch (e, st) {
      _logger.e(
        '[http] Decode failed for ${response.requestOptions.uri}',
        error: e,
        stackTrace: st,
      );
      // The backend no longer matches the model: a bug to fix, report it.
      UnexpectedErrors.report(e, st);
      Error.throwWithStackTrace(
        ParseFailure('Cannot decode ${response.requestOptions.path} into $T'),
        st,
      );
    }
  }
}
