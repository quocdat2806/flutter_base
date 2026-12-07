# `storage` — dùng trong app

Lưu trữ cục bộ: key-value (`shared_preferences`), bí mật (Keychain/Keystore), DB quan hệ (`sqflite`), cache JSON.

Tham khảo chi tiết: [packages/storage/README.md](../../packages/storage/README.md).

## App thường KHÔNG cần khai báo trực tiếp

`AppBootstrap` (package `app_core`) đã tạo sẵn và đăng ký vào `getIt`:

| Interface | Đăng ký sẵn | Dùng cho |
|---|---|---|
| `StorageService` | `SharedPreferencesStorageService` | Cài đặt, cờ, giá trị nhỏ |
| `SecureStorage` | `SecureStorageService` | Token, dữ liệu nhạy cảm |
| `CacheStore` | `MemoryCacheStore` | Cache trong bộ nhớ |
| `JsonCache` | — | Cache response JSON có chính sách hết hạn |

Các key được tự gắn tiền tố `namespace` của app (vd. `cskh`, `patient`) nên hai app không đè dữ liệu của nhau.

Chỉ cần khai báo `storage` trong `pubspec.yaml` của app khi app tự dùng `DatabaseService` / `SqfliteDatabaseService` hoặc kiểu riêng của package (`CachePolicy`, `JsonCache`):

```yaml
dependencies:
  storage:
```

## Ví dụ trong app

**Đọc/ghi một cài đặt** — luôn phụ thuộc interface, lấy từ `getIt`:

```dart
final prefs = getIt<StorageService>();
await prefs.set('onboarding_done', true);
final done = await prefs.get<bool>('onboarding_done') ?? false;
await prefs.setJson('last_filter', filter.toJson()); // getJson / remove / containsKey
```

Key dùng chung nên khai báo trong `StorageKeys` (package `core`) hoặc một file hằng số của app, không viết chuỗi rời rạc.

**Lưu dữ liệu nhạy cảm:**

```dart
await getIt<SecureStorage>().set('pin_hash', hash); // cùng API với StorageService
```

**Repository của app cần DB riêng** — đăng ký trong `DIModule` của app:

```dart
final class PatientDbModule implements DIModule {
  const PatientDbModule();

  @override
  Future<void> register(AppConfig config) async {
    getIt.registerSingleton<DatabaseService>(
      await SqfliteDatabaseService.open(
        name: 'patient.db',
        version: 1,
        onCreate: (db, version) async { /* CREATE TABLE ... */ },
      ),
    );
  }
}
```

## Lưu ý

- Token đăng nhập do `auth` tự lưu — app không tự ghi token.
- Khi đăng xuất, `SessionCacheGuard` (app_core) tự xoá cache của tài khoản; nếu app có DB riêng chứa dữ liệu người dùng thì phải xoá DB đó khi đăng xuất (`SqfliteDatabaseService.deleteDatabase(name)`).
- Test: dùng implementation thật với mock của plugin (`InMemorySharedPreferencesAsync`, `FlutterSecureStorage.setMockInitialValues`).
