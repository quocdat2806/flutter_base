/// Where code that turns an error into a value (a `Failure`) reports errors
/// that are bugs, so they are not lost.
///
/// Repositories return `Left(Failure)` instead of throwing, so a cast error
/// or a broken backend contract never reaches the global error handlers.
/// They call [report]; `AppBootstrap` points [handler] at crash reporting.
abstract final class UnexpectedErrors {
  /// Receives every reported error. `null` (default, tests): ignored.
  static void Function(Object error, StackTrace stackTrace)? handler;

  static void report(Object error, StackTrace stackTrace) =>
      handler?.call(error, stackTrace);
}
