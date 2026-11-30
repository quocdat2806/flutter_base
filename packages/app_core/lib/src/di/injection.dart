import 'package:core/core.dart';

import 'di.dart';
import 'modules/di_module.dart';

abstract final class Injection {
  /// Registers [config], then every module in order (order matters: later
  /// modules read what earlier ones registered).
  static Future<void> init(AppConfig config, List<DIModule> modules) async {
    getIt.registerSingleton<AppConfig>(config);
    for (final module in modules) {
      await module.register(config);
    }
  }

  static Future<void> reset() => getIt.reset();
}
