# `utils` — dùng trong app

Helper thuần Dart, không có logic nghiệp vụ: extension, validator, formatter, debounce.

Tham khảo chi tiết: [packages/utils/README.md](../../packages/utils/README.md).

## Khai báo

```yaml
dependencies:
  utils:
```

```dart
import 'package:utils/utils.dart';
```

## API hay dùng

| Nhóm | API |
|---|---|
| Validator form | `Validators.required()`, `.vnPhone()`, `.email()`, `.otp()`, `.password()`, `.minLength(n)`, `.compose([...])`, `.optional(v)` |
| Câu thông báo chuẩn | `InputMessages.phoneRequired`, `InputMessages.phoneInvalid`… |
| Số điện thoại VN | `PhoneFormatter.toLocal()`, `.toE164()`, `.display()`, `.isValidVnMobile()` |
| Ngày giờ | `DateFormatter.date()` (dd/MM/yyyy), `.time()`, `.dateTime()`, `.apiDate()` (yyyy-MM-dd), `.relative()` |
| Tiền | `CurrencyFormatter.vnd()`, `.plain()`, `.compact()`, `.parse()` |
| Chuỗi | `s.isBlank`, `s.withoutDiacritics`, `s.searchable`, `s.initials()`, `s.masked()`, `s.ellipsis(n)` |
| Bất đồng bộ | `Debouncer`, `Throttler`, `retry()` |
| Regex dùng chung | `AppRegex` |

## Ví dụ trong app

**Validate form đăng nhập** (`apps/customer_support/.../login_page.dart`):

```dart
usernameValidator: Validators.compose([
  Validators.required(message: InputMessages.phoneRequired),
  Validators.vnPhone(message: InputMessages.phoneInvalid),
]),
passwordValidator: Validators.required(message: 'Vui lòng nhập mật khẩu'),
```

**Chuẩn hoá SĐT trước khi gửi API, hiển thị đẹp khi xem:**

```dart
PasswordCredentials(username: PhoneFormatter.toLocal(phone), password: password);
Text(PhoneFormatter.display(user.phone));
```

**Query ngày trong repository:**

```dart
query: {'date': DateFormatter.apiDate(from)},
```

**Debounce ô tìm kiếm:**

```dart
final _debouncer = Debouncer(); // mặc định 400ms
onChanged: (q) => _debouncer.run(() => bloc.add(SearchChanged(q))),
// nhớ _debouncer.dispose() trong dispose()
```

## Lưu ý

- Tìm kiếm tiếng Việt không dấu: so sánh `a.searchable.contains(b.searchable)`.
- Validator trả về `String?` (null = hợp lệ), dùng được cho cả `TextFormField` lẫn các field trong `ui_kit`.
