// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'booking_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class BookingLocalizationsVi extends BookingLocalizations {
  BookingLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get periodMorning => 'Sáng';

  @override
  String get periodAfternoon => 'Chiều';

  @override
  String get periodEvening => 'Tối';

  @override
  String get timeSlotRequired => 'Vui lòng chọn khung giờ khám';

  @override
  String get timeSlotEmpty => 'Không có khung giờ khám trống cho ngày này';

  @override
  String get sessionFull => 'Ca này đã đủ chỗ';

  @override
  String get sessionCrowded => 'Ca đông, Chăm sóc khách hàng sẽ gọi xác nhận';

  @override
  String slotBookedCount(int count) {
    return '$count đã đặt';
  }

  @override
  String get slotFullTag => 'Đã đủ';

  @override
  String get legendPast => 'Đã quá giờ';

  @override
  String get legendAvailable => 'Còn trống';

  @override
  String get statusBooked => 'Chờ tiếp nhận';

  @override
  String get statusAccepted => 'Đã tiếp nhận';

  @override
  String get statusConfirmed => 'Đã xác nhận';

  @override
  String get statusArrived => 'Đã đến khám';

  @override
  String get statusMissed => 'Bị nhỡ';

  @override
  String get statusCancelled => 'Đã huỷ';

  @override
  String get staffBooked => 'Đặt bởi CSKH';

  @override
  String get fullNameLabel => 'Họ và tên';

  @override
  String get fullNameHint => 'Nhập họ và tên';

  @override
  String get fullNameRequired => 'Vui lòng nhập họ và tên';

  @override
  String get phoneLabel => 'Số điện thoại';

  @override
  String get phoneHint => 'Nhập số điện thoại liên hệ';

  @override
  String get phoneRequired => 'Vui lòng nhập số điện thoại';

  @override
  String get phoneInvalid =>
      'Số điện thoại không hợp lệ, vui lòng nhập 10 chữ số bắt đầu từ số 0 hoặc +84';

  @override
  String get legendSelected => 'Đang chọn';
}
