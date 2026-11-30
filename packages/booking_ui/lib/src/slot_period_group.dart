import 'package:repositories/appointment.dart';

/// Slots of one session, shown together (morning → afternoon → evening),
/// with the session's capacity when the backend sends it.
class SlotPeriodGroup {
  const SlotPeriodGroup({
    required this.code,
    required this.slots,
    this.session,
  });

  final String code;
  final List<TimeSlotModel> slots;
  final SlotSessionModel? session;

  static const _order = [
    SlotSessionModel.morning,
    SlotSessionModel.afternoon,
    SlotSessionModel.evening,
  ];

  /// Groups [slots] by [TimeSlotModel.periodCode]; known periods first in day
  /// order, unknown codes after them alphabetically.
  static List<SlotPeriodGroup> group(List<TimeSlotModel> slots) {
    final byCode = <String, List<TimeSlotModel>>{};
    for (final slot in slots) {
      byCode.putIfAbsent(slot.periodCode, () => []).add(slot);
    }
    int rank(String code) {
      final i = _order.indexOf(code);
      return i < 0 ? _order.length : i;
    }

    final codes = byCode.keys.toList()
      ..sort((a, b) {
        final byRank = rank(a).compareTo(rank(b));
        return byRank != 0 ? byRank : a.compareTo(b);
      });
    return [
      for (final code in codes)
        SlotPeriodGroup(
          code: code,
          slots: byCode[code]!,
          session: byCode[code]!
              .map((s) => s.session)
              .whereType<SlotSessionModel>()
              .firstOrNull,
        ),
    ];
  }
}
