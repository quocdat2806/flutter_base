import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:core/core.dart';

import '../../network/network_info.dart';
import '../di.dart';
import 'di_module.dart';

/// Registers [NetworkInfo] (connectivity_plus).
final class ConnectivityModule implements DIModule {
  const ConnectivityModule();

  @override
  Future<void> register(AppConfig config) async {
    getIt.registerSingleton<NetworkInfo>(NetworkInfoImpl(Connectivity()));
  }
}
