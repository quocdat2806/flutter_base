# `telemetry` — dùng trong app

Analytics và crash reporting không phụ thuộc vendor. App chỉ nói chuyện với `AnalyticsService` / `CrashReportingService`; Firebase, Sentry… là adapter viết trong app.

Tham khảo chi tiết: [packages/telemetry/README.md](../../packages/telemetry/README.md).

## Khai báo

```yaml
dependencies:
  telemetry:
```

```dart
import 'package:telemetry/telemetry.dart';
```

`AppBootstrap` đã tạo hai service, đăng ký vào `getIt`, và tự gửi lỗi Flutter / lỗi không bắt được sang `CrashReportingService`. Ở bản debug mặc định có `LoggerAnalyticsProvider` in event ra console.

## Cắm vendor

Viết adapter trong app (không phải trong package), rồi trả về qua hook của bootstrap:

```dart
final class FirebaseAnalyticsProvider implements AnalyticsProvider {
  // gọi FirebaseAnalytics.instance.logEvent(...) trong các method
}

final class PatientBootstrap extends AppBootstrap {
  @override
  Future<void> onInit(AppConfig config) async {
    await Firebase.initializeApp(); // khởi tạo SDK vendor trước
  }

  @override
  List<AnalyticsProvider> get analyticsProviders => [FirebaseAnalyticsProvider()];

  @override
  List<CrashReporter> get crashReporters => [SentryCrashReporter()];
}
```

## Ghi event

```dart
final analytics = getIt<AnalyticsService>();
await analytics.logEvent(AnalyticsEvent.login(method: 'password'));
await analytics.track('appointment_confirmed', {'facility_id': id});
await analytics.logScreenView('appointment_detail');
```

```dart
final crash = getIt<CrashReportingService>();
await crash.setUserId(user.id.toString());
await crash.recordError(error, stack);
```

## Test

```dart
import 'package:telemetry/testing.dart'; // RecordingAnalyticsProvider, RecordingCrashReporter
```

## Lưu ý

- Không gửi PII (SĐT, CCCD, tên) vào tham số event.
- Lỗi đi qua `RepositoryMixin.safeCall` mà là bug (không phải `Failure`) đã được tự báo — không cần `recordError` lại.
