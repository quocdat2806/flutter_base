/// Flutter-side foundation shared by every app.
///
/// `core` stays pure Dart; anything that needs Flutter or flutter_bloc and is
/// common to all apps (bootstrap, dependency wiring, shared blocs) lives here.
library;

export 'src/blocs/login/login_bloc.dart';
export 'src/blocs/session/session_bloc.dart';
export 'src/blocs/theme/theme_mode_bloc.dart';
export 'src/bootstrap/app_bootstrap.dart';
export 'src/cache/app_network_image.dart';
export 'src/cache/dio_file_service.dart';
export 'src/cache/file_cache_service.dart';
export 'src/cache/private_file_cache.dart';
export 'src/cache/session_cache_guard.dart';
export 'src/di/di.dart';
export 'src/di/injection.dart';
export 'src/di/modules/auth_module.dart';
export 'src/di/modules/cache_module.dart';
export 'src/di/modules/connectivity_module.dart';
export 'src/di/modules/di_module.dart';
export 'src/di/modules/network_module.dart';
export 'src/di/modules/storage_module.dart';
export 'src/navigation/session_redirect.dart';
export 'src/navigation/stream_listenable.dart';
export 'src/network/network_info.dart';
export 'src/observers/app_bloc_observer.dart';
