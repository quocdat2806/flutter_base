# `core` — dùng trong app

Nền tảng thuần Dart: kiểu kết quả, lỗi, cấu hình, logger, phân trang. Mọi package khác đều phụ thuộc `core`.

Tham khảo chi tiết API: [packages/core/README.md](../../packages/core/README.md).

## Khai báo

```yaml
# apps/<app>/pubspec.yaml
dependencies:
  core:
```

```dart
import 'package:core/core.dart';
```

## Dùng cho việc gì

| Cần | Dùng |
|---|---|
| Đọc cấu hình build (`FLAVOR`, `API_BASE_URL`) | `AppConfig.fromEnvironment()` — chỉ gọi ở `main()` |
| Kiểu trả về của repository | `AsyncResult<T>` (= `Future<Either<Failure, T>>`) |
| Xử lý lỗi | `Failure` (sealed): `ServerFailure`, `NetworkFailure`, `UnauthorizedFailure`, `ValidationFailure`, `BusinessFailure`… |
| Câu thông báo lỗi cho người dùng | `failure.displayMessage`, `failure.shouldRetry` |
| Câu lỗi riêng của app | `ErrorMessages.register(fallbacks: {...})` |
| Danh sách phân trang | `Paginated<T>` + `PageLoadState<T>` |
| Log | biến toàn cục `log` (`log.d`, `log.w`, `log.e`) |
| Kiểu JSON | `JsonMap` |

## Ví dụ trong app

**1. Khởi động app** — `AppConfig` chỉ tạo một lần rồi truyền vào bootstrap:

```dart
void main() => CustomerSupportBootstrap().run(AppConfig.fromEnvironment());
```

```bash
flutter run --dart-define-from-file=env/dev.json
```

**2. Bloc nhận `AsyncResult` và map ra state** (không try/catch — repository không bao giờ throw):

```dart
final result = await _facilities.getFacilities(size: 100);
emit(state.copyWith(
  facilities: result.match(state.facilities.failed, state.facilities.loaded),
));
```

**3. `PageLoadState` cho danh sách có phân trang:**

```dart
emit(state.copyWith(list: state.list.loading()));      // trang đầu
emit(state.copyWith(list: state.list.loadingMore()));  // trang tiếp
emit(state.copyWith(list: state.list.appended(page))); // nối thêm trang
```

Trong UI: `state.list.status == LoadStatus.loading`, `state.list.data`, `state.list.failure?.displayMessage`.

**4. Mã lỗi riêng của app** (xem `apps/patient/lib/features/auth/data/patient_error_codes.dart`):

```dart
abstract final class PatientErrorCodes {
  static const otpInvalid = 'OTP_INVALID';
}

void registerPatientErrors() => ErrorMessages.register(
  fallbacks: {PatientErrorCodes.otpInvalid: 'Mã OTP không đúng'},
);
```

Rồi gọi trong hook `registerErrors()` của bootstrap (xem [app_core.md](app_core.md)).

**5. Hiển thị lỗi:**

```dart
Text(state.failure?.displayMessage ?? '')
if (state.failure?.shouldRetry ?? false) AppButton(label: 'Thử lại', ...)
```

## Lưu ý

- Không đọc `String.fromEnvironment` ở chỗ khác ngoài `AppConfig.fromEnvironment()`.
- `core` không được import Flutter — đừng thêm code UI vào đây.
