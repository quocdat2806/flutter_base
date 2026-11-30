import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'booking_localizations_en.dart';
import 'booking_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of BookingLocalizations
/// returned by `BookingLocalizations.of(context)`.
///
/// Applications need to include `BookingLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/booking_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: BookingLocalizations.localizationsDelegates,
///   supportedLocales: BookingLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the BookingLocalizations.supportedLocales
/// property.
abstract class BookingLocalizations {
  BookingLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static BookingLocalizations of(BuildContext context) {
    return Localizations.of<BookingLocalizations>(
      context,
      BookingLocalizations,
    )!;
  }

  static const LocalizationsDelegate<BookingLocalizations> delegate =
      _BookingLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @periodMorning.
  ///
  /// In vi, this message translates to:
  /// **'Sáng'**
  String get periodMorning;

  /// No description provided for @periodAfternoon.
  ///
  /// In vi, this message translates to:
  /// **'Chiều'**
  String get periodAfternoon;

  /// No description provided for @periodEvening.
  ///
  /// In vi, this message translates to:
  /// **'Tối'**
  String get periodEvening;

  /// No description provided for @timeSlotRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng chọn khung giờ khám'**
  String get timeSlotRequired;

  /// No description provided for @timeSlotEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có khung giờ khám trống cho ngày này'**
  String get timeSlotEmpty;

  /// No description provided for @sessionFull.
  ///
  /// In vi, this message translates to:
  /// **'Ca này đã đủ chỗ'**
  String get sessionFull;

  /// No description provided for @sessionCrowded.
  ///
  /// In vi, this message translates to:
  /// **'Ca đông, Chăm sóc khách hàng sẽ gọi xác nhận'**
  String get sessionCrowded;

  /// No description provided for @slotBookedCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} đã đặt'**
  String slotBookedCount(int count);

  /// No description provided for @slotFullTag.
  ///
  /// In vi, this message translates to:
  /// **'Đã đủ'**
  String get slotFullTag;

  /// No description provided for @legendPast.
  ///
  /// In vi, this message translates to:
  /// **'Đã quá giờ'**
  String get legendPast;

  /// No description provided for @legendAvailable.
  ///
  /// In vi, this message translates to:
  /// **'Còn trống'**
  String get legendAvailable;

  /// No description provided for @statusBooked.
  ///
  /// In vi, this message translates to:
  /// **'Chờ tiếp nhận'**
  String get statusBooked;

  /// No description provided for @statusAccepted.
  ///
  /// In vi, this message translates to:
  /// **'Đã tiếp nhận'**
  String get statusAccepted;

  /// No description provided for @statusConfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Đã xác nhận'**
  String get statusConfirmed;

  /// No description provided for @statusArrived.
  ///
  /// In vi, this message translates to:
  /// **'Đã đến khám'**
  String get statusArrived;

  /// No description provided for @statusMissed.
  ///
  /// In vi, this message translates to:
  /// **'Bị nhỡ'**
  String get statusMissed;

  /// No description provided for @statusCancelled.
  ///
  /// In vi, this message translates to:
  /// **'Đã huỷ'**
  String get statusCancelled;

  /// No description provided for @staffBooked.
  ///
  /// In vi, this message translates to:
  /// **'Đặt bởi CSKH'**
  String get staffBooked;

  /// No description provided for @fullNameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Họ và tên'**
  String get fullNameLabel;

  /// No description provided for @fullNameHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập họ và tên'**
  String get fullNameHint;

  /// No description provided for @fullNameRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập họ và tên'**
  String get fullNameRequired;

  /// No description provided for @phoneLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại'**
  String get phoneLabel;

  /// No description provided for @phoneHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập số điện thoại liên hệ'**
  String get phoneHint;

  /// No description provided for @phoneRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập số điện thoại'**
  String get phoneRequired;

  /// No description provided for @phoneInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại không hợp lệ, vui lòng nhập 10 chữ số bắt đầu từ số 0 hoặc +84'**
  String get phoneInvalid;

  /// No description provided for @legendSelected.
  ///
  /// In vi, this message translates to:
  /// **'Đang chọn'**
  String get legendSelected;
}

class _BookingLocalizationsDelegate
    extends LocalizationsDelegate<BookingLocalizations> {
  const _BookingLocalizationsDelegate();

  @override
  Future<BookingLocalizations> load(Locale locale) {
    return SynchronousFuture<BookingLocalizations>(
      lookupBookingLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_BookingLocalizationsDelegate old) => false;
}

BookingLocalizations lookupBookingLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return BookingLocalizationsEn();
    case 'vi':
      return BookingLocalizationsVi();
  }

  throw FlutterError(
    'BookingLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
