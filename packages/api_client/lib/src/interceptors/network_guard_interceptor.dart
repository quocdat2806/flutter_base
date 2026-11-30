import 'package:core/core.dart';
import 'package:dio/dio.dart';

/// Fails fast when the device is offline instead of waiting for a timeout.
///
/// The check is injected so this package stays free of plugins; apps pass
/// e.g. a `connectivity_plus`-backed `NetworkInfo.isConnected`.
final class NetworkGuardInterceptor extends Interceptor {
  NetworkGuardInterceptor({required this.isOnline});

  final Future<bool> Function() isOnline;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (await isOnline()) return handler.next(options);
    handler.reject(
      DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
        error: NetworkFailure(ErrorMessages.networkError),
      ),
    );
  }
}
