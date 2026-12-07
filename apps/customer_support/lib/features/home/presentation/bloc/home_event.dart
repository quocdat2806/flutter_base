part of 'home_bloc.dart';

@freezed
sealed class HomeEvent with _$HomeEvent {
  /// Tải lần đầu: thẻ tổng quan + danh sách lịch cần xử lý.
  const factory HomeEvent.started() = HomeStarted;

  /// Ngày của thẻ tổng quan; `null` / hôm nay = hôm nay.
  const factory HomeEvent.summaryDateChanged(
    DateTime? date, {
    DateTime? dateTo,
  }) = HomeSummaryDateChanged;

  /// Kéo làm mới: tải lại cả thẻ tổng quan lẫn danh sách lịch.
  const factory HomeEvent.refreshRequested() = HomeRefreshRequested;

  /// Tự làm mới nhẹ (60 giây): chỉ thẻ tổng quan, giữ thẻ khi lỗi.
  const factory HomeEvent.summaryRefreshRequested() =
      HomeSummaryRefreshRequested;
}
