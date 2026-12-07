# Kế hoạch chuyển `vietlife_healthcare` sang `flutter_base`

Mục tiêu: tách app `vietlife_his` (một app, hai vai: bệnh nhân và CSKH) thành hai app
`apps/patient` và `apps/customer_support` trên monorepo `flutter_base`. App cũ vẫn chạy
production cho tới khi hai app mới đủ tính năng (strangler pattern).

Nguyên tắc chung:

- Dùng version package của root `pubspec.yaml` ở base (`go_router ^18`, `firebase_core ^5`,
  `permission_handler ^13`...). Breaking change sửa ngay lúc port.
- `dartz` → `fpdart` (`Result<T>` / `AsyncResult<T>`).
- Không package nào hardcode host: mỗi app tự có `AppConfig`, `ApiClient` được inject. Sau này
  tách backend chỉ phải đổi config / DI của app.
- Port code kèm test của nó (app cũ có 145 file test).
- Firebase (push, FCM) để giai đoạn sau. Một Firebase project, hai app ID.

---

## 1. Đánh giá: core cũ so với packages của base

| Mảng | `vietlife_healthcare/lib/core` | `flutter_base/packages` | Chọn |
|---|---|---|---|
| Lỗi | `Failure` freezed 4 loại (server/cache/network/message). Có `statusCode`, `retryAfterSeconds` (429), `AppErrorCode` + `TenantErrorCode` đúng nghiệp vụ, giải mã body lỗi dạng bytes/string, câu offline riêng. | `Failure` sealed nhiều loại hơn (Unauthorized, Validation, Timeout, Parse, Business...), có `displayMessage`, `shouldLogout`, `shouldRetry`. `ErrorCodes` hiện là mã mẫu e-commerce (cart, voucher). | **Base** làm khung. Port từ cũ: `retryAfterSeconds` vào `ServerFailure`, `decodeErrorBody` vào `defaultErrorBodyParser`, thay mã mẫu bằng `AppErrorCode` + `TenantErrorCode`. |
| Result | `dartz` + `guardFuture` + `ServerException`/`CacheException`. | `fpdart` + `safeCall` (`RepositoryMixin`), `ApiClient` throw thẳng `Failure`. | **Base.** Bỏ lớp Exception trung gian. |
| HTTP client | 1 Retrofit `ApiClient` 76 endpoint (518 dòng), `TranslationDio` tự build. | `ApiClient` (Dio) + `Decoders`, cho phép Retrofit dùng chung `apiClient.dio`. | **Base.** Tách Retrofit theo domain (`AuthService`, `AppointmentService`...). |
| Auth / refresh | `AuthRefreshInterceptor` + `TokenStorageService` có `sessionRevision` (chặn race login/logout khi request đang bay), refresh trả kèm `user`. | `AuthInterceptor` + port `AuthTokenProvider`, `AuthManager` single-flight, stream `AuthStatus`, test đầy đủ. | **Base.** Port thêm: lưu `user` từ response refresh (callback), envelope `data.auth`. Cân nhắc thêm revision guard nếu gặp race thực tế. |
| Interceptor nghiệp vụ | `NetworkGuard` (chặn khi offline), `FacilityCode` (`X-Facility-Code`), `ConsentRequired` (403 `CONSENT_REQUIRED`), Retry có `nonRetryAbleErrorCodes`. | Chỉ Auth, Retry, Logging. | **Cũ.** NetworkGuard vào `api_client`. FacilityCode + ConsentRequired là nghiệp vụ Vietlife ⇒ `app_core`, gắn qua `extraInterceptors`. Thêm `nonRetryableErrorCodes` cho `RetryInterceptor` của base. |
| Logger | Tắt hẳn ở release (`kDebugMode`) vì log có thể chứa dữ liệu y tế. | Bật mặc định, phải gọi `AppLogger.init(enabled: false)`. | **Cũ về chính sách.** Bootstrap gọi `AppLogger.init(enabled: !kReleaseMode)` bắt buộc (core không import Flutter). |
| Cache | `AppCache` chỉ trong RAM, chia bucket (pdf, catalog, examResult...) có TTL, xoá nhóm `userScoped` khi đăng xuất. Không ghi dữ liệu y tế xuống đĩa. | `CacheStore` (sqflite + memory), `JsonCache` (đang comment). | **Interface base + chính sách cũ:** dùng `MemoryCacheStore` cho dữ liệu y tế, port bucket/TTL. Sqflite chỉ cho dữ liệu công khai. |
| Config | `AppConfigs` static, default IP nội bộ `10.80.40.127`. | `AppConfig` freezed, flavor, inject. | **Base.** |
| DI | `injection.dart` 433 dòng, một file. | `get_it` + modules (đang dở). | **Base modules**, mỗi app tự đăng ký module riêng. |
| Session | `SessionBloc`: authenticated(`UserModel`) / unauthenticated / sessionExpired. Role lấy từ user. | `AuthBloc` chỉ có `AuthStatus`, không có user. | **Kết hợp:** giữ `AuthManager` (token) ở `auth`, thêm `SessionBloc` ở `app_core` = `AuthStatus` + `UserModel` (có role, `sessionExpired`). |
| Network info | `NetworkInfo` + `CachedNetworkInfo` (connectivity_plus). | `connectivity_service.dart` rỗng. | **Cũ**, port vào `app_core`. |
| Storage | `SecureStorageService`, `UserStorageService`. | `SecureStorageService` (namespace, wipe sau reinstall iOS), prefs async. | **Base.** |
| Validators / formatters | CCCD validator + QR parser, input formatter, regex VN. | `utils` có validators, formatters chung. | **Port cũ vào `utils`** (CCCD, SĐT VN), bỏ trùng với `core`. |
| Design tokens / widget | `core/design_tokens`, `shared/widgets` (~30 nhóm). | `ui_kit` (atoms/molecules/organisms, widgetbook). | **ui_kit**, port dần widget cũ khi màn cần. |

