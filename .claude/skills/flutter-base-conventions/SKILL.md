---
name: flutter-base-conventions
description: Quy ước code bắt buộc cho mọi app và package trong monorepo flutter_base — chia tầng nền tảng / dùng chung / riêng app, điểm mở rộng ở AppBootstrap, Bloc (không Cubit), Model với freezed + json_serializable (không Entity), repository trả AsyncResult, vị trí file. Dùng khi tạo hoặc sửa feature, màn hình, bloc, model, repository, hoặc port code từ vietlife_healthcare.
---

# Quy ước flutter_base

Áp dụng cho `apps/*` và `packages/*`. Code cũ chưa theo quy ước thì sửa dần khi chạm tới.

## 0. Tầng và điểm mở rộng

Base phải dùng lại được cho dự án khác: **không đặt tên theo khách hàng / dự án** (không `Vietlife…`, không thư mục `vietlife/`). Đặt tên theo vai trò.

| Tầng | Package | Chứa gì |
|---|---|---|
| Nền tảng (không biết nghiệp vụ, không biết backend nào) | `core`, `storage`, `api_client`, `auth`, `app_core`, `ui_kit`, `utils`, `telemetry` | Failure/Result, cache, HTTP + interceptor chung, phiên đăng nhập, bootstrap/DI, `SessionBloc<U>` |
| Dùng chung giữa các app của cùng backend | `repositories`, mỗi domain một thư mục `src/<domain>/` + một library `lib/<domain>.dart` (`identity`, `facility`, `appointment`, `billing`…) | Model, repository, `<Domain>ErrorCodes.register()`, `sharedAuthEndpoints`, interceptor nghiệp vụ dùng chung (`FacilityCodeInterceptor`). `registerDomainErrors()` đăng ký tất cả |
| Riêng một app | `apps/<app>` | Thứ chỉ app đó có (vd patient: `AccountApi`, `PatientErrorCodes`, `ConsentRequiredInterceptor`) |

- Package nền tảng **không import** `repositories` hay app. Thứ nền tảng cần biết về nghiệp vụ thì nhận qua tham số / generic (vd `SessionBloc<U>(parseUser: ..., accepts: ...)`).
- Cái gì chỉ một app dùng thì app đó định nghĩa; khi app thứ hai cần thì mới chuyển xuống `repositories`.
- Domain chỉ tách thành package riêng khi có lý do thật (app không được kéo domain đó, hoặc domain đủ lớn có nhóm riêng); nhờ thư mục riêng nên tách chỉ là di chuyển.
- **Không kiểm tra role ở client** để chặn đăng nhập sai app: backend chặn (Keycloak client riêng, header, hoặc `type` trong body login qua `authEndpoints.copyWith(loginExtras: {'type': ...})`). Model dùng chung chỉ chứa dữ liệu thô (`role`, `userType`); quyền chi tiết trong app (vd duyệt nhân viên) do app đó tự định nghĩa, ưu tiên `permissions` backend trả về.

**Mở rộng ở bootstrap, không sửa package chung.** `AppBootstrap` có các điểm override:

```dart
final class PatientBootstrap extends AppBootstrap {
  @override String get namespace => 'patient';
  @override AuthEndpoints get authEndpoints => sharedAuthEndpoints;     // đường dẫn / dạng response auth
  @override AuthApi createAuthApi(ApiClient api) => ...;                 // thay cách đăng nhập (SSO, thẻ, PIN)
  @override CacheStore createCacheStore() => MemoryCacheStore();         // cache chỉ trong RAM, không ghi đĩa
  @override Map<String, String> get defaultHeaders => {'X-App': 'patient'}; // header gửi mọi request
  @override List<Interceptor> get extraInterceptors => [                 // header có điều kiện, gate...
    const FacilityCodeInterceptor(),
    ConsentRequiredInterceptor(onConsentRequired: ...),
  ];
  @override void registerErrors() {                                      // mã lỗi + câu hiển thị
    registerDomainErrors();
    registerPatientErrors();
  }
  @override List<DIModule> get appModules => [PatientRepoModule()];      // DI riêng app
  @override Widget get app => const PatientApp();
}
```

