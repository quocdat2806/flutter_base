import 'dart:async';

import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:telemetry/telemetry.dart';

/// Logs state changes (debug; state *types* only, never their content) and
/// sends bloc errors that are bugs to crash reporting, in every build.
class AppBlocObserver extends BlocObserver {
  const AppBlocObserver({this.crash});

  final CrashReportingService? crash;

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log.d(
      '${bloc.runtimeType}: ${change.currentState.runtimeType} → ${change.nextState.runtimeType}',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log.e('${bloc.runtimeType} failed', error: error, stackTrace: stackTrace);
    if (isBug(error)) {
      unawaited(
        crash?.recordError(error, stackTrace, reason: '${bloc.runtimeType}'),
      );
    }
    super.onError(bloc, error, stackTrace);
  }

  /// Expected failures (network, validation, 4xx, cancel) are not bugs.
  static bool isBug(Object error) =>
      error is! Failure || error is UnknownFailure || error is ParseFailure;
}
