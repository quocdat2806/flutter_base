import 'package:core/core.dart';

/// Access/refresh token pair issued by the backend.
final class AuthTokens {
  const AuthTokens({
    required this.accessToken,
    this.refreshToken,
    this.expiresAt,
    this.refreshExpiresAt,
    this.tokenType = 'Bearer',
    this.user,
  });

  /// Accepts camelCase and snake_case keys. Expiry comes from a relative
  /// `expiresIn` / `refreshExpiresIn` (seconds, preferred: immune to a wrong
  /// device clock) or an absolute `expiresAt` / `refreshExpiresAt` (ISO-8601).
  ///
  /// Keycloak sends `refresh_expires_in: 0` for offline tokens (no expiry).
  factory AuthTokens.fromJson(JsonMap json, {DateTime? now}) {
    final access = json['accessToken'] ?? json['access_token'];
    if (access is! String || access.isEmpty) {
      throw const ParseFailure('Missing access token');
    }
    final at = (now ?? DateTime.now()).toUtc();
    return AuthTokens(
      accessToken: access,
      refreshToken: (json['refreshToken'] ?? json['refresh_token']) as String?,
      tokenType:
          (json['tokenType'] ?? json['token_type']) as String? ?? 'Bearer',
      user: json['user'] as JsonMap?,
      expiresAt: _expiry(
        at,
        json['expiresIn'] ?? json['expires_in'],
        json['expiresAt'] ?? json['expires_at'],
      ),
      refreshExpiresAt: _expiry(
        at,
        json['refreshExpiresIn'] ?? json['refresh_expires_in'],
        json['refreshExpiresAt'] ?? json['refresh_expires_at'],
      ),
    );
  }

  static DateTime? _expiry(DateTime now, Object? seconds, Object? iso) =>
      switch ((seconds, iso)) {
        (final num s, _) when s > 0 => now.add(Duration(seconds: s.toInt())),
        (final num _, _) => null,
        (_, final String v) => DateTime.tryParse(v)?.toUtc(),
        _ => null,
      };

  final String accessToken;
  final String? refreshToken;

  /// UTC expiry of [accessToken], when known.
  final DateTime? expiresAt;

  /// UTC expiry of [refreshToken] (end of the server session), when known.
  final DateTime? refreshExpiresAt;
  final String tokenType;

  /// Raw profile some backends return with the tokens (e.g. `data.user` of
  /// login / refresh). Persisted with the tokens so the session restores
  /// without a network call; parsed by the app layer.
  final JsonMap? user;

  AuthTokens withUser(JsonMap? user) => AuthTokens(
    accessToken: accessToken,
    refreshToken: refreshToken,
    expiresAt: expiresAt,
    refreshExpiresAt: refreshExpiresAt,
    tokenType: tokenType,
    user: user,
  );

  /// A refresh token exists and has not expired.
  bool canRefreshAt([DateTime? now]) {
    if (refreshToken == null || refreshToken!.isEmpty) return false;
    final exp = refreshExpiresAt;
    return exp == null || (now ?? DateTime.now()).toUtc().isBefore(exp);
  }

  bool get canRefresh => canRefreshAt();

  /// `true` if the token expires within [leeway] from [now].
  bool isExpired({
    Duration leeway = const Duration(seconds: 30),
    DateTime? now,
  }) {
    final exp = expiresAt;
    if (exp == null) return false;
    return !(now ?? DateTime.now()).toUtc().add(leeway).isBefore(exp);
  }

  JsonMap toJson() => {
    'accessToken': accessToken,
    if (refreshToken != null) 'refreshToken': refreshToken,
    if (expiresAt != null) 'expiresAt': expiresAt!.toIso8601String(),
    if (refreshExpiresAt != null)
      'refreshExpiresAt': refreshExpiresAt!.toIso8601String(),
    'tokenType': tokenType,
    if (user != null) 'user': user,
  };

  /// Keeps the old refresh token (and its expiry) when the server rotates
  /// only the access token.
  AuthTokens mergeWith(AuthTokens fresh) => AuthTokens(
    accessToken: fresh.accessToken,
    refreshToken: fresh.refreshToken ?? refreshToken,
    expiresAt: fresh.expiresAt,
    refreshExpiresAt: fresh.refreshToken != null
        ? fresh.refreshExpiresAt
        : refreshExpiresAt,
    tokenType: fresh.tokenType,
    user: fresh.user ?? user,
  );

  @override
  bool operator ==(Object other) =>
      other is AuthTokens &&
      other.accessToken == accessToken &&
      other.refreshToken == refreshToken &&
      other.expiresAt == expiresAt;

  @override
  int get hashCode => Object.hash(accessToken, refreshToken, expiresAt);

  @override
  String toString() =>
      'AuthTokens(expiresAt: $expiresAt, '
      'canRefresh: $canRefresh)'; // never print token values
}
