// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppointmentSummaryModel _$AppointmentSummaryModelFromJson(
  Map<String, dynamic> json,
) => _AppointmentSummaryModel(
  date: json['date'] as String? ?? '',
  dateTo: json['dateTo'] as String? ?? '',
  openBooked: (json['openBooked'] as num?)?.toInt(),
  openAccepted: (json['openAccepted'] as num?)?.toInt(),
  createdCount: (json['createdCount'] as num?)?.toInt() ?? 0,
  total: (json['total'] as num?)?.toInt() ?? 0,
  booked: (json['booked'] as num?)?.toInt() ?? 0,
  accepted: (json['accepted'] as num?)?.toInt() ?? 0,
  confirmed: (json['confirmed'] as num?)?.toInt() ?? 0,
  waitingForExam: (json['waitingForExam'] as num?)?.toInt() ?? 0,
  cancelled: (json['cancelled'] as num?)?.toInt() ?? 0,
  missed: (json['missed'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$AppointmentSummaryModelToJson(
  _AppointmentSummaryModel instance,
) => <String, dynamic>{
  'date': instance.date,
  'dateTo': instance.dateTo,
  'openBooked': instance.openBooked,
  'openAccepted': instance.openAccepted,
  'createdCount': instance.createdCount,
  'total': instance.total,
  'booked': instance.booked,
  'accepted': instance.accepted,
  'confirmed': instance.confirmed,
  'waitingForExam': instance.waitingForExam,
  'cancelled': instance.cancelled,
  'missed': instance.missed,
};