- Mã lỗi: `core` chỉ có mã chung. Mã khác thêm bằng `ErrorMessages.register(overrides:, fallbacks:)` và `ErrorCodes.retryCodes / nonRetryableCodes.add(...)` trong `registerErrors()`.
- Key cache cụ thể (`appointment.list`...) đặt ở domain dùng nó; `core` chỉ giữ quy ước (`CacheKeys.publicPrefix`, `CacheKeys.public(key)`).
- Header chỉ một số request cần: viết interceptor đọc `options.extra` (xem `FacilityCodeInterceptor.extra(code)`), không thêm vào `defaultHeaders`.

## 0.1. Quy trình migrate từ `vietlife_healthcare`

Mục tiêu của base: các app dùng lại core của base, lặp code ít nhất có thể, vẫn đúng clean architecture
(package không phụ thuộc app, app gọi vào package, dễ mở rộng, dễ test).

1. **Lên plan trước mỗi task:** phần nào chuyển đi đâu, phần nào dùng lại, phần nào viết mới.
2. **Đọc package có sẵn trước khi viết** (`core`, `api_client`, `utils`, `storage`, `auth`, `app_core`, `repositories`,
   `ui_kit`): grep `packages/*/lib` và `ui_kit` theo việc cần làm (lỗi, phân trang, decode response, định dạng ngày,
   validator, cache, widget...). Có thứ gần đúng thì mở rộng nó (thêm tham số), không viết bản song song.
   Ví dụ: page "phẳng" ⇒ thêm `metaKey: null` cho `Decoders.paginated`; ngày gửi API ⇒ `DateFormatter.apiDate/date`.
3. **Đánh giá khả năng dùng chung** của từng hàm / widget và nêu đề xuất kèm lý do trong plan:
   - UI dùng (hoặc nhiều khả năng sẽ dùng) ở hơn một app ⇒ `ui_kit` (UI thuần, không nghiệp vụ, có widgetbook story).
   - Logic dùng chung giữa các app cùng backend ⇒ `packages/repositories`; logic nền tảng không biết nghiệp vụ
     ⇒ `core` / `api_client` / `utils` / `app_core`.
   - Chỉ một app dùng ⇒ viết trong app đó (mục 0).
4. Khi trả lời: nêu đã dùng lại phần nào của package và đặt code mới ở đâu, vì sao.

## 1. Môi trường

- Flutter qua FVM, bản ở `.fvmrc` root (3.47.9). Luôn chạy `fvm flutter` / `fvm dart`.
- Sau khi sửa class có `@freezed` / `@JsonSerializable`, chạy trong package đó:
  `fvm dart run build_runner build`. File `*.freezed.dart`, `*.g.dart` được commit.
- Xong việc: `fvm dart analyze packages apps` không error/warning, `fvm flutter test` của package đã sửa pass.

## 2. State management: chỉ Bloc

- **Không dùng `Cubit`.** Mọi state holder là `Bloc<Event, State>`.
- Ba file cho mỗi bloc, nối bằng `part`:
  - `<name>_bloc.dart` — class `<Name>Bloc`, chứa `part '<name>_bloc.freezed.dart'; part '<name>_event.dart'; part '<name>_state.dart';`
  - `<name>_event.dart` — `part of '<name>_bloc.dart';`
  - `<name>_state.dart` — `part of '<name>_bloc.dart';`
  - State chỉ là một giá trị đơn (enum như `ThemeMode`) thì bỏ file state.
- Event và state là `@freezed sealed class`.
  - Event đặt tên theo việc đã xảy ra: `started`, `loaded`, `changed`, `submitted`, `xxxRequested`.
  - State: union (`initial/loading/success/failure`) khi các trạng thái loại trừ nhau; một class có `@Default` field khi màn cần giữ dữ liệu cũ trong lúc tải (form, danh sách phân trang).
- Handler là method private `_onXxx(XxxEvent event, Emitter<XState> emit)`, đăng ký trong constructor bằng `on<Xxx>(_onXxx)`.
- Theo dõi stream bằng `emit.onEach` / `emit.forEach` trong handler, không tự `listen` rồi `add`.
- Bloc nhận **interface** repository qua constructor, không gọi `getIt` bên trong bloc.
- UI gửi event (`context.read<XBloc>().add(...)`), không gọi repository / `AuthManager` trực tiếp.

