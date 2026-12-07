# `repositories` — dùng trong app

Domain dùng chung của **một backend**: model, repository, mã lỗi — dùng bởi nhiều app (CSKH, bệnh nhân…). Mỗi domain là một library riêng.

Tham khảo chi tiết: [packages/repositories/README.md](../../packages/repositories/README.md).

## Khai báo

```yaml
dependencies:
  repositories:
```

Import cả gói hoặc chỉ domain cần:

```dart
import 'package:repositories/repositories.dart'; // tất cả + RepositoryMixin, backendShape, json converters
import 'package:repositories/identity.dart';     // AppUser, UserModel, sharedAuthEndpoints
import 'package:repositories/facility.dart';     // FacilityRepository, FacilityCodeInterceptor, Doctor/Specialty/Service
import 'package:repositories/appointment.dart';  // AppointmentRepository, AppointmentModel, TimeSlotModel, AppointmentStatus
import 'package:repositories/billing.dart';      // BillingErrorCodes
```

## Ba việc app phải làm

**1. Đăng ký lỗi + interceptor trong bootstrap:**

```dart
@override
AuthEndpoints get authEndpoints => sharedAuthEndpoints;

@override
List<Interceptor> get extraInterceptors => const [FacilityCodeInterceptor()];

@override
void registerErrors() => registerDomainErrors(); // hoặc chỉ XxxErrorCodes.register() của domain app dùng
```

**2. Đăng ký repository dùng chung trong `DIModule` của app** (package không tự đăng ký):

```dart
getIt
  ..registerLazySingleton<FacilityRepository>(() => FacilityRepositoryImpl(getIt()))
  ..registerLazySingleton<AppointmentRepository>(() => AppointmentRepositoryImpl(getIt()));
```

**3. Bloc phụ thuộc interface**, nhận qua constructor:

```dart
BlocProvider(
  create: (_) => CskhAppointmentListBloc(getIt(), getIt())..add(const CskhAppointmentListStarted()),
);
```

## Mở rộng trong app

**Model user riêng** — bọc `UserModel` và implement `AppUser` (xem `apps/patient/.../patient_user_model.dart`):

```dart
@Freezed(fromJson: false, toJson: false)
abstract class PatientUserModel with _$PatientUserModel implements AppUser {
  const factory PatientUserModel({required UserModel user, @Default('') String cccd}) = _PatientUserModel;

  factory PatientUserModel.fromJson(JsonMap json) =>
      PatientUserModel(user: UserModel.fromJson(json), cccd: json['cccd'] as String? ?? '');
}
```

**Repository riêng của app** — đặt trong `apps/<app>/lib/features/<feature>/data/`, dùng `RepositoryMixin` + `backendShape` giống package (ví dụ ở [api_client.md](api_client.md)).

**Extension cho model dùng chung** — đặt trong app (vd. `appointment_model_x.dart`), không sửa package cho logic chỉ một app cần.

## Khi nào đưa code vào package này

Chỉ khi ≥ 2 app dùng cùng endpoint/model. Thêm domain mới: tạo `src/<domain>/` (model, interface + `*Impl`, `<Domain>ErrorCodes.register()`), file `lib/<domain>.dart`, export trong `repositories.dart` và gọi `register()` trong `registerDomainErrors()`.

## Test

`package:repositories/testing.dart` có `JsonAdapter`, `apiWith()`, `ok()`, `page()` để giả response backend:

```dart
final adapter = JsonAdapter((o) => ok(page([{'id': 1}])));
final repo = CskhAppointmentRepositoryImpl(apiWith(adapter));
```