Việc dọn base cần làm trước (từ đánh giá trước): bỏ `ErrorMapper` + `dio` khỏi `core`,
chuyển `RepositoryMixin` sang `repositories`, xoá 15 file rỗng trong `core`, export đủ
`core.dart`, gộp extension/validator trùng giữa `core` và `utils`, hoàn thiện DI `app_core`,
thêm `.fvmrc` ở root (Flutter 3.47.9).

---

## 2. Phân bổ module

| Module cũ | Đích |
|---|---|
| `core/error`, mã lỗi | `packages/core` |
| `core/network` (guard, retry) | `packages/api_client` |
| `module_authentication` (login, OTP, consent, register, forgot password), token, biometric | `packages/auth` |
| Facility/consent interceptor, `NetworkInfo`, `SessionBloc`, DI chung, `AppCache` | `packages/app_core` |
| `UserModel` + role, appointment, facility, services, specialty, doctor, notification (data/domain) | `packages/repositories/<domain>` |
| `module_chat` data (socket_io) | `packages/chat` (mới) |
| Widget/bloc đặt lịch dùng ở cả hai app (`time_slot_selector`, `patient_info_fields`, `appointment_status_badge`, `create_appointment_bloc`) | `packages/booking_ui` (mới, Flutter) |
| `design_tokens`, `shared/widgets` | `ui_kit` |
| `module_cskh`, chat phía CSKH | `apps/customer_support` |
| dashboard, examination, family_member, user, onboard, search, support_hotline, chat phía bệnh nhân | `apps/patient` |
| push, voice (`agenticerp_voice`) | Giai đoạn 6 |

---

## 3. Các giai đoạn

