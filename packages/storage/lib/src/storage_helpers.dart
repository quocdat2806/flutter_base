import 'package:core/core.dart';

// Shared by the storage implementations; not exported.

/// Throws [ArgumentError] unless [value] is a type [StorageService.set]
/// supports.
void checkStorageValue(String key, Object value) {
  if (value is String ||
      value is bool ||
      value is int ||
      value is double ||
      value is List<String>) {
    return;
  }
  throw ArgumentError.value(
    value,
    key,
    'Unsupported type ${value.runtimeType}; use setJson for objects',
  );
}

/// Narrows a raw stored [value] to [T], converting what the backends lose:
/// `int` read as `double`, and `List<dynamic>` read as `List<String>`.
/// Returns `null` when it doesn't fit.
T? coerceStorageValue<T>(Object? value) {
  if (value is T) return value;
  if (value is int && 0.0 is T) return value.toDouble() as T;
  if (value is List && <String>[] is T && value.every((e) => e is String)) {
    return List<String>.from(value) as T;
  }
  return null;
}

/// Runs [body] and rethrows any backend error as [CacheFailure], keeping the
/// original stack trace. [Failure]s (including ones thrown by caller code
/// inside a transaction) and [ArgumentError]s pass through untouched.
/// [mapError] lets a backend return a more specific failure for an error it
/// recognises (e.g. [UniqueConstraintFailure]).
Future<T> guardStorage<T>(
  String backend,
  String op,
  String key,
  Future<T> Function() body, {
  Failure? Function(Object error, String message)? mapError,
}) async {
  try {
    return await body();
  } on Failure {
    rethrow;
  } on ArgumentError {
    rethrow;
  } catch (e, st) {
    final message = '$backend $op failed for "$key": $e';
    Error.throwWithStackTrace(
      mapError?.call(e, message) ?? CacheFailure(message),
      st,
    );
  }
}
