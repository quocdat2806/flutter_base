import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patient/features/auth/data/patient_error_codes.dart';
import 'package:patient/features/consent/consent_required_interceptor.dart';

void main() {
  test('ConsentRequired notifies once until a success', () async {
    var calls = 0;
    var status = 403;
    final dio = Dio()
      ..httpClientAdapter = _StatusAdapter(() => status)
      ..interceptors.add(
        ConsentRequiredInterceptor(onConsentRequired: () => calls++),
      );
    Future<void> call() => dio.get<Object?>('/x').then((_) {}, onError: (_) {});

    await call();
    await call();
    expect(calls, 1);
    status = 200;
    await call();
    status = 403;
    await call();
    expect(calls, 2);
  });
}

/// Answers every request with the current status; 403s carry
/// `CONSENT_REQUIRED`.
class _StatusAdapter implements HttpClientAdapter {
  _StatusAdapter(this.status);
  final int Function() status;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final code = status();
    return ResponseBody.fromString(
      code == 403
          ? '{"errorCode":"${PatientErrorCodes.consentRequired}"}'
          : '{}',
      code,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