> **Trạng thái 2026-11-28:** GĐ 0 và GĐ 1 đã code xong. Analyze sạch, test package pass, hai app build APK debug.
> Chưa kiểm tra đăng nhập với backend thật. Còn treo: gộp extension/validator trùng giữa `core` và `utils` (chờ quyết định).
> Ghi chú triển khai:
> - User trả về từ login/refresh nằm trong `AuthTokens.user` (lưu cùng token trong secure storage); `SessionBloc` parse
>   thành `UserModel`. Backend không có `/me` nên không gọi thêm API.
> - Package nền tảng (`core`, `api_client`, `auth`, `storage`, `app_core`) không gắn tên/nghiệp vụ Vietlife. Phần dùng chung
>   của backend ở `repositories` (`DomainErrorCodes`, `sharedAuthEndpoints`, `FacilityCodeInterceptor`, `UserModel`).
> - CSKH không có đăng ký / điều khoản: `AccountApi` (OTP, đăng ký, quên mật khẩu, consent), `PatientErrorCodes`,
>   `ConsentRequiredInterceptor` nằm trong `apps/patient`.
> - Mỗi app tự ghép ở bootstrap: `authEndpoints`, `defaultHeaders`, `extraInterceptors`, `registerErrors()`, `appModules`.
> - `AppCache` cũ thay bằng `JsonCache` (`storage`) trên `MemoryCacheStore`. Màn đăng nhập tạm `DevSessionGate` xoá ở GĐ 3–4.

### Giai đoạn 0 — Dọn base (1–2 ngày)
- Thêm `.fvmrc` root, `pub get` chạy được ở root.
- Dọn `core` theo danh sách ở mục 1. Hoàn thiện `app_core` DI (`get_it` modules), bỏ comment `repositories`.
- **Xong khi:** `dart analyze` sạch, toàn bộ test package pass, `customer_support` build APK.

### Giai đoạn 1 — Foundation (3–5 ngày)
- `core`: thay `ErrorCodes`/`ErrorMessages` bằng mã Vietlife (`AppErrorCode`, `TenantErrorCode`, `CONSENT_REQUIRED`), thêm `retryAfterSeconds` cho `ServerFailure`.
- `api_client`: parser body lỗi bytes/string, `NetworkGuardInterceptor`, `nonRetryableErrorCodes` cho retry.
- `auth`: `RestAuthApi` theo hợp đồng thật (envelope `data.auth` + `data.user`), OTP, consent, register, forgot password; biometric login để cuối giai đoạn.
- `app_core`: `FacilityCodeInterceptor`, `ConsentRequiredInterceptor`, `NetworkInfo`, `SessionBloc` (user + role + sessionExpired), `AppCache` bucket trên `MemoryCacheStore`, bootstrap tắt log ở release.
- `repositories/user`: `UserModel`, `isStaff`, `canApproveStaff`.
- **Xong khi:** test port từ `test/core` cũ pass trên package mới; login thật được ở cả hai app (màn tạm).

