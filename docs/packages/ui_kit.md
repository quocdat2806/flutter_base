# `ui_kit` — dùng trong app

Design system trên Material 3 + design token từ Figma: theme, token, asset dùng chung, component chia theo atomic (atoms / molecules / organisms), field form dựa trên `reactive_forms`.

Xem trực quan mọi component: chạy Widgetbook (`cd ui_kit/widgetbook && flutter run -d chrome`).

## Khai báo

```yaml
dependencies:
  ui_kit:
```

```dart
import 'package:ui_kit/ui_kit.dart';   // theme, token, asset, component
import 'package:ui_kit/widgets.dart';  // field form (ReactiveForm): text, password, date, dropdown
```

## 1. Theme

```dart
MaterialApp.router(
  theme: AppTheme.light(),
  // darkTheme: AppTheme.dark(),
  builder: (context, child) => GestureDetector(
    onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
    child: InAppKeyboardHost(child: child), // bắt buộc nếu dùng AppPasswordField (bàn phím riêng iOS)
  ),
);
```

## 2. Token — không hard-code màu, cỡ chữ, khoảng cách

```dart
final t = context.tokens;
Padding(
  padding: EdgeInsets.all(t.space.md),
  child: Text('Thông tin', style: t.text.title.copyWith(color: t.color.textPrimary)),
);
```

Ngoài ra: `context.colors` (ColorScheme), `context.textTheme`, `context.semanticColors`.

## 3. Asset dùng chung

Asset nằm trong package nên luôn truyền `package: AppAssets.package`:

```dart
Image.asset(AppImages.logo, package: AppAssets.package, height: 56);
const AppSvgIcon(AppSvgs.calendar, size: 20);
```

Asset chỉ một app dùng thì để trong `apps/<app>/assets/`.

## 4. Component

| Cấp | Component |
|---|---|
| Atoms | `AppButton` (`.tonal`, `.outlined`…, `isLoading`, `expanded`), `AppBadge`, `AppSvgIcon` |
| Molecules | `AppDialog.confirm / alert / custom`, `AppSnackbar.success / error / warning / info`, `AppEmptyState`, `AppListTile`, `AppGlassCard`, `AppPickerField` |
| Organisms | `AppBrandHeader`, `AppBottomNav`, `AppLoginScaffold`, `AppLoginForm` |
| Form (`widgets.dart`) | `ReactiveAppTextField`, `AppPasswordField`, `AppDateField`, `ReactiveAppDropdown`, `PasswordStrengthMeter`, `LabelInput` |

```dart
final ok = await AppDialog.confirm(
  context,
  title: 'Đăng xuất',
  message: 'Bạn có chắc muốn đăng xuất?',
  confirmLabel: 'Đăng xuất',
  isDestructive: true,
);

AppSnackbar.error(context, failure.displayMessage);

AppEmptyState(icon: Icons.error_outline, title: 'Không tải được', actionLabel: 'Thử lại', onAction: retry);

AppBrandHeader(title: 'Tài khoản', centerTitle: true, child: ListView(...));
```

## Lưu ý

- `ui_kit` không biết model nghiệp vụ, không gọi API. Widget cần model của backend → `booking_ui` hoặc app.
- Validator/regex dùng `package:utils` (xem [utils.md](utils.md)).
- Thêm component mới: thêm use case trong `ui_kit/widgetbook/lib/use_cases/` — test của widgetbook render toàn bộ và báo lỗi layout.
