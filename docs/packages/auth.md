# `auth` — dùng trong app

Quản lý phiên đăng nhập: login (mật khẩu / OTP), lưu token an toàn, refresh token một luồng duy nhất, stream `AuthStatus`.

Tham khảo chi tiết: [packages/auth/README.md](../../packages/auth/README.md).

## Khai báo

```yaml
dependencies:
  auth:
```

```dart
import 'package:auth/auth.dart';
```

`AuthManager` được `AppBootstrap` tạo và đăng ký trong `getIt`; session được khôi phục trước khi app chạy. Trong UI, app hầu như chỉ làm việc qua `SessionBloc` / `LoginBloc` của `app_core` (xem [app_core.md](app_core.md)).

## App cần làm gì với `auth`

**1. Chọn endpoint đăng nhập** — override trong bootstrap. Các app dùng chung backend lấy `sharedAuthEndpoints` từ `repositories`:

```dart
@override
AuthEndpoints get authEndpoints => sharedAuthEndpoints;
```

**2. Tạo credentials khi submit form:**

```dart
context.read<LoginBloc>().add(
  LoginEvent.submitted(
    PasswordCredentials(
      username: PhoneFormatter.toLocal(phone),
      password: password,
    ),
  ),
);
```

Đăng nhập OTP dùng loại credentials OTP tương ứng trong package.

**3. API tài khoản riêng của app** (đăng ký, quên mật khẩu…) — viết trong app, dùng `ApiClient` và các kiểu của `auth` khi cần (xem `apps/patient/lib/features/auth/data/account_api.dart`).

## Lưu ý

- Không tự đọc/ghi token: `AuthManager` lo hết, `AuthInterceptor` tự gắn header và refresh khi 401.
- Đăng xuất: `SessionBloc.add(const SessionEvent.logoutRequested())` — không gọi thẳng `AuthManager.logout()` từ UI.
- Phân quyền app nào cho tài khoản nào đăng nhập là việc của backend; app chỉ hiển thị trạng thái `SessionUnauthenticated(rejected: true)`.
