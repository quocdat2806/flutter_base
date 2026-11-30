import 'package:api_client/api_client.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';

import '../di.dart';
import 'di_module.dart';

/// [AuthManager] wired into the [ApiClient] as its token provider.
/// Needs [StorageModule] and [NetworkModule] registered first.
final class AuthModule implements DIModule {
  const AuthModule({this.endpoints = const AuthEndpoints(), this.createApi});

  /// Used by the default [RestAuthApi].
  final AuthEndpoints endpoints;

  /// Replaces [RestAuthApi], e.g. SSO, badge or PIN login.
  final AuthApi Function(ApiClient api)? createApi;

  @override
  Future<void> register(AppConfig config) async {
    final api = getIt<ApiClient>();
    final auth = AuthManager(
      api: createApi?.call(api) ?? RestAuthApi(api, endpoints: endpoints),
      storage: SecureTokenStorage(getIt<SecureStorage>()),
    );
    api.setTokenProvider(auth);
    getIt.registerSingleton<AuthManager>(auth, dispose: (a) => a.dispose());
  }
}
