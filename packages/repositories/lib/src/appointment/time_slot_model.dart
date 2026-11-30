import 'package:freezed_annotation/freezed_annotation.dart';

import '../base/json_converters.dart';
import 'appointment_model.dart';

part 'time_slot_model.freezed.dart';
part 'time_slot_model.g.dart';

/// Opening session of a facility that holds a slot (`slot.session`).
/// Capacity is advisory unless [hardLimit].
@freezed
abstract class SlotSessionModel with _$SlotSessionModel {
  const SlotSessionModel._();

  const factory SlotSessionModel({
    int? id,

    /// [morning] | [afternoon] | [evening].
    @Default('') String code,

    /// Opening hours of the session (`HH:mm[:ss]`), shown next to its name.
    @Default('') String startTime,
    @Default('') String endTime,

    /// `null` = unlimited.
    int? capacity,
    @Default(0) int booked,

    /// `max(capacity − booked, 0)`; `null` when unlimited.
    int? remaining,

    /// `true` ⇒ full means blocked (409 `SLOT_FULL`), else only a warning.
    @Default(false) bool hardLimit,
  }) = _SlotSessionModel;

  factory SlotSessionModel.fromJson(Map<String, dynamic> json) =>
      _$SlotSessionModelFromJson(json);

  static const morning = 'MORNING';
  static const afternoon = 'AFTERNOON';
  static const evening = 'EVENING';

  String get normalizedCode => code.trim().toUpperCase();

  /// Places left (computed from [capacity] / [booked] when [remaining] is
  /// missing); `null` = unlimited.
  int? get remainingSlots {
    final total = capacity;
    if (total == null) return null;
    final value = remaining ?? (total - booked);
    return value < 0 ? 0 : value;
  }

  bool get isOverCapacity => remainingSlots == 0;

  /// Full and blocking ⇒ its slots can't be picked.
  bool get isFull => hardLimit && isOverCapacity;

  /// Full but only a warning ⇒ still bookable, staff will call back.
  bool get isCrowded => !hardLimit && isOverCapacity;
}

/// A 30-minute booking slot (`GET slots`).
@freezed
abstract class TimeSlotModel with _$TimeSlotModel {
  const TimeSlotModel._();

  const factory TimeSlotModel({
    required int id,
    @LenientDateTimeConverter() DateTime? date,
    @Default('') String startTime,
    @Default('') String endTime,
    SlotSessionModel? session,

    /// App bookings in this slot (display only; capacity is per session).
    @Default(0) int bookedCount,

    /// Already started today: shown greyed out, not selectable.
    @Default(false) bool past,
  }) = _TimeSlotModel;

  factory TimeSlotModel.fromJson(Map<String, dynamic> json) =>
      _$TimeSlotModelFromJson(json);

  String get formattedTime => hhmm(startTime);

  /// Session code, else derived from the start hour (< 12 morning,
  /// < 17 afternoon, otherwise evening).
  String get periodCode {
    final code = session?.normalizedCode ?? '';
    if (code.isNotEmpty) return code;
    final hour = int.tryParse(startTime.split(':').first);
    if (hour == null || hour < 12) return SlotSessionModel.morning;
    return hour < 17 ? SlotSessionModel.afternoon : SlotSessionModel.evening;
  }

  bool get isSelectable => !past && !(session?.isFull ?? false);
}
