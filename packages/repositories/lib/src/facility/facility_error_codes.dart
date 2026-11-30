import 'package:core/core.dart';

/// Multi-facility error codes (`TENANT_*`).
abstract final class FacilityErrorCodes {
  static const tenantRequired = 'TENANT_REQUIRED';
  static const tenantInvalid = 'TENANT_INVALID';
  static const tenantBhytCodeNotAccepted = 'TENANT_BHYT_CODE_NOT_ACCEPTED';
  static const tenantUnknown = 'TENANT_UNKNOWN';
  static const tenantMismatch = 'TENANT_MISMATCH';
  static const tenantForbidden = 'TENANT_FORBIDDEN';
  static const tenantDisabled = 'TENANT_DISABLED';
  static const tenantUnavailable = 'TENANT_UNAVAILABLE';
  static const tenantMisconfigured = 'TENANT_MISCONFIGURED';

  /// Facility data on the device is stale: reload facilities / profile.
  static bool shouldReloadFacilities(String? code) =>
      code == tenantInvalid ||
      code == tenantBhytCodeNotAccepted ||
      code == tenantUnknown ||
      code == tenantMismatch;

  /// No patient record linked at this facility: offer to link one.
  static bool requiresFacilityLink(String? code) => code == tenantForbidden;

  /// User-facing text and retry flags; call once at startup.
  static void register() {
    ErrorMessages.register(
      overrides: {
        tenantForbidden: 'Bạn chưa liên kết hồ sơ ở cơ sở này',
        tenantDisabled: 'Cơ sở tạm ngừng kết nối',
        tenantUnavailable: 'Hệ thống của cơ sở đang bận, thử lại sau',
        // Configuration / stale-data errors: the user sees the generic text.
        for (final code in const [
          tenantRequired,
          tenantMisconfigured,
          tenantInvalid,
          tenantBhytCodeNotAccepted,
          tenantUnknown,
          tenantMismatch,
        ])
          code: ErrorMessages.defaultMessage,
      },
    );
    ErrorCodes.retryCodes.add(tenantUnavailable);
    // These 503s do not clear by retrying: it only delays and hides the
    // server `message`.
    ErrorCodes.nonRetryableCodes.addAll(const {
      tenantDisabled,
      tenantMisconfigured,
    });
  }
}
