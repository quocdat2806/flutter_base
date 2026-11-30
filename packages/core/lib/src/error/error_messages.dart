import 'error_codes.dart';

/// User-facing text for error codes.
///
/// Order used by `Failure.displayMessage`:
///   1. [overrideFor] – codes whose server text the app always replaces
///   2. the server's `message`
///   3. [fromCode] – fallback when the server sends no `message`
///
/// Backend / app codes add their text with [register] at startup.
abstract final class ErrorMessages {
  static const defaultMessage = 'Đã có lỗi xảy ra, vui lòng thử lại sau';
  static const networkError = 'Không có kết nối mạng';
  static const timeoutError = 'Kết nối quá thời gian chờ, vui lòng thử lại';
  static const unauthorizedError = 'Phiên đăng nhập hết hạn';

  static const _defaultFallbacks = {
    ErrorCodes.forbidden: 'Bạn không có quyền thực hiện thao tác này',
    ErrorCodes.notFound: 'Không tìm thấy dữ liệu',
    ErrorCodes.rateLimited: 'Bạn thao tác quá nhiều lần, vui lòng thử lại sau',
    ErrorCodes.internalError: 'Máy chủ gặp lỗi, vui lòng thử lại sau',
    ErrorCodes.serviceUnavailable: 'Hệ thống đang bận, vui lòng thử lại sau',
    ErrorCodes.tokenExpired: unauthorizedError,
    ErrorCodes.tokenInvalid: unauthorizedError,
    ErrorCodes.refreshTokenExpired: unauthorizedError,
    ErrorCodes.unauthorized: unauthorizedError,
  };

  static final _overrides = <String, String>{};
  static final _fallbacks = <String, String>{..._defaultFallbacks};

  /// Adds or replaces text for codes.
  ///
  /// * [overrides]: always used instead of the server text.
  /// * [fallbacks]: used only when the server sends no `message`.
  static void register({
    Map<String, String> overrides = const {},
    Map<String, String> fallbacks = const {},
  }) {
    _overrides.addAll(overrides);
    _fallbacks.addAll(fallbacks);
  }

  /// Text that always replaces the server's for [errorCode]; `null` keeps
  /// the server text.
  static String? overrideFor(String? errorCode) => _overrides[errorCode];

  /// Fallback text for [errorCode]; [fallback] (or [defaultMessage]) when
  /// none is registered.
  static String fromCode(String? errorCode, {String? fallback}) =>
      _overrides[errorCode] ??
      _fallbacks[errorCode] ??
      fallback ??
      defaultMessage;

  /// Restores the defaults. Tests only: the registry is global.
  static void resetForTesting() {
    _overrides.clear();
    _fallbacks
      ..clear()
      ..addAll(_defaultFallbacks);
  }
}
