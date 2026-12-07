# `api_client` — dùng trong app

Client HTTP (Dio) đã cấu hình sẵn: gắn token, tự refresh, retry, log (che thông tin nhạy cảm), map mọi lỗi sang `Failure` của `core`.

Tham khảo chi tiết: [packages/api_client/README.md](../../packages/api_client/README.md).

## Khai báo

```yaml
dependencies:
  api_client:
```

```dart
import 'package:api_client/api_client.dart';
```

App **không tự tạo** `ApiClient`: `AppBootstrap` đã đăng ký một instance trong `getIt` với `baseUrl` lấy từ `AppConfig`. Repository nhận nó qua constructor.

## API hay dùng

| API | Dùng cho |
|---|---|
| `ApiClient.get / post / put / patch / delete` | Gọi REST, tham số `query`, `data`, `decoder` |
| `ApiClient.upload / download` | File (`FormData`, `MultipartFile`) |
| `ApiClient.guard(() => ...)` | Bọc call Retrofit để có cùng cách map lỗi |
| `Decoders.object / list / paginated / none` | Parse body |
| `ResponseShape` (`backendShape` ở `repositories`) | Bóc envelope `{code, success, data}` và query phân trang |
| `Interceptor` | Thêm interceptor riêng của app |

## Ví dụ trong app

**Repository riêng của app** (`apps/customer_support/.../cskh_appointment_repository_impl.dart`):

```dart
final class CskhAppointmentRepositoryImpl
    with RepositoryMixin
    implements CskhAppointmentRepository {
  CskhAppointmentRepositoryImpl(this._api, {this.shape = backendShape});

  final ApiClient _api;
  final ResponseShape shape;

  @override
  AsyncResult<Paginated<AppointmentModel>> getAppointments({int page = 1, int size = 20}) =>
      safeCall(() => _api.get(
            'cskh/appointments',
            query: {...shape.pageQuery(page: page, size: size)},
            decoder: shape.page(AppointmentModel.fromJson),
          ));

  @override
  AsyncResult<List<StaffOptionModel>> getStaff() => safeCall(
        () => _api.get('cskh/staff', decoder: shape.list(StaffOptionModel.fromJson)),
      );
}
```

- `safeCall` (từ `RepositoryMixin`, package `repositories`) biến lỗi thành `Left(Failure)` — repository không bao giờ throw.
- Endpoint gom vào một class `XxxEndpoints` để dễ đổi theo hợp đồng backend.

**Interceptor riêng của app** (`apps/patient/.../consent_required_interceptor.dart`), cắm qua hook `extraInterceptors` của bootstrap:

```dart
final class ConsentRequiredInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (defaultErrorBodyParser(err.response?.data).code == 'CONSENT_REQUIRED') {
      _onConsentRequired?.call();
    }
    handler.next(err);
  }
}
```

```dart
@override
List<Interceptor> get extraInterceptors => [
  const FacilityCodeInterceptor(),
  ConsentRequiredInterceptor(onConsentRequired: ...),
];
```

## Lưu ý

- Không bắt `DioException` trong bloc/UI — lỗi đã thành `Failure` khi ra khỏi repository.
- Header mặc định cho mọi request: override `defaultHeaders` trong bootstrap. Body lỗi khác chuẩn: override `errorBodyParser`.
- Log mạng bật mặc định ở dev/staging (`AppConfig.enableNetworkLogs`).
