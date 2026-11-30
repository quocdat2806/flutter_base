# repositories

The **shared domain of one backend**: what several apps of that backend
(patient, customer support, doctor, nurse...) all use. Anything only one app
needs stays in that app.

```
platform packages (core, api_client, auth, storage...)   no business, no backend
            ▲
repositories  ── this backend's domains: models, repositories, error codes
            ▲
apps          ── app-only screens, models (PatientUserModel...), repositories
```

Another backend / project gets its own package like this one; the platform
packages do not change.

## Layout: one folder and one library per domain

```
lib/
  repositories.dart          all domains + RepositoryMixin + LenientDateTimeConverter + registerDomainErrors()
  identity.dart              AppUser, UserModel, sharedAuthEndpoints, IdentityErrorCodes
  facility.dart              FacilityCodeInterceptor, FacilityErrorCodes
  appointment.dart           AppointmentErrorCodes
  billing.dart               BillingErrorCodes
  src/<domain>/              models, repository interface + *Impl, error codes
  src/base/repository_mixin.dart, json_converters.dart
```

Import one domain (`package:repositories/facility.dart`) or everything
(`package:repositories/repositories.dart`).

## Wiring in an app

```dart
final class PatientBootstrap extends AppBootstrap {
  @override
  AuthEndpoints get authEndpoints => sharedAuthEndpoints;

  @override
  List<Interceptor> get extraInterceptors => [const FacilityCodeInterceptor()];

  @override
  void registerErrors() {
    registerDomainErrors();        // or only the domains this app uses
    registerPatientErrors();       // app-only codes
  }
}
```

## Domains today

| Domain | Content |
|---|---|
| `identity` | `AppUser` (interface every app user implements), `UserModel` (fields every account has), `sharedAuthEndpoints` (login / refresh of this backend), CCCD / PID-link error codes |
| `facility` | multi-facility: `FacilityCodeInterceptor`, `TENANT_*` codes, `shouldReloadFacilities`, `requiresFacilityLink` |
| `appointment` | slot / duplicate / MICOM push codes, `isSlotConflict` |
| `billing` | e-invoice codes (never retried) |

Repositories of each domain (doctors, appointments, results...) are added
here as they are migrated.

## Users: `AppUser` + composition

`UserModel` holds only what every account returns. An app with more data
wraps it instead of extending it:

```dart
@Freezed(fromJson: false, toJson: false)
abstract class PatientUserModel with _$PatientUserModel implements AppUser {
  const factory PatientUserModel({
    required UserModel user,
    @Default([]) List<FacilityLinkModel> facilityLinks,
  }) = _PatientUserModel;
  const PatientUserModel._();

  factory PatientUserModel.fromJson(JsonMap json) => PatientUserModel(
    user: UserModel.fromJson(json),
    facilityLinks: _parseLinks(json['facilityLinks']),
  );

  @override
  String get fullName => user.fullName;
  // ...other AppUser getters delegate to user
}
```

Shared widgets and blocs take an `AppUser`, so they accept any app's user.
`id` is a `String?`: `7` and `"7"` both become `"7"`. Dates (`dob`,
`createdAt`) use `LenientDateTimeConverter`: ISO-8601, `dd/MM/yyyy` or epoch
ms; anything else reads as `null` instead of failing the whole user (which
would sign the account out).

## Facility header

The facility code is sent **per request**, not globally:

```dart
_api.get(
  'results/$id',
  options: apiOptions(extra: FacilityCodeInterceptor.extra(facilityCode)),
);
```

`FacilityCodeInterceptor.forRegserid(code, regserid)` derives the code from a
MICOM `regserid` (`S006...` → `S006`) when it is not known.

## Error codes per domain

Each domain owns its codes and registers their text and retry flags once:

```dart
abstract final class AppointmentErrorCodes {
  static const slotFull = 'SLOT_FULL';
  static bool isSlotConflict(String? code) => ...;

  static void register() {
    ErrorMessages.register(fallbacks: {slotFull: 'Ca này đã đủ chỗ...'});
    ErrorCodes.retryCodes.add(...);
    ErrorCodes.nonRetryableCodes.addAll(...);
  }
}
```

Blocs branch on them: `if (AppointmentErrorCodes.isSlotConflict(f.errorCode)) reloadSlots();`.

## Writing a repository

```dart
abstract interface class DoctorRepository {
  AsyncResult<Paginated<DoctorModel>> list({int page = 1});
}

final class DoctorRepositoryImpl with RepositoryMixin implements DoctorRepository {
  DoctorRepositoryImpl(this._api, this._cache);
  final ApiClient _api;
  final JsonCache _cache;

  @override
  AsyncResult<Paginated<DoctorModel>> list({int page = 1}) => safeCall(
    () => _api.get(
      'doctors',
      query: {'page': page},
      decoder: Decoders.paginated(DoctorModel.fromJson),
    ),
  );
}
```

`safeCall` turns any thrown error into `Left(Failure)`: `ApiClient` already
maps HTTP errors; anything else becomes `UnknownFailure`. Repositories never
throw.

Bugs are not lost: a non-`Failure` error (bad cast, null check) is also
sent, with its stack trace, to `UnexpectedErrors` (core), which `AppBootstrap`
wires to crash reporting. A response that no longer matches the model is
reported by `ApiClient` where the `ParseFailure` is created, so `safeCall`
does not report it again. Expected failures (network, 4xx, validation) are
never sent.

## Adding a domain

1. `lib/src/<domain>/`: models (freezed + json_serializable), repository
   interface + `*Impl`, `<Domain>ErrorCodes` with `register()`.
2. `lib/<domain>.dart` exporting them.
3. Export it from `repositories.dart` and call its `register()` in
   `registerDomainErrors()`.

## Testing

Pure Dart: no Flutter SDK or plugin dependency.

```bash
cd packages/repositories && fvm flutter test
```
