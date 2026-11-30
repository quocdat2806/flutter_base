/// Generic error codes every backend has (status-based messages and the
/// `Failure.shouldRetry` flag).
///
/// Backend- or app-specific codes are defined in the shared domain layer
/// (`repositories`) or in the app, then registered at startup: add them to
/// [retryCodes] / [nonRetryableCodes] and call `ErrorMessages.register(...)`.
abstract final class ErrorCodes {
  static const validationError = 'VALIDATION_ERROR';
  static const notFound = 'NOT_FOUND';
  static const forbidden = 'FORBIDDEN';
  static const unauthorized = 'UNAUTHORIZED';
  static const rateLimited = 'RATE_LIMITED';
  static const internalError = 'INTERNAL_ERROR';
  static const serviceUnavailable = 'SERVICE_UNAVAILABLE';
  static const tokenExpired = 'TOKEN_EXPIRED';
  static const tokenInvalid = 'TOKEN_INVALID';
  static const refreshTokenExpired = 'REFRESH_TOKEN_EXPIRED';

  static const _defaultRetryCodes = {internalError, serviceUnavailable};

  /// Codes worth a "Try again" button (`Failure.shouldRetry`).
  static final retryCodes = <String>{..._defaultRetryCodes};

  /// Codes that never resolve by retrying: `RetryInterceptor` skips them.
  static final nonRetryableCodes = <String>{};

  /// Restores the defaults. Tests only: the sets are global.
  static void resetForTesting() {
    retryCodes
      ..clear()
      ..addAll(_defaultRetryCodes);
    nonRetryableCodes.clear();
  }
}
