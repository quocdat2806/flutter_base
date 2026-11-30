import 'package:core/core.dart';

/// Supported sign-in methods. Data only: the `AuthApi` implementation
/// decides the request body (see `AuthEndpoints` keys).
sealed class LoginCredentials {
  const LoginCredentials();
}

/// Username (phone/email) + password.
final class PasswordCredentials extends LoginCredentials {
  const PasswordCredentials({required this.username, required this.password});

  final String username;
  final String password;
}

/// Phone + one-time password received by SMS / Zalo.
final class OtpCredentials extends LoginCredentials {
  const OtpCredentials({
    required this.phone,
    required this.otp,
    this.requestId,
  });

  /// E.164 phone number.
  final String phone;
  final String otp;

  /// Id returned by `requestOtp`, if the backend needs it.
  final String? requestId;
}

/// Response of an OTP request.
final class OtpChallenge {
  const OtpChallenge({this.requestId, this.resendAfter, this.expiresIn});

  factory OtpChallenge.fromJson(JsonMap json) => OtpChallenge(
    requestId: (json['requestId'] ?? json['request_id'] ?? json['challengeId'])
        ?.toString(),
    resendAfter: _seconds(
      json['resendAfter'] ?? json['resend_after'] ?? json['resendAfterSeconds'],
    ),
    expiresIn: _seconds(
      json['expiresIn'] ?? json['expires_in'] ?? json['expiresInSeconds'],
    ),
  );

  final String? requestId;

  /// Cooldown before the user may request another code.
  final Duration? resendAfter;
  final Duration? expiresIn;

  static Duration? _seconds(Object? v) =>
      v is num ? Duration(seconds: v.toInt()) : null;
}
