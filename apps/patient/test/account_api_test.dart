import 'dart:convert';
import 'dart:typed_data';

import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patient/features/auth/data/account_api.dart';

void main() {
  test('RestAccountApi parses the OTP challenge', () async {
    final api = RestAccountApi(
      ApiClient(
        config: const ApiClientConfig(baseUrl: 'https://x/v1/'),
        httpClientAdapter: _JsonAdapter({
          'data': {
            'challengeId': 'c1',
            'expiresInSeconds': 300,
            'resendAfterSeconds': 60,
          },
        }),
      ),
    );
    final c = await api.requestOtp(
      phone: '0912345678',
      purpose: OtpPurpose.register,
    );
    expect(c.requestId, 'c1');
    expect(c.resendAfter, const Duration(seconds: 60));
  });
}

class _JsonAdapter implements HttpClientAdapter {
  _JsonAdapter(this.body);
  final Object body;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    jsonEncode(body),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}
