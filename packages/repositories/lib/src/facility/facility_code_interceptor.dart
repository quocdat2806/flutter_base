import 'package:dio/dio.dart';

/// Adds `X-Facility-Code` to a request whose `options.extra['facilityCode']`
/// is set. Not a global header: requests without a code are left untouched.
///
/// ```dart
/// _api.get('results/$id', options: apiOptions(
///   extra: FacilityCodeInterceptor.extra(facilityCode),
/// ));
/// ```
final class FacilityCodeInterceptor extends Interceptor {
  const FacilityCodeInterceptor();

  static const String extraKey = 'facilityCode';
  static const String headerName = 'X-Facility-Code';

  static final RegExp _micomCodePattern = RegExp(r'^S\d{3}$');

  /// Trims [facilityCode]; empty or blank ⇒ `null`.
  static String? normalize(String? facilityCode) {
    final value = facilityCode?.trim();
    return (value == null || value.isEmpty) ? null : value;
  }

  /// Facility code from the first 4 characters of a MICOM `regserid`
  /// (`s006123` ⇒ `S006`); `null` when the prefix is not a MICOM code.
  static String? fromRegserid(String? regserid) {
    final value = regserid?.trim() ?? '';
    if (value.length < 4) return null;
    final prefix = value.substring(0, 4).toUpperCase();
    return _micomCodePattern.hasMatch(prefix) ? prefix : null;
  }

  /// Code for an endpoint keyed by `regserid` (the header is required
  /// there): the known code, else the `regserid` prefix.
  static String? forRegserid(String? facilityCode, String? regserid) =>
      normalize(facilityCode) ?? fromRegserid(regserid);

  /// `extra` for a request that needs the facility header (empty when
  /// [facilityCode] is blank).
  static Map<String, Object?> extra(String? facilityCode) {
    final code = normalize(facilityCode);
    return code == null ? const {} : {extraKey: code};
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final raw = options.extra[extraKey];
    final code = raw is String ? normalize(raw) : null;
    if (code != null) options.headers[headerName] = code;
    handler.next(options);
  }
}
