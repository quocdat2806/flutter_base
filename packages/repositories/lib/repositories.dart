/// Data layer shared by the apps of one backend, one folder per domain.
///
/// Import a single domain (`package:repositories/identity.dart`) or all of
/// them through this file. Repositories always return `AsyncResult` and never
/// throw.
///
/// Add a domain: create `src/<domain>/` (models, repository interface +
/// `*Impl`, `<Domain>ErrorCodes` with `register()`), a `lib/<domain>.dart`
/// library, export it here and call its `register()` in
/// [registerDomainErrors].
library;

import 'appointment.dart';
import 'billing.dart';
import 'facility.dart';
import 'identity.dart';

export 'appointment.dart';
export 'billing.dart';
export 'facility.dart';
export 'identity.dart';
export 'src/base/backend_format.dart';
export 'src/base/json_converters.dart';
export 'src/base/repository_mixin.dart';

/// Registers the error messages / retry flags of every domain. Apps that use
/// only some domains call their `XxxErrorCodes.register()` instead.
void registerDomainErrors() {
  AppointmentErrorCodes.register();
  BillingErrorCodes.register();
  FacilityErrorCodes.register();
  IdentityErrorCodes.register();
}
