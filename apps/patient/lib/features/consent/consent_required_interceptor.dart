import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';

import '../auth/data/patient_error_codes.dart';

/// Safety net for the consent gate (06 §10.4): the backend answers
/// `403 CONSENT_REQUIRED` to a patient who has not accepted the current
/// privacy policy (e.g. a new version was published while the app is open)
/// ⇒ [onConsentRequired] sends the app to `/consent`.
///
/// Many background requests failing together notify only ONCE, until the
/// next successful response (e.g. after accepting). Errors pass through
/// unchanged.
final class ConsentRequiredInterceptor extends Interceptor {
  ConsentRequiredInterceptor({void Function()? onConsentRequired})
    : _onConsentRequired = onConsentRequired;

  final void Function()? _onConsentRequired;
  bool _notified = false;

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    // Public `GET auth/consent` / `auth/consent/text` stay 200 while blocked,
    // so they don't count; any other success (incl. `auth/consent/accept`)
    // means the gate is open.
    final path = response.requestOptions.path;
    final isConsentRead =
        path.contains('auth/consent') && !path.contains('auth/consent/accept');
    if (!isConsentRead && (response.statusCode ?? 0) ~/ 100 == 2) {
      _notified = false;
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final response = err.response;
    if (!_notified &&
        response?.statusCode == 403 &&
        defaultErrorBodyParser(response?.data).code ==
            PatientErrorCodes.consentRequired) {
      _notified = true;
      _onConsentRequired?.call();
    }
    handler.next(err);
  }
}