### Giai đoạn 2 — Domain dùng chung (1–2 tuần)
> **Trạng thái 2026-11-29:** xong phần data của catalog + lịch hẹn. Chưa làm: notification, `booking_ui`, widget `ui_kit`.
> - Không dùng Retrofit: repository gọi `ApiClient` + `ResponseShape` (`api_client`). Mặc định `backendShape` (envelope `data`,
>   Spring page `content/page/size/totalElements`, query `page/size`); app có backend khác truyền `shape:` riêng vào repository.
> - `facility`: `FacilityModel`, `SpecialtyModel`, `MedicalServiceModel`, `DoctorModel`, một `FacilityRepository` cho cả catalog.
> - `appointment`: `AppointmentModel` (status/push status là enum có `unknown`, ngày là `DateTime`), `TimeSlotModel`,
>   `SlotSessionModel`, `CreateAppointmentRequest`, `DuplicateAppointmentCheckRequest`; slot gộp vào `AppointmentRepository`.
> - Getter nghiệp vụ riêng app thành extension: `canStaff*` ở `customer_support`, `canViewVisitResults` ở `patient`.
> - Chưa có cache catalog (`JsonCache` nằm trong `storage` cần Flutter, `repositories` thuần Dart).
> - `SlotPeriodGroup` (nhóm slot theo ca) chuyển cùng `time_slot_selector` sang `booking_ui`.
> - Thông báo bệnh nhân và CSKH khác API ⇒ mỗi app tự giữ (theo quy ước), không vào `repositories`.
> - 2026-11-30 bloc: `core` có `PageLoadState<T>` (+ `LoadStatus`) thay `PaginatedState` cũ cho mọi danh sách phân trang.
>   `booking_ui` có `BookingCatalogBloc` = phần chọn cơ sở/chuyên khoa/dịch vụ/bác sĩ/ngày/giờ tách từ `CreateAppointmentBloc`
>   cũ (CSKH tạo/đổi lịch dùng chung). Phần riêng bệnh nhân (người khám, phương thức, stepper, kiểm trùng, gửi lịch) +
>   `AppointmentScheduleBloc` ⇒ `apps/patient` GĐ 4; `CskhCreateAppointmentBloc` ⇒ GĐ 3; mỗi bloc đó đọc lựa chọn từ
>   `BookingCatalogBloc`.
> - 2026-11-30 UI: token Figma vào `ui_kit` (`AppTokens`, `context.tokens`; `AppTheme` dựng từ token, hai app đã dùng).
>   `AppStatusBadge` theo Tag Figma, thêm `AppFieldLabel`. Package `booking_ui` (l10n vi/en riêng, `reactive_forms`):
>   `TimeSlotSelector` + `SlotPeriodGroup` + `SlotLegend`, `AppointmentStatusBadge`/`StaffBookedBadge`, `PatientInfoFields`,
>   `ReactiveAppTextField` (tạm ở đây, chuyển sang package form chung khi auth/profile cần). Chưa: bloc đặt lịch, widget
>   riêng màn đặt lịch bệnh nhân (GĐ 4), app chưa thêm `BookingLocalizations.delegate` (thêm khi port màn đầu tiên).
> - 2026-11-30: model + request đã đối chiếu swagger (`/v1/v3/api-docs`). Lưu ý: schema `Facility` trong swagger bị
>   springdoc gộp nhầm với mục D010 của chuyên khoa (báo backend đặt tên lại); `GET /facilities` thật khớp `FacilityModel`.
>   Huỷ/đổi lịch đã đẩy MICOM trả câu hướng dẫn trong `message` của envelope ⇒ khi port CSKH cần đọc envelope, không chỉ `data`.
- Port data/domain: facility, services, specialty, doctor, appointment, notification vào `repositories`, mỗi domain một Retrofit service + interface + impl + test.
- Model tách theo vai khi API khác (`CskhAppointmentSummary` riêng với `Appointment`).
- `packages/booking_ui`: widget + bloc đặt lịch dùng chung.
- Port widget `shared/widgets` cần dùng sang `ui_kit` (kèm widgetbook story).
- **Xong khi:** test domain cũ pass; không còn import chéo app ↔ app.

