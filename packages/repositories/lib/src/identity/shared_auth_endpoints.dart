import 'package:auth/auth.dart';

/// Auth endpoints of the shared backend, used by every app:
/// `{ "data": { "auth": {...tokens}, "user": {...} } }`, login body
/// `{ phone, password }`.
const sharedAuthEndpoints = AuthEndpoints(
  refresh: 'auth/refresh',
  loginPassword: 'auth/login',
  logout: 'auth/logout',
  requestOtp: 'auth/otp/request',
  loginOtp: 'auth/otp/verify',
  envelopeKey: 'data',
  tokensKey: 'auth',
  userKey: 'user',
  usernameKey: 'phone',
);
