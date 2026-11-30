import 'package:core/core.dart';

/// Account / patient record error codes (CCCD, results link).
abstract final class IdentityErrorCodes {
  static const cccdAlreadyRegistered = 'CCCD_ALREADY_REGISTERED';
  static const cccdExists = 'CCCD_EXISTS';
  static const patientCccdExists = 'PATIENT_CCCD_EXISTS';
  static const cccdTaken = 'CCCD_TAKEN';

  /// The record is linked for booking only; results need a PID link (403).
  static const resultsLinkNotVerified = 'RESULTS_LINK_NOT_VERIFIED';

  /// Booking-only record: suggest linking with the patient id (PID).
  static bool requiresPidLink(String? code) => code == resultsLinkNotVerified;

  /// User-facing text; call once at startup.
  static void register() {
    const taken = 'Số CCCD này đã được đăng ký bởi một tài khoản khác';
    ErrorMessages.register(
      overrides: {
        cccdAlreadyRegistered: taken,
        cccdExists: taken,
        patientCccdExists: taken,
        cccdTaken: taken,
      },
      fallbacks: {
        resultsLinkNotVerified:
            'Liên kết bằng mã bệnh nhân (PID) để xem kết quả',
      },
    );
  }
}
