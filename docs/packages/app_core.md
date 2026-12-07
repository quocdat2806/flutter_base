# `app_core` — dùng trong app

Nền tảng phía Flutter dùng chung cho mọi app: `AppBootstrap` (composition root), DI (`getIt`, `DIModule`), bloc dùng chung (`SessionBloc`, `LoginBloc`, `ThemeModeBloc`), redirect cho `go_router`, cache ảnh/file.

Tham khảo chi tiết: [packages/app_core/README.md](../../packages/app_core/README.md).

## Khai báo

```yaml
dependencies:
  app_core:
```

```dart
import 'package:app_core/app_core.dart';
```

## 1. Khởi động app bằng `AppBootstrap`

Mỗi app có đúng một subclass, đặt trong `main.dart`, chỉ override các hook cần:

```dart
void main() => CustomerSupportBootstrap().run(AppConfig.fromEnvironment());

final class CustomerSupportBootstrap extends AppBootstrap {
  @override
  String get namespace => 'cskh';                       // bắt buộc: tiền tố key lưu trữ

  @override
  AuthEndpoints get authEndpoints => sharedAuthEndpoints;

  @override
  List<Interceptor> get extraInterceptors => const [FacilityCodeInterceptor()];

  @override
  void registerErrors() => registerDomainErrors();      // + lỗi riêng của app

  @override
  List<DIModule> get appModules => const [CustomerSupportRepoModule()];

  @override
  Widget get app => const CustomerSupportApp();         // bắt buộc
}
```

| Hook | Mặc định | Khi nào override |
|---|---|---|
| `namespace` | — (bắt buộc) | Luôn |
| `app` | — (bắt buộc) | Luôn |
| `authEndpoints` | `AuthEndpoints()` | Backend có đường dẫn auth riêng |
| `defaultHeaders` | `{}` | Header cố định cho mọi request |
| `extraInterceptors` | `[]` | Interceptor riêng (facility, consent…) |
| `errorBodyParser` | `defaultErrorBodyParser` | Body lỗi khác chuẩn |
| `registerErrors()` | không làm gì | Đăng ký câu lỗi của domain/app |
| `appModules` | `[]` | Đăng ký repository / service của app |
| `onInit(config)` | không làm gì | Khởi tạo SDK (Firebase…) trước khi chạy |
| `analyticsProviders`, `crashReporters` | Logger (debug) / `[]` | Cắm vendor (xem [telemetry.md](telemetry.md)) |

`run()` lo: tạo prefs, secure storage, `ApiClient`, `AuthManager`, cache, telemetry trong `getIt`; bắt lỗi toàn cục; khôi phục session; dọn cache khi đổi tài khoản; rồi `runApp(app)`.

## 2. Đăng ký repository của app — `DIModule`

```dart
final class CustomerSupportRepoModule implements DIModule {
  const CustomerSupportRepoModule();

  @override
  Future<void> register(AppConfig config) async {
    getIt
      ..registerLazySingleton<FacilityRepository>(() => FacilityRepositoryImpl(getIt()))
      ..registerLazySingleton<CskhAppointmentRepository>(() => CskhAppointmentRepositoryImpl(getIt()));
  }
}
```

Có sẵn trong `getIt`: `ApiClient`, `AuthManager`, `StorageService`, `SecureStorage`, `CacheStore`, `JsonCache`, `FileCacheService`, `SessionCacheGuard`, `NetworkInfo`, `AnalyticsService`, `CrashReportingService`.

## 3. Session + router

`SessionBloc<U>` generic theo model user của app (`UserModel` hoặc model mở rộng như `PatientUserModel`):

```dart
late final _session = SessionBloc<UserModel>(getIt(), parseUser: UserModel.fromJson);
late final _refresh = StreamListenable(_session.stream);
late final _router = createRouter(_session, _refresh);
```

```dart
GoRouter(
  refreshListenable: refresh,
  redirect: (_, state) => sessionRedirect(
    session.state,
    state.uri,
    loginPath: const LoginRoute().location,
    homePath: const HomeRoute().location,
    // publicPaths: {'/register'},
  ),
  routes: $appRoutes,
);
```

Chờ trạng thái đầu tiên (`SessionUnknown`) xong rồi mới dựng `MaterialApp.router` để tránh gọi API khi chưa có token (xem `apps/customer_support/lib/main.dart`).

Trạng thái: `SessionUnknown`, `SessionAuthenticated(user)`, `SessionUnauthenticated(rejected:)`, `SessionExpired`. Đọc user: `context.select((SessionBloc<UserModel> b) => b.user)`. Đăng xuất: `add(const SessionEvent.logoutRequested())`.

## 4. Màn đăng nhập — `LoginBloc`

```dart
BlocProvider(
  create: (_) => LoginBloc(getIt()),
  child: BlocBuilder<LoginBloc, LoginState>(
    builder: (context, state) => AppLoginForm(
      isSubmitting: state.isSubmitting,
      errorText: state.error?.displayMessage,
      onSubmit: (phone, password) => context.read<LoginBloc>().add(
        LoginEvent.submitted(PasswordCredentials(username: phone, password: password)),
      ),
    ),
  ),
);
```

Đăng nhập thành công thì `SessionBloc` tự chuyển sang `SessionAuthenticated`, router tự redirect — `LoginBloc` không điều hướng.

## 5. Khác

- Ảnh mạng có cache theo phiên: `AppNetworkImage`.
- File riêng tư (PDF kết quả…): `getIt<FileCacheService>()`.
- Kiểm tra mạng: `getIt<NetworkInfo>()`.
- Màn tạm khi app chưa có login/home thật: `import 'package:app_core/dev.dart';` (`DevSessionGate`) — chỉ dùng trong giai đoạn migrate.
