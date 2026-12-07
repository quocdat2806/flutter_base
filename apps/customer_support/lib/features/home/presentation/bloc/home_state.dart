part of 'home_bloc.dart';

@freezed
abstract class HomeState with _$HomeState {
  const HomeState._();

  const factory HomeState({
    /// Thẻ tổng quan (D4) của ngày [summaryDate] (`null` = hôm nay).
    AppointmentSummaryModel? summary,
    String? summaryError,
    DateTime? summaryDate,
    DateTime? summaryDateTo,

    /// Danh sách ngắn lịch cần xử lý (BOOKED, mới đặt trước).
    @Default(PageLoadState<AppointmentModel>())
    PageLoadState<AppointmentModel> appointments,
  }) = _HomeState;

  bool get isToday => summaryDate == null && summaryDateTo == null;
}
