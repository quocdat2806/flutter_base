import 'package:connectivity_plus/connectivity_plus.dart';

import '../di/di.dart';

/// Device network status from the OS (Wi-Fi / mobile / none).
///
/// It does not probe the internet: a probe host can be blocked (hospital
/// intranets) and would add latency to every request. A network that is up
/// without internet surfaces as `NetworkFailure` from the real request.
abstract interface class NetworkInfo {
  Future<bool> get isConnected;

  /// Emits when the status changes.
  Stream<bool> get onStatusChange;
}

final class NetworkInfoImpl implements NetworkInfo {
  NetworkInfoImpl(this._connectivity);

  final Connectivity _connectivity;

  static bool _online(List<ConnectivityResult> r) =>
      !r.contains(ConnectivityResult.none) && r.isNotEmpty;

  @override
  Future<bool> get isConnected async =>
      _online(await _connectivity.checkConnectivity());

  @override
  Stream<bool> get onStatusChange =>
      _connectivity.onConnectivityChanged.map(_online).distinct();
}

/// Offline check for `NetworkModule.isOnline`. Needs `ConnectivityModule`.
Future<bool> isOnlineFromNetworkInfo() => getIt<NetworkInfo>().isConnected;
