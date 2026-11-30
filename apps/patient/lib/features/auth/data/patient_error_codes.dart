import 'package:core/core.dart';

/// Mã lỗi chỉ app bệnh nhân gặp: đăng ký, OTP, quên mật khẩu, điều khoản,
/// liên kết hồ sơ bằng PID.
abstract final class PatientErrorCodes {
  /// `POST /auth/forgot-password` tạm tắt tới khi có OTP (403).
  static const forgotPasswordDisabled = 'FORGOT_PASSWORD_DISABLED';

  /// 503: OTP Zalo chưa bật / Redis lỗi.
  static const otpUnavailable = 'OTP_UNAVAILABLE';

  /// 429 ở `POST /auth/otp/request`: khoá "Gửi lại" theo `retryAfterSeconds`.
  static const otpRateLimited = 'OTP_RATE_LIMITED';
  static const otpInvalid = 'OTP_INVALID';
  static const otpMaxAttempts = 'OTP_MAX_ATTEMPTS';
  static const otpExpired = 'OTP_EXPIRED';

  /// 502: không gửi được tin OTP.
  static const otpSendFailed = 'OTP_SEND_FAILED';

  /// 403 mọi API khi chưa đồng ý bản Chính sách bảo vệ dữ liệu hiện hành.
  static const consentRequired = 'CONSENT_REQUIRED';

  /// 409 ở `POST /auth/consent/accept`: `version` không còn hiện hành.
  static const consentVersionStale = 'CONSENT_VERSION_STALE';

  // Liên kết hồ sơ bằng PID (`POST /auth/link`)
  static const linkPhoneMismatch = 'LINK_PHONE_MISMATCH';
  static const linkPidInvalid = 'LINK_PID_INVALID';
  static const linkPidRequired = 'LINK_PID_REQUIRED';
  static const pidNoPhone = 'PID_NO_PHONE';
  static const linkAlreadyLinked = 'LINK_ALREADY_LINKED';
}

/// Đăng ký câu dự phòng (khi server không gửi `message`) cho
/// [PatientErrorCodes].
void registerPatientErrors() => ErrorMessages.register(
  fallbacks: {
    PatientErrorCodes.forgotPasswordDisabled:
        'Vui lòng liên hệ Chăm sóc khách hàng để đặt lại mật khẩu',
    PatientErrorCodes.otpUnavailable:
        'Chức năng xác minh qua Zalo đang tạm ngừng, vui lòng thử lại sau',
    PatientErrorCodes.otpRateLimited:
        'Bạn đã yêu cầu mã quá nhiều lần, vui lòng chờ rồi gửi lại',
    PatientErrorCodes.otpInvalid: 'Mã xác minh không đúng, vui lòng nhập lại',
    PatientErrorCodes.otpMaxAttempts:
        'Bạn đã nhập sai mã quá số lần cho phép, vui lòng gửi lại mã mới',
    PatientErrorCodes.otpExpired:
        'Mã OTP đã hết hiệu lực, vui lòng bấm Gửi lại mã',
    PatientErrorCodes.otpSendFailed:
        'Không gửi được mã OTP, vui lòng thử lại sau',
    PatientErrorCodes.linkPhoneMismatch:
        'Số điện thoại không trùng số đã đăng ký tại phòng khám',
    PatientErrorCodes.linkPidInvalid:
        'Mã bệnh nhân chỉ gồm chữ và số, vui lòng kiểm tra lại',
    PatientErrorCodes.linkPidRequired: 'Vui lòng nhập mã bệnh nhân (PID)',
    PatientErrorCodes.pidNoPhone:
        'Hồ sơ chưa có số điện thoại, vui lòng liên hệ Chăm sóc khách hàng để liên kết',
    PatientErrorCodes.linkAlreadyLinked:
        'Hồ sơ này đã được liên kết với tài khoản của bạn',
  },
);
