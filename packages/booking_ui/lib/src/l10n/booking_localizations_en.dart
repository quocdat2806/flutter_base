// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'booking_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class BookingLocalizationsEn extends BookingLocalizations {
  BookingLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get periodMorning => 'Morning';

  @override
  String get periodAfternoon => 'Afternoon';

  @override
  String get periodEvening => 'Evening';

  @override
  String get timeSlotRequired => 'Please select a time slot';

  @override
  String get timeSlotEmpty => 'No available time slots for this date';

  @override
  String get sessionFull => 'This session is full';

  @override
  String get sessionCrowded =>
      'Busy session, customer care will call to confirm';

  @override
  String slotBookedCount(int count) {
    return '$count booked';
  }

  @override
  String get slotFullTag => 'Full';

  @override
  String get legendPast => 'Past';

  @override
  String get legendAvailable => 'Available';

  @override
  String get statusBooked => 'Awaiting';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusArrived => 'Checked in';

  @override
  String get statusMissed => 'Missed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get staffBooked => 'Booked by customer care';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get fullNameHint => 'Enter your full name';

  @override
  String get fullNameRequired => 'Please enter your full name';

  @override
  String get phoneLabel => 'Phone number';

  @override
  String get phoneHint => 'Enter contact phone number';

  @override
  String get phoneRequired => 'Please enter your phone number';

  @override
  String get phoneInvalid =>
      'Invalid phone number. Please enter 10 digits starting with 0 or +84';

  @override
  String get legendSelected => 'Selected';
}