Mẫu tham khảo: `packages/app_core/lib/src/blocs/session/` (bloc generic theo kiểu user).

```dart
// appointment_list_bloc.dart
part 'appointment_list_bloc.freezed.dart';
part 'appointment_list_event.dart';
part 'appointment_list_state.dart';

final class AppointmentListBloc
    extends Bloc<AppointmentListEvent, AppointmentListState> {
  AppointmentListBloc(this._repo) : super(const AppointmentListState.initial()) {
    on<AppointmentListLoaded>(_onLoaded);
  }

  final AppointmentRepository _repo;

  Future<void> _onLoaded(
    AppointmentListLoaded event,
    Emitter<AppointmentListState> emit,
  ) async {
    emit(const AppointmentListState.loading());
    final result = await _repo.getAppointments(page: event.page);
    emit(result.match(
      AppointmentListState.failure,
      AppointmentListState.success,
    ));
  }
}

// appointment_list_event.dart
part of 'appointment_list_bloc.dart';

@freezed
sealed class AppointmentListEvent with _$AppointmentListEvent {
  const factory AppointmentListEvent.loaded({@Default(1) int page}) =
      AppointmentListLoaded;
}

// appointment_list_state.dart
part of 'appointment_list_bloc.dart';

@freezed
sealed class AppointmentListState with _$AppointmentListState {
  const factory AppointmentListState.initial() = AppointmentListInitial;
  const factory AppointmentListState.loading() = AppointmentListLoading;
  const factory AppointmentListState.success(Paginated<AppointmentModel> page) =
      AppointmentListSuccess;
  const factory AppointmentListState.failure(Failure failure) =
      AppointmentListFailure;
}
```

## 3. Model: `XxxModel`, freezed + json_serializable

- **Không dùng hậu tố `Entity`, không tách DTO/Entity.** Một lớp model: tên `<Name>Model`, file `<name>_model.dart`.
- Luôn `@freezed` + `factory XxxModel.fromJson(Map<String, dynamic> json) => _$XxxModelFromJson(json);`.
- Tên field camelCase theo cách app hiểu; key backend khác thì `@JsonKey(name: '...')`.
- Đổi sang đúng kiểu khi parse: `DateTime`, enum, `int` — UI không tự parse chuỗi.
- Enum luôn có giá trị `unknown` và `@JsonKey(unknownEnumValue: X.unknown)`, để backend thêm giá trị mới không làm app crash.
- `required` chỉ cho field backend cam kết luôn có; còn lại nullable hoặc `@Default`.
- Chỉ khai báo field app đang dùng (json_serializable bỏ qua key thừa). Ngoại lệ: field phải gửi lại khi `PUT` cả object, field dùng cho logic (`updatedAt`, `version`).
- Danh sách lồng từ backend dễ lệch kiểu: dùng parser `@JsonKey(fromJson: ...)` bỏ qua phần tử hỏng thay vì làm hỏng cả model (xem `parseFacilityLinks` trong `packages/repositories/lib/src/user/user_model.dart`).
- Hai màn cần dữ liệu khác nhau từ hai endpoint ⇒ hai model đặt tên theo mục đích (`DoctorSummaryModel`, `DoctorAdminModel`), phần chung lồng vào bằng composition. Không kế thừa giữa các model, không dùng generic `getX<T>()` để đổi kiểu trả về.
- Body gửi lên cũng là class freezed có `toJson` (`XxxRequest` nếu chỉ để gửi).
- **Model chỉ chứa dữ liệu** và getter suy trực tiếp từ dữ liệu của chính nó (chuẩn hoá mã, null-safe). Nghiệp vụ của một app ⇒ `extension` trong app đó (`data/<name>_x.dart`); nhãn / thứ tự hiển thị ⇒ extension ở `presentation/`. Hàm parse dùng trong `@JsonKey(fromJson:)` để private (`_parseXxx`).
- **Model chung + phần riêng app: composition, không kế thừa.** Model chung chỉ giữ field mọi app đều có và implement interface (vd `UserModel implements AppUser`). App tạo model riêng giữ model chung (`PatientUserModel(user: UserModel, facilityLinks: ...)`), cũng implement interface bằng getter ủy quyền. Code dùng chung chỉ phụ thuộc interface. JSON phẳng thì viết tay `fromJson` (phần chung qua `UserModel.fromJson`) và dùng `@Freezed(fromJson: false, toJson: false)`.
- Kế thừa + `Equatable` chỉ khi có lý do rõ; nhớ override `copyWith` ở lớp con (gọi qua biến kiểu cha sẽ mất field con).

