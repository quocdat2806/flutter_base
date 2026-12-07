import 'package:freezed_annotation/freezed_annotation.dart';

part 'appointment_summary_model.freezed.dart';
part 'appointment_summary_model.g.dart';

/// Tổng quan lịch CSKH: [createdCount] đếm lịch tạo trong ngày [date], theo giờ
/// Việt Nam, bất kể ngày hẹn. Các số còn lại đếm lịch hẹn trong ngày [date]
/// theo trạng thái, không trùng nhau và cộng lại bằng [total].
@freezed
abstract class AppointmentSummaryModel
    with _$AppointmentSummaryModel {
  const factory AppointmentSummaryModel({
    /// `dd/MM/yyyy`.
    @Default('') String date,
    @Default('') String dateTo,
    int? openBooked,
    int? openAccepted,
    @Default(0) int createdCount,
    @Default(0) int total,
    @Default(0) int booked,
    @Default(0) int accepted,

    /// `CONFIRMED` / `WAITING_FOR_EXAM` chưa nhỡ; lịch nhỡ đếm riêng ở [missed].
    @Default(0) int confirmed,
    @Default(0) int waitingForExam,
    @Default(0) int cancelled,
    @Default(0) int missed,
  }) = _AppointmentSummaryModel;

  factory AppointmentSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentSummaryModelFromJson(json);
}
