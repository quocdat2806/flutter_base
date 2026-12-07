/// Test helpers for repository tests of this package and of the apps:
/// a fake HTTP adapter and the backend's envelope / page fixtures.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';

/// Answers every request with `handler(options)` as JSON (status 200) and
/// records the requests.
final class JsonAdapter implements HttpClientAdapter {
  JsonAdapter(this.handler);

  final Object? Function(RequestOptions options) handler;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final body = handler(options);
    return ResponseBody.fromString(
      body == null ? '' : jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

ApiClient apiWith(JsonAdapter adapter) => ApiClient(
  config: const ApiClientConfig(baseUrl: 'https://x/v1/', maxRetries: 0),
  httpClientAdapter: adapter,
);

/// Backend envelope around [data].
Map<String, Object?> ok(Object? data) => {
  'code': 200,
  'success': true,
  'data': data,
};

/// Spring page.
Map<String, Object?> page(
  List<Object?> content, {
  int page = 1,
  int size = 20,
  int? total,
}) => {
  'content': content,
  'page': page,
  'size': size,
  'totalElements': total ?? content.length,
};
