import 'package:app_core/app_core.dart';
import 'package:core/core.dart';
import 'package:repositories/repositories.dart';

import '../features/appointment/data/cskh_appointment_repository.dart';
import '../features/appointment/data/cskh_appointment_repository_impl.dart';
import '../features/notification/data/notification_repository.dart';
import '../features/notification/data/notification_repository_impl.dart';

/// Repositories of this app: shared ones on the default backend format plus
/// the staff-only ones.
final class CustomerSupportRepoModule implements DIModule {
  const CustomerSupportRepoModule();

  @override
  Future<void> register(AppConfig config) async {
    getIt
      ..registerLazySingleton<FacilityRepository>(
        () => FacilityRepositoryImpl(getIt()),
      )
      ..registerLazySingleton<AppointmentRepository>(
        () => AppointmentRepositoryImpl(getIt()),
      )
      ..registerLazySingleton<CskhAppointmentRepository>(
        () => CskhAppointmentRepositoryImpl(getIt()),
      )
      ..registerLazySingleton<NotificationRepository>(
        () => NotificationRepositoryImpl(getIt()),
      );
  }
}
