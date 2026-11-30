// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_slot_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SlotSessionModel _$SlotSessionModelFromJson(Map<String, dynamic> json) =>
    _SlotSessionModel(
      id: (json['id'] as num?)?.toInt(),
      code: json['code'] as String? ?? '',
      startTime: json['startTime'] as String? ?? '',
      endTime: json['endTime'] as String? ?? '',
      capacity: (json['capacity'] as num?)?.toInt(),
      booked: (json['booked'] as num?)?.toInt() ?? 0,
      remaining: (json['remaining'] as num?)?.toInt(),
      hardLimit: json['hardLimit'] as bool? ?? false,
    );

Map<String, dynamic> _$SlotSessionModelToJson(_SlotSessionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'capacity': instance.capacity,
      'booked': instance.booked,
      'remaining': instance.remaining,
      'hardLimit': instance.hardLimit,
    };

_TimeSlotModel _$TimeSlotModelFromJson(Map<String, dynamic> json) =>
    _TimeSlotModel(
      id: (json['id'] as num).toInt(),
      date: const LenientDateTimeConverter().fromJson(json['date']),
      startTime: json['startTime'] as String? ?? '',
      endTime: json['endTime'] as String? ?? '',
      session: json['session'] == null
          ? null
          : SlotSessionModel.fromJson(json['session'] as Map<String, dynamic>),
      bookedCount: (json['bookedCount'] as num?)?.toInt() ?? 0,
      past: json['past'] as bool? ?? false,
    );

Map<String, dynamic> _$TimeSlotModelToJson(_TimeSlotModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': const LenientDateTimeConverter().toJson(instance.date),
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'session': instance.session,
      'bookedCount': instance.bookedCount,
      'past': instance.past,
    };
