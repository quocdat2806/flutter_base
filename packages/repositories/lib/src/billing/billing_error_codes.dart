import 'package:core/core.dart';

/// E-invoice error codes.
abstract final class BillingErrorCodes {
  static const einvoiceUnavailable = 'EINVOICE_UNAVAILABLE';
  static const einvoiceTimeout = 'EINVOICE_TIMEOUT';

  /// Retry flags; call once at startup.
  static void register() {
    // The backend already waited for the invoice provider: retrying only
    // calls it again and hides the server `message`.
    ErrorCodes.nonRetryableCodes.addAll(const {
      einvoiceUnavailable,
      einvoiceTimeout,
    });
  }
}