### Giai đoạn 3 — App customer_support (1–2 tuần)
> **Trạng thái 2026-11-30 — lát 1/4 (khung app) xong.** Chia GĐ 3 thành 4 lát: (1) khung app; (2) lịch hẹn xem
> (repository CSKH, lọc, danh sách, chi tiết); (3) thao tác lịch hẹn (nhận/xác nhận/huỷ/ghi chú/MICOM, đổi lịch, tạo lịch
> qua `BookingCatalogBloc`); (4) tra cứu bệnh nhân, thông báo, đánh giá dịch vụ, duyệt nhân viên (+ `canApproveStaff`
> extension trong app), trang chủ. Tổng đài voice ⇒ GĐ 6, chat ⇒ GĐ 5.
> - `ui_kit`: `AppBrandHeader` (header xanh thay `StatusBarWrap`; ảnh nền bệnh viện của bản cũ đã bị comment nên không
>   port), `AppLoginForm` (form UI thuần, app tự nối `LoginBloc` + validator, slot `belowPassword`/`footer` cho patient).
> - `app_core`: `StreamListenable` (refresh go_router theo `SessionBloc.stream`, patient dùng lại).
> - `customer_support`: go_router (`/login` + shell 4 tab), `sessionRedirect` (không kiểm role ở client), màn đăng nhập,
>   Tài khoản (thông tin + đăng xuất); 3 tab còn lại là `ComingSoonPage` tạm. Bỏ `DevSessionGate` khỏi CSKH
>   (patient còn dùng tới GĐ 4). Chuỗi đang hardcode tiếng Việt như app cũ (chưa có l10n app).
> - **2026-11-30 — lát 2 (xem lịch hẹn) xong.** `ui_kit`: `AppBottomNav` vẽ lại theo app cũ (thanh trắng, item chọn là khối
>   xanh bo góc), `AppPickerField<T>` (ô chọn mở bottom sheet, tải thêm theo trang, tìm trong danh sách đã tải),
>   `AppAssets`/`AppImages`/`AppSvgs` + font Roboto đóng gói trong `ui_kit/assets`. `repositories/testing.dart`:
>   `JsonAdapter`/`apiWith`/`ok`/`page` cho test repository của mọi app.
>   CSKH `features/appointment`: `CskhAppointmentRepository` (`GET cskh/appointments`, `GET cskh/staff`; chi tiết dùng
>   `AppointmentRepository.getAppointment` chung), `CskhAppointmentFilter`, `StaffOptionModel`; bloc cũ 791 dòng tách thành
>   `CskhAppointmentListBloc` / `CskhFilterOptionsBloc` / `CskhAppointmentDetailBloc`; màn danh sách, bộ lọc, chi tiết
>   (chỉ xem). Nhãn trạng thái dùng chung `booking_ui` ("Đã tiếp nhận" thay "Đang chăm sóc" của app cũ).
>   Dời: chip "Lịch tôi tiếp nhận" (cần `staffId` — login trả trong `StaffUserInfo`) + `canApproveStaff` ⇒ lát 4; bộ đếm /
>   lọc MICOM ⇒ lát 4 (trang chủ); nút "Đặt lịch hộ" + mọi thao tác ⇒ lát 3.
> - **2026-11-30 — router chuẩn hoá.** CSKH dùng `go_router_builder` (`app/routes.dart` typed route, `$appRoutes`); chi tiết
>   lịch là `/appointments/:id` (bloc tải theo id, `$extra` chỉ hiện trước), bộ lọc `/appointments/filter`. `app_core` thêm
>   `sessionRedirect` (cổng đăng nhập + `from`, chống chuyển hướng ra ngoài) dùng chung hai app. Quy ước ở skill mục 7.1.
- Làm trước vì `module_cskh` (74 file) khá độc lập, người dùng nội bộ, rủi ro thấp.
- Router riêng (`go_router` 18), redirect: chưa login → auth; tài khoản không `isStaff` → từ chối và đăng xuất; staff approval chỉ CSKH_MANAGER/ADMIN.
- Màn: danh sách/chi tiết/đổi lịch/tạo lịch, tra cứu bệnh nhân, call center, duyệt nhân viên, đánh giá dịch vụ, thông báo, tài khoản. Chat CSKH sau khi xong `packages/chat`.
- **Xong khi:** CSKH dùng thử song song app cũ, đối chiếu đủ checklist tính năng.

### Giai đoạn 4 — App patient (2–4 tuần)
- Chuyển từng module: onboard → auth flow + consent → dashboard → appointment → examination (PDF) → family_member → user/settings → search, support_hotline → chat bệnh nhân.
- Redirect: tài khoản staff → từ chối.
- **Xong khi:** đủ tính năng app cũ, test pass, chạy beta (TestFlight / internal track).

### Giai đoạn 5 — Chat (song song GĐ 3–4)
- `packages/chat`: socket_io client, repository hội thoại, model dùng chung. UI riêng từng app.

### Giai đoạn 6 — Firebase, push, voice
- Một Firebase project, đăng ký 2 app ID. FCM, local notification, đăng ký device token theo app.
- Voice (`agenticerp_voice`) nếu vẫn cần.

### Giai đoạn 7 — Phát hành và tắt app cũ
- Phát hành hai app mới. Bản cập nhật cuối của app cũ hướng người dùng sang app tương ứng theo role.

---

## 4. Rủi ro

- **Hai app chung một backend auth:** kiểm tra role ở client chỉ để điều hướng; quyền thật phải do server chặn.
- **Breaking change** khi lên `go_router` 18, `firebase_core` 5, `permission_handler` 13.
- **Dữ liệu y tế:** giữ chính sách không ghi xuống đĩa, không log ở release, `no_screenshot` ở màn kết quả khám.
- **Hai nơi cùng sửa:** trong lúc chuyển, fix bug ở app cũ phải port sang app mới. Ghi lại vào checklist mỗi giai đoạn.
