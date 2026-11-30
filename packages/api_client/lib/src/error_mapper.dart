import 'dart:convert';

import 'package:core/core.dart';
import 'package:dio/dio.dart';

/// Extracts a human message, business code and field errors from an error
/// response body. Override to match your backend's contract.
typedef ErrorBodyParser = ParsedErrorBody Function(Object? body);

/// Normalised view of an error response body.
final class ParsedErrorBody {
  const ParsedErrorBody({
    this.message,
    this.code,
    this.fieldErrors = const {},
    this.retryAfterSeconds,
  });

  final String? message;
  final String? code;
  final Map<String, List<String>> fieldErrors;

  /// `data.retryAfterSeconds` of a `429`.
  final int? retryAfterSeconds;
}

/// Translates [DioException]s into the [Failure] hierarchy from `core`.
///
/// An error that is a bug (anything not from Dio, or a Dart `Error` inside a
/// `DioExceptionType.unknown`) becomes an [UnknownFailure] **and** is sent to
/// [UnexpectedErrors] with its stack trace. Network / HTTP outcomes are not.
final class ApiErrorMapper {
  const ApiErrorMapper({this.parseBody = defaultErrorBodyParser});

  final ErrorBodyParser parseBody;

  Failure map(Object error, [StackTrace? stackTrace]) {
    if (error is Failure) return error;
    if (error is! DioException) {
      UnexpectedErrors.report(error, stackTrace ?? StackTrace.current);
      return UnknownFailure(error.toString());
    }
    // An interceptor may already have produced a domain error.
    if (error.error case final Failure inner) return inner;

    return switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.transformTimeout => const TimeoutFailure(),
      DioExceptionType.cancel => const CancelledFailure(),
      DioExceptionType.connectionError => NetworkFailure(
        error.message ?? 'Connection error',
      ),
      DioExceptionType.badCertificate => const NetworkFailure(
        'Bad certificate',
      ),
      DioExceptionType.badResponse => _fromResponse(error),
      DioExceptionType.unknown => _unknown(error),
    };
  }

  // A Dart `Error` (TypeError, StateError...) here comes from an interceptor
  // or transformer bug; an `Exception` is an I/O problem and is not reported.
  Failure _unknown(DioException error) {
    final inner = error.error;
    if (inner is Error) {
      UnexpectedErrors.report(inner, error.stackTrace);
    }
    return UnknownFailure(
      error.message ?? inner?.toString() ?? 'Unknown network error',
    );
  }

  Failure _fromResponse(DioException error) {
    final response = error.response;
    final status = response?.statusCode ?? 0;
    final parsed = parseBody(response?.data);
    // Empty message lets `Failure.displayMessage` pick a fallback by code /
    // status instead of showing "HTTP 500".
    final message = parsed.message ?? '';

    return switch (status) {
      400 || 422 when parsed.fieldErrors.isNotEmpty => ValidationFailure(
        message,
        fieldErrors: parsed.fieldErrors,
        errorCode: parsed.code,
      ),
      401 => UnauthorizedFailure(errorCode: parsed.code),
      _ => ServerFailure(
        message,
        statusCode: status,
        errorCode: parsed.code,
        retryAfterSeconds:
            parsed.retryAfterSeconds ??
            int.tryParse(response?.headers.value('retry-after') ?? ''),
      ),
    };
  }
}

/// Understands the common shapes:
/// `{ "message": "...", "errorCode": "...", "errors": { "field": ["..."] } }`
/// (`code` also accepted) and
/// `{ "error": { "message": "...", "code": "..." } }`.
///
/// The body may arrive as bytes (`ResponseType.bytes`, e.g. PDF downloads) or
/// as a JSON string: both are decoded first.
ParsedErrorBody defaultErrorBodyParser(Object? rawBody) {
  final body = decodeErrorBody(rawBody);
  if (body is! Map) {
    return ParsedErrorBody(
      message: body is String && body.trim().isNotEmpty ? body.trim() : null,
    );
  }
  final root = body['error'] is Map ? body['error'] as Map : body;
  final rawErrors = root['errors'] ?? body['errors'];

  final fieldErrors = <String, List<String>>{};
  if (rawErrors is Map) {
    rawErrors.forEach((key, value) {
      fieldErrors['$key'] = switch (value) {
        final List<dynamic> list => list.map((e) => '$e').toList(),
        null => const [],
        _ => ['$value'],
      };
    });
  }

  String? text(Object? v) => switch (v) {
    final String s when s.trim().isNotEmpty => s.trim(),
    final List<dynamic> l when l.isNotEmpty && l.first is String =>
      (l.first as String).trim(),
    _ => null,
  };

  final data = body['data'];
  return ParsedErrorBody(
    message:
        text(root['message']) ??
        text(root['error']) ??
        text(root['detail']) ??
        text(root['title']) ??
        fieldErrors.values.expand((e) => e).firstOrNull,
    code: text(root['errorCode']) ?? text(root['code']),
    fieldErrors: fieldErrors,
    retryAfterSeconds: switch (data is Map ? data['retryAfterSeconds'] : null) {
      final num n => n.toInt(),
      _ => null,
    },
  );
}

/// Decodes a bytes / JSON-string error body into a `Map`; returns anything
/// else unchanged (non-JSON strings stay strings, undecodable bytes → null).
Object? decodeErrorBody(Object? data) {
  try {
    final text = switch (data) {
      final List<int> bytes => utf8.decode(bytes, allowMalformed: true).trim(),
      final String s => s.trim(),
      _ => null,
    };
    if (text == null) return data;
    if (text.startsWith('{')) return jsonDecode(text);
    return data is String ? data : null;
  } on FormatException {
    return data is String ? data : null;
  }
}
