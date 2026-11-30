import 'package:api_client/api_client.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';

/// Patient account flows around the session: OTP, register, password,
/// consent. Staff accounts are provisioned, so other apps don't need this.
/// Implementations throw [Failure]s.
abstract interface class AccountApi {
  /// Sends an OTP for [purpose] (see [OtpPurpose]). `429 OTP_RATE_LIMITED`
  /// carries `ServerFailure.retryAfterSeconds`.
  Future<OtpChallenge> requestOtp({
    required String phone,
    required String purpose,
  });

  /// Checks [code]; returns a single-use `otpToken`.
  Future<String> verifyOtp({required String challengeId, required String code});

  /// Creates a patient account. [body] is the backend's register payload
  /// (must include `otpToken` and the current `consentVersion`).
  Future<void> register(JsonMap body);

  Future<void> forgotPassword({
    required String otpToken,
    required String newPassword,
  });

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  });

  /// Published terms `{version, policyUrl}` (public).
  Future<JsonMap> getConsent();

  /// Current privacy policy text `{version, title, content, ...}` (public).
  Future<JsonMap> getConsentText();

  /// Signed-in user accepts [version]. `409 CONSENT_VERSION_STALE` when a
  /// newer version was published meanwhile.
  Future<void> acceptConsent(String version);
}

/// OTP purposes accepted by `POST auth/otp/request`.
abstract final class OtpPurpose {
  static const register = 'REGISTER';
  static const resetPassword = 'RESET_PASSWORD';
}

/// Endpoint paths for [RestAccountApi].
final class AccountEndpoints {
  const AccountEndpoints({
    this.requestOtp = 'auth/otp/request',
    this.verifyOtp = 'auth/otp/verify',
    this.register = 'auth/register',
    this.forgotPassword = 'auth/forgot-password',
    this.changePassword = 'auth/change-password',
    this.consent = 'auth/consent',
    this.consentText = 'auth/consent/text',
    this.acceptConsent = 'auth/consent/accept',
    this.envelopeKey = 'data',
  });

  final String requestOtp;
  final String verifyOtp;
  final String register;
  final String forgotPassword;
  final String changePassword;
  final String consent;
  final String consentText;
  final String acceptConsent;

  /// Key wrapping the payload (`{ "data": {...} }`), `null` if unwrapped.
  final String? envelopeKey;
}

final class RestAccountApi implements AccountApi {
  const RestAccountApi(
    this._client, {
    this.endpoints = const AccountEndpoints(),
  });

  final ApiClient _client;
  final AccountEndpoints endpoints;

  static final _public = apiOptions(requiresAuth: false);

  JsonMap _data(Object? body) {
    final key = endpoints.envelopeKey;
    final json = body! as JsonMap;
    return (key == null ? json : json[key]) as JsonMap;
  }

  @override
  Future<OtpChallenge> requestOtp({
    required String phone,
    required String purpose,
  }) => _client.post(
    endpoints.requestOtp,
    data: {'phone': phone, 'purpose': purpose},
    options: _public,
    decoder: (body) => OtpChallenge.fromJson(_data(body)),
  );

  @override
  Future<String> verifyOtp({
    required String challengeId,
    required String code,
  }) => _client.post(
    endpoints.verifyOtp,
    data: {'challengeId': challengeId, 'code': code},
    options: _public,
    decoder: (body) => _data(body)['otpToken'] as String,
  );

  @override
  Future<void> register(JsonMap body) => _client.post<void>(
    endpoints.register,
    data: body,
    options: _public,
    decoder: Decoders.none,
  );

  @override
  Future<void> forgotPassword({
    required String otpToken,
    required String newPassword,
  }) => _client.post<void>(
    endpoints.forgotPassword,
    data: {'otpToken': otpToken, 'newPassword': newPassword},
    options: _public,
    decoder: Decoders.none,
  );

  @override
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) => _client.put<void>(
    endpoints.changePassword,
    data: {'oldPassword': oldPassword, 'newPassword': newPassword},
    decoder: Decoders.none,
  );

  @override
  Future<JsonMap> getConsent() =>
      _client.get(endpoints.consent, options: _public, decoder: _data);

  @override
  Future<JsonMap> getConsentText() =>
      _client.get(endpoints.consentText, options: _public, decoder: _data);

  @override
  Future<void> acceptConsent(String version) => _client.post<void>(
    endpoints.acceptConsent,
    data: {'version': version},
    decoder: Decoders.none,
  );
}
