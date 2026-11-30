import 'package:api_client/api_client.dart';
import 'package:core/core.dart';

import '../models/auth_tokens.dart';
import '../models/credentials.dart';

/// Remote data source for authentication. Implementations throw
/// [Failure]s.
abstract interface class AuthApi {
  Future<AuthTokens> login(LoginCredentials credentials);
  Future<AuthTokens> refresh(String refreshToken);

  /// Revokes the refresh token server-side (best effort).
  Future<void> logout({String? refreshToken});
}

/// An [AuthApi] that can also send a one-time password. Backends without OTP
/// (staff SSO, PIN) implement only [AuthApi].
abstract interface class OtpAuthApi implements AuthApi {
  Future<OtpChallenge> requestOtp(String phone);
}

/// Endpoint paths and body / response keys – override per backend.
final class AuthEndpoints {
  const AuthEndpoints({
    this.requestOtp = '/auth/otp/request',
    this.loginPassword = '/auth/login',
    this.loginOtp = '/auth/otp/verify',
    this.refresh = '/auth/refresh',
    this.logout = '/auth/logout',
    this.envelopeKey,
    this.tokensKey,
    this.userKey,
    this.usernameKey = 'username',
    this.passwordKey = 'password',
    this.phoneKey = 'phone',
    this.otpKey = 'otp',
    this.requestIdKey = 'requestId',
    this.refreshTokenKey = 'refreshToken',
    this.loginExtras = const {},
  });

  final String requestOtp;
  final String loginPassword;
  final String loginOtp;
  final String refresh;
  final String logout;

  /// Set to `'data'` if responses are wrapped as `{ "data": {...} }`.
  final String? envelopeKey;

  /// Key of the token object inside the (unwrapped) body, when nested.
  final String? tokensKey;

  /// Key of the user profile returned next to the tokens, if any.
  final String? userKey;

  /// Request body keys.
  final String usernameKey;
  final String passwordKey;
  final String phoneKey;
  final String otpKey;
  final String requestIdKey;
  final String refreshTokenKey;

  /// Extra fields merged into every login body, e.g. `{'type': 'STAFF'}` so
  /// the backend can reject accounts that do not belong to this app.
  final Map<String, Object?> loginExtras;

  AuthEndpoints copyWith({
    String? requestOtp,
    String? loginPassword,
    String? loginOtp,
    String? refresh,
    String? logout,
    String? envelopeKey,
    String? tokensKey,
    String? userKey,
    String? usernameKey,
    String? passwordKey,
    String? phoneKey,
    String? otpKey,
    String? requestIdKey,
    String? refreshTokenKey,
    Map<String, Object?>? loginExtras,
  }) => AuthEndpoints(
    requestOtp: requestOtp ?? this.requestOtp,
    loginPassword: loginPassword ?? this.loginPassword,
    loginOtp: loginOtp ?? this.loginOtp,
    refresh: refresh ?? this.refresh,
    logout: logout ?? this.logout,
    envelopeKey: envelopeKey ?? this.envelopeKey,
    tokensKey: tokensKey ?? this.tokensKey,
    userKey: userKey ?? this.userKey,
    usernameKey: usernameKey ?? this.usernameKey,
    passwordKey: passwordKey ?? this.passwordKey,
    phoneKey: phoneKey ?? this.phoneKey,
    otpKey: otpKey ?? this.otpKey,
    requestIdKey: requestIdKey ?? this.requestIdKey,
    refreshTokenKey: refreshTokenKey ?? this.refreshTokenKey,
    loginExtras: loginExtras ?? this.loginExtras,
  );
}

/// REST implementation on top of [ApiClient].
///
/// Every call is marked `requiresAuth: false` so the [AuthInterceptor] does
/// not try to refresh while refreshing.
final class RestAuthApi implements OtpAuthApi {
  const RestAuthApi(this._client, {this.endpoints = const AuthEndpoints()});

  final ApiClient _client;
  final AuthEndpoints endpoints;

  static final _public = apiOptions(requiresAuth: false);

  ResponseDecoder<T> _decoder<T>(FromJson<T> fromJson) {
    final inner = Decoders.object(fromJson);
    final key = endpoints.envelopeKey;
    return key == null ? inner : Decoders.enveloped(inner, key: key);
  }

  AuthTokens _tokens(Object? data) {
    final body = _decoder<JsonMap>((json) => json)(data);
    final tokensKey = endpoints.tokensKey;
    final userKey = endpoints.userKey;
    final tokens = AuthTokens.fromJson(
      tokensKey == null ? body : body[tokensKey] as JsonMap,
    );
    return userKey == null
        ? tokens
        : tokens.withUser(body[userKey] as JsonMap?);
  }

  @override
  Future<OtpChallenge> requestOtp(String phone) => _client.post(
    endpoints.requestOtp,
    data: {endpoints.phoneKey: phone},
    options: _public,
    decoder: _decoder(OtpChallenge.fromJson),
  );

  @override
  Future<AuthTokens> login(LoginCredentials credentials) => _client.post(
    switch (credentials) {
      PasswordCredentials() => endpoints.loginPassword,
      OtpCredentials() => endpoints.loginOtp,
    },
    data: {
      ...endpoints.loginExtras,
      ...switch (credentials) {
        PasswordCredentials(:final username, :final password) => {
          endpoints.usernameKey: username,
          endpoints.passwordKey: password,
        },
        OtpCredentials(:final phone, :final otp, :final requestId) => {
          endpoints.phoneKey: phone,
          endpoints.otpKey: otp,
          endpoints.requestIdKey: ?requestId,
        },
      },
    },
    options: _public,
    decoder: _tokens,
  );

  @override
  Future<AuthTokens> refresh(String refreshToken) => _client.post(
    endpoints.refresh,
    data: {endpoints.refreshTokenKey: refreshToken},
    options: _public,
    decoder: _tokens,
  );

  @override
  Future<void> logout({String? refreshToken}) => _client.post<void>(
    endpoints.logout,
    data: {endpoints.refreshTokenKey: ?refreshToken},
    decoder: Decoders.none,
  );
}
