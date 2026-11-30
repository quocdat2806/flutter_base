import 'package:fpdart/fpdart.dart';

import 'error_codes.dart';
import 'error_messages.dart';

/// Synchronous result: `Result<User>` instead of `Either<Failure, User>`.
typedef Result<T> = Either<Failure, T>;

/// Asynchronous result: `AsyncResult<User>` instead of
/// `Future<Either<Failure, User>>`.
typedef AsyncResult<T> = Future<Either<Failure, T>>;

/// Error passed from repository to bloc to UI.
///
/// Repositories never throw; they return [Result] / [AsyncResult]. Handle,
/// in order:
///   1. [errorCode] – a specific business case;
///   2. the type – a group (network, auth...);
///   3. [displayMessage] – what the user reads.
///
/// Equal when type, [message], [errorCode] (and subtype fields) are equal.
sealed class Failure {
  const Failure(this.message, {this.errorCode});

  /// Technical or server message. Shown only through [displayMessage].
  final String message;
  final String? errorCode;

  /// Text for the user: override for [errorCode] → server [message] →
  /// fallback for [errorCode].
  String get displayMessage =>
      ErrorMessages.overrideFor(errorCode) ??
      (message.trim().isNotEmpty ? message : ErrorMessages.fromCode(errorCode));

  /// Worth a "Try again" button.
  bool get shouldRetry =>
      this is NetworkFailure ||
      this is TimeoutFailure ||
      ErrorCodes.retryCodes.contains(errorCode);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure &&
          other.runtimeType == runtimeType &&
          other.message == message &&
          other.errorCode == errorCode;

  @override
  int get hashCode => Object.hash(runtimeType, message, errorCode);

  @override
  String toString() => '[$runtimeType] ($errorCode) $message';
}

/// Error response from the server.
class ServerFailure extends Failure {
  const ServerFailure(
    super.message, {
    super.errorCode,
    this.statusCode,
    this.retryAfterSeconds,
  });

  final int? statusCode;

  /// Seconds to wait on a `429` (`data.retryAfterSeconds` or the
  /// `Retry-After` header).
  final int? retryAfterSeconds;

  /// `429`: too many attempts. Show [message] (it carries the wait time);
  /// do not retry automatically.
  bool get isTooManyRequests => statusCode == 429;

  @override
  String get displayMessage {
    final override = ErrorMessages.overrideFor(errorCode);
    if (override != null) return override;
    if (message.trim().isNotEmpty) return message;
    return ErrorMessages.fromCode(errorCode, fallback: _statusMessage);
  }

  String? get _statusMessage => switch (statusCode) {
    403 => ErrorMessages.fromCode(ErrorCodes.forbidden),
    404 => ErrorMessages.fromCode(ErrorCodes.notFound),
    429 => ErrorMessages.fromCode(ErrorCodes.rateLimited),
    final int s when s >= 500 => ErrorMessages.fromCode(
      ErrorCodes.internalError,
    ),
    _ => null,
  };

  @override
  bool operator ==(Object other) =>
      super == other &&
      other is ServerFailure &&
      other.statusCode == statusCode &&
      other.retryAfterSeconds == retryAfterSeconds;

  @override
  int get hashCode =>
      Object.hash(super.hashCode, statusCode, retryAfterSeconds);
}

/// No connection.
class NetworkFailure extends Failure {
  const NetworkFailure([String? message])
    : super(message ?? 'No internet connection');

  @override
  String get displayMessage => ErrorMessages.networkError;
}

/// Connect / send / receive took too long.
class TimeoutFailure extends Failure {
  const TimeoutFailure([String? message])
    : super(message ?? 'Connection timed out');

  @override
  String get displayMessage => ErrorMessages.timeoutError;
}

/// Not signed in or the session cannot be refreshed.
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({super.errorCode}) : super('Unauthorized');

  @override
  String get displayMessage =>
      ErrorMessages.fromCode(errorCode ?? ErrorCodes.tokenExpired);
}

/// Invalid form fields.
class ValidationFailure extends Failure {
  const ValidationFailure(
    super.message, {
    super.errorCode,
    this.fieldErrors = const {},
  });

  /// Field name → messages, e.g. `{'phone': ['Số không hợp lệ']}`.
  final Map<String, List<String>> fieldErrors;

  /// First message of [field].
  String? getFieldError(String field) => fieldErrors[field]?.firstOrNull;

  bool hasFieldError(String field) => fieldErrors.containsKey(field);

  /// Any field error (as opposed to a general message only).
  bool get hasFieldErrors => fieldErrors.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      super == other &&
      other is ValidationFailure &&
      _sameFieldErrors(other.fieldErrors, fieldErrors);

  @override
  int get hashCode => Object.hash(super.hashCode, fieldErrors.length);

  static bool _sameFieldErrors(
    Map<String, List<String>> a,
    Map<String, List<String>> b,
  ) {
    if (a.length != b.length) return false;
    for (final MapEntry(:key, :value) in a.entries) {
      final other = b[key];
      if (other == null || other.length != value.length) return false;
      for (var i = 0; i < value.length; i++) {
        if (other[i] != value[i]) return false;
      }
    }
    return true;
  }
}

/// Request cancelled (`CancelToken`, screen closed). Not an error: blocs
/// ignore it, the user sees nothing, crash reporting skips it.
class CancelledFailure extends Failure {
  const CancelledFailure() : super('Request cancelled');

  @override
  String get displayMessage =>
      ErrorMessages.fromCode(null, fallback: 'Đã huỷ yêu cầu');
}

/// Anything unexpected. [message] holds technical detail for logs; the user
/// always sees the generic text.
class UnknownFailure extends Failure {
  const UnknownFailure([String? message]) : super(message ?? 'Unknown error');

  @override
  String get displayMessage => ErrorMessages.defaultMessage;
}

/// Local storage failed.
class CacheFailure extends Failure {
  const CacheFailure([String? message, String? errorCode])
    : super(message ?? 'Cache error', errorCode: errorCode);

  @override
  String get displayMessage =>
      ErrorMessages.fromCode(errorCode, fallback: 'Lỗi dữ liệu local');
}

/// A local DB write broke a UNIQUE constraint.
class UniqueConstraintFailure extends CacheFailure {
  const UniqueConstraintFailure([super.message]);
}

/// Data does not match the expected shape (JSON, types).
class ParseFailure extends Failure {
  const ParseFailure([String? message]) : super(message ?? 'Parse error');

  @override
  String get displayMessage =>
      ErrorMessages.fromCode(null, fallback: 'Dữ liệu không đúng định dạng');
}

/// Device / platform error: printer, bluetooth, biometric, GPS.
class DeviceFailure extends Failure {
  const DeviceFailure(super.message, {super.errorCode});

  @override
  String get displayMessage =>
      ErrorMessages.fromCode(errorCode, fallback: message);
}

/// A client-side business rule, unrelated to network or device.
class BusinessFailure extends Failure {
  const BusinessFailure(super.message, {super.errorCode});

  @override
  String get displayMessage =>
      ErrorMessages.fromCode(errorCode, fallback: message);
}
