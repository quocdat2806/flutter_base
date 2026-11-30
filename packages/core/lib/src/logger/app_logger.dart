import 'package:logger/logger.dart';

/// The app-wide logger. Disabled by `AppLogger.init(enabled: false)`
/// (`AppBootstrap` does it in release builds).
final AppLogger log = ConsoleLogger();

/// Logging contract. Implement it in tests to capture messages.
abstract interface class AppLogger {
  void d(String message);
  void i(String message);
  void w(String message);
  void e(String message, {Object? error, StackTrace? stackTrace});

  static bool _enabled = true;

  /// Whether [ConsoleLogger] prints anything.
  static bool get enabled => _enabled;

  static void init({bool enabled = true}) {
    _enabled = enabled;
    if (!enabled) Logger.level = Level.off;
  }
}

/// Pretty console output (debug builds).
final class ConsoleLogger implements AppLogger {
  ConsoleLogger()
    : _logger = Logger(
        printer: PrettyPrinter(
          methodCount: 0,
          errorMethodCount: 5,
          lineLength: 80,
          dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
        ),
      );

  final Logger _logger;

  @override
  void d(String message) {
    if (AppLogger.enabled) _logger.d(message);
  }

  @override
  void i(String message) {
    if (AppLogger.enabled) _logger.i(message);
  }

  @override
  void w(String message) {
    if (AppLogger.enabled) _logger.w(message);
  }

  @override
  void e(String message, {Object? error, StackTrace? stackTrace}) {
    if (AppLogger.enabled) {
      _logger.e(message, error: error, stackTrace: stackTrace);
    }
  }
}