```dart
@freezed
abstract class AppointmentModel with _$AppointmentModel {
  const factory AppointmentModel({
    required int id,
    @JsonKey(name: 'facility_id') required int facilityId,
    required DateTime startAt,
    @JsonKey(unknownEnumValue: AppointmentStatus.unknown)
    required AppointmentStatus status,
    String? note,
  }) = _AppointmentModel;

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);
}
```

## 4. Repository

- `abstract interface class XxxRepository` + `final class XxxRepositoryImpl with RepositoryMixin implements XxxRepository`.
- Method trả `AsyncResult<T>` (= `Future<Either<Failure, T>>`), **không throw**. Bọc bằng `safeCall(() => ...)`.
- `ApiClient` (và `JsonCache` nếu cần) nhận qua constructor. Không hardcode host; đường dẫn gom vào class `XxxEndpoints` có default, cho phép override khi backend tách.
- Decode bằng `Decoders.object / list / paginated / enveloped` của `api_client`.
- Dữ liệu nhạy cảm chỉ cache trong RAM (`JsonCache` của `storage`, trên `MemoryCacheStore`), key theo `CacheKeys`; dữ liệu công khai dùng prefix `CacheKeys.publicPrefix`.

## 5. Vị trí file

| Thứ | Ở đâu |
|---|---|
| Model + repository dùng ở **nhiều app** (user, appointment, doctor, facility…) | `packages/repositories/lib/src/<domain>/` — `<name>_model.dart`, `<name>_repository.dart`, `<name>_repository_impl.dart`, `<domain>_error_codes.dart`; export trong `lib/<domain>.dart` và `repositories.dart` |
| Model + repository **chỉ một app** dùng | `apps/<app>/lib/features/<feature>/data/` |
| Bloc, màn, widget của feature | `apps/<app>/lib/features/<feature>/presentation/{bloc,pages,widgets}/` |
| Bloc dùng chung mọi app, không biết nghiệp vụ (session, theme) | `packages/app_core/lib/src/blocs/<name>/` |
| Widget UI thuần (không nghiệp vụ) | `ui_kit` |
| Type nền tảng (`Failure`, `Paginated`, `AppConfig`, `ErrorCodes`) | `packages/core` (pure Dart, không import Flutter/Dio) |
| Helper không nghiệp vụ (formatter, debounce) | `packages/utils` |

Một feature không import feature của **app khác**; thứ dùng chung đưa xuống package.

## 6. Lỗi

- Repository trả `Left(Failure)`; bloc đưa `Failure` vào state; UI hiện `failure.displayMessage`.
- Xử lý theo mã: so `failure.errorCode` với hằng của tầng tương ứng (`ErrorCodes` chung, `AppointmentErrorCodes`/`FacilityErrorCodes`… của domain, `XxxErrorCodes` của app); câu hiển thị đăng ký qua `ErrorMessages.register` trong `registerErrors()`.
- `CancelledFailure` (request bị huỷ) không phải lỗi: bloc bỏ qua, không đưa vào state.
- Chỗ nào **tạo** `UnknownFailure`/`ParseFailure` từ một lỗi thì gọi `UnexpectedErrors.report(e, st)` ngay tại đó (bug không bị nuốt); chỗ chỉ chuyển tiếp `Failure` có sẵn thì không báo (tránh báo trùng).
- `ServerFailure.retryAfterSeconds` / `isTooManyRequests` cho 429; `failure.shouldRetry` để hiện nút "Thử lại".
- Crash reporting: lỗi không bắt được đã tự gửi qua bootstrap. Chỉ tự gọi `getIt<CrashReportingService>().recordError` cho lỗi là bug (`UnknownFailure`, `ParseFailure`, exception "không thể xảy ra"); không gửi `NetworkFailure`, `TimeoutFailure`, `CancelledFailure`, `ValidationFailure`, 4xx. Ghi theo `errorCode`, không ghi message (có thể chứa dữ liệu bệnh nhân).

