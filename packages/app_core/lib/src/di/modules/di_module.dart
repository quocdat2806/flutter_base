import 'package:core/core.dart';

/// One group of registrations in [getIt]. Shared modules live in `app_core`;
/// each app adds its own (repositories, blocs...).
abstract interface class DIModule {
  Future<void> register(AppConfig config);
}
