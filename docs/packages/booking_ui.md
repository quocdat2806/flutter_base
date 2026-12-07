# `booking_ui` — dùng trong app

Widget đặt lịch dùng chung giữa các app cùng backend: chọn giờ khám, field thông tin bệnh nhân, badge trạng thái lịch hẹn, bloc danh mục đặt lịch. Phụ thuộc `repositories` + `ui_kit`.

## Khai báo

```yaml
dependencies:
  booking_ui:
  flutter_localizations:
    sdk: flutter
```

```dart
import 'package:booking_ui/booking_ui.dart';
```

**Bắt buộc** thêm delegate bản dịch (có sẵn tiếng Việt và tiếng Anh):

```dart
MaterialApp.router(
  locale: const Locale('vi'),
  supportedLocales: const [Locale('vi'), Locale('en')],
  localizationsDelegates: const [
    ...GlobalMaterialLocalizations.delegates,
    BookingLocalizations.delegate,
  ],
);
```

## Thành phần

| Thành phần | Dùng cho |
|---|---|
| `TimeSlotSelector` + `SlotPeriodGroup.group(slots)` | Lưới chọn giờ khám chia theo buổi |
| `AppointmentStatusBadge.of(appointment)` | Badge trạng thái lịch hẹn |
| `StaffBookedBadge` | Đánh dấu lịch do nhân viên đặt |
| `AppointmentDisplayStatus` + `.label(BookingLocalizations.of(context))` | Text trạng thái |
| `PatientInfoFields` | Field họ tên + SĐT trong `ReactiveForm` |
| `BookingCatalogBloc` | Luồng chọn cơ sở → chuyên khoa → dịch vụ → bác sĩ → ngày → giờ |

## Ví dụ

**Chọn giờ** (`apps/customer_support/.../cskh_appointment_reschedule_page.dart`):

```dart
TimeSlotSelector(
  groups: SlotPeriodGroup.group(slots.items),
  selectedSlot: s.selectedSlot,
  onSlotSelected: (slot) => bloc.add(CskhRescheduleEvent.slotSelected(slot)),
  isLoading: slots.status == LoadStatus.loading,
  showBookedCount: false,
);
```

**Badge trạng thái trong card:**

```dart
AppointmentStatusBadge.of(item),
```

**Luồng đặt lịch đầy đủ:**

```dart
BlocProvider(
  create: (_) => BookingCatalogBloc(getIt<FacilityRepository>(), getIt<AppointmentRepository>())
    ..add(const BookingCatalogEvent.started()),
);
// rồi add facilitySelected / specialtySelected / serviceSelected / doctorSelected / dateSelected / slotSelected
```

App phải đăng ký `FacilityRepository` và `AppointmentRepository` trong `DIModule` (xem [repositories.md](repositories.md)).

**Field bệnh nhân trong form:**

```dart
ReactiveForm(
  formGroup: FormGroup({
    'fullName': FormControl<String>(),
    'phone': FormControl<String>(),
  }),
  child: const PatientInfoFields(),
);
```

## Lưu ý

- Widget chỉ dành cho nghiệp vụ đặt lịch dùng chung; widget thuần giao diện (không biết model) thuộc `ui_kit`.
- Sửa bản dịch trong `packages/booking_ui/lib/src/l10n/*.arb` rồi `flutter gen-l10n` (package bật `generate: true`).