## 7. DI và khởi động

- `get_it` (`getIt` từ `app_core`). Mỗi app có `XxxBootstrap extends AppBootstrap`, đăng ký thêm qua `appModules` (class `implements DIModule`).
- Bloc tạo trong cây widget: `BlocProvider(create: (_) => XBloc(getIt()))`, không đăng ký bloc làm singleton trong `getIt`.
- Phiên đăng nhập: `SessionBloc<U>` (trạng thái phiên + user) và `LoginBloc` (form đăng nhập). Không tự viết bloc theo dõi `AuthManager.status` khác. Cache người dùng do `SessionCacheGuard` tự xoá khi đăng xuất; app chỉ override `cacheOwnerId` nếu id không nằm ở `user['id']`.
- `package:app_core/dev.dart` (màn tạm) không dùng trong code production.
- Log bằng `log.d/i/w/e` của `core`; không log token, mật khẩu, OTP, dữ liệu hồ sơ khám. Bootstrap tắt log ở release.
- Telemetry (`packages/telemetry/README.md`): dùng `getIt<AnalyticsService>()` / `getIt<CrashReportingService>()`, gọi bằng `unawaited(...)`. Vendor (Firebase, Sentry) là adapter trong app, cắm qua `analyticsProviders` / `crashReporters` của bootstrap. User id chỉ là id ẩn danh; event/param không chứa text người dùng gõ hay dữ liệu sức khoẻ.

## 7.1. Điều hướng (go_router + go_router_builder)

- Mỗi app một `lib/app/routes.dart` (typed route, `part 'routes.g.dart'` ⇒ `$appRoutes`) và `lib/app/router.dart`
  (`GoRouter(navigatorKey: rootNavigatorKey, routes: $appRoutes, redirect:, refreshListenable: StreamListenable(session.stream))`).
  Cây route / shell / guard riêng app không đưa vào package.
- **Id nằm trong path** (`/appointments/:id`), tuỳ chọn trong query. Màn tự tải theo id; `$extra` (nullable) chỉ để hiện
  dữ liệu sẵn có trong lúc tải. Không truyền `Map`, callback hay object bắt buộc qua `extra`.
- Điều hướng bằng class route: `AppointmentDetailRoute(id: a.id, $extra: a).push(context)`, `const HomeRoute().go(context)`.
  Không dùng chuỗi đường dẫn, không `Navigator.push(MaterialPageRoute)`, không lớp bọc kiểu `AppNavigator`.
- Kết quả trả về qua `pop`: `await XRoute(...).push<Result>(context)` … `Navigator.of(context).pop(result)`.
- Đường dẫn phân cấp; route con phải che thanh tab thì `static final $parentNavigatorKey = rootNavigatorKey`.
  Route con tĩnh (`filter`) khai báo trước route tham số (`:id`).
- Chặn đăng nhập trong `redirect` bằng `sessionRedirect` của `app_core` (route công khai qua `publicPaths`, `from` để quay
  lại sau đăng nhập, chỉ nhận `from` là đường dẫn trong app). Guard riêng app (consent, quyền) nối sau khi nó trả `null`.
  Không chặn ở nút bấm.
- Builder của route chỉ tạo bloc (`BlocProvider(create: ...)`) và trả trang; không đọc session, không log.
  `debugLogDiagnostics: kDebugMode`, có `errorBuilder` cho đường dẫn lạ / tham số sai.
- Test: unit test `redirect`; widget test mở thẳng đường dẫn sâu (`router.go('/appointments/42')`).

## 8. Test

- Mỗi bloc / repository mới có test. Fake implement interface (`class _FakeRepo implements XxxRepository`).
- Test bloc: `bloc.add(...)`, `await pumpEventQueue()`, kiểm `bloc.state` (hoặc `expectLater(bloc.stream, emitsThrough(...))`).
- Test model: parse JSON thật (đã ẩn dữ liệu) của backend, gồm trường hợp thiếu field / sai kiểu.
