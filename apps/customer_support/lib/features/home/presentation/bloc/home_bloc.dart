import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:repositories/repositories.dart';

import '../../data/appointment_summary_model.dart';
import '../../../appointment/data/cskh_appointment_filter.dart';
import '../../../appointment/data/cskh_appointment_repository.dart';

part 'home_bloc.freezed.dart';
part 'home_event.dart';
part 'home_state.dart';

/// Tổng quan công việc của CSKH trên Trang chủ: thẻ tổng quan + danh sách ngắn
/// lịch cần xử lý.
final class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._repo) : super(const HomeState()) {
    on<HomeStarted>(_onStarted);
    on<HomeSummaryDateChanged>(_onSummaryDateChanged);
    on<HomeRefreshRequested>(_onRefresh);
    on<HomeSummaryRefreshRequested>((_, emit) => _fetchSummary(emit, keepOnError: true));
  }

  final CskhAppointmentRepository _repo;

  /// Tăng mỗi lần tải thẻ tổng quan: lần cũ về trễ ⇒ bỏ, không đè số mới.
  int _summaryRequestId = 0;

  /// Cơ sở + ngày của thẻ đang hiện: tự làm mới lỗi chỉ giữ thẻ khi đúng.
  (DateTime?, DateTime?)? _summaryFor;

  Future<void> _onStarted(
    HomeStarted event,
    Emitter<HomeState> emit,
  ) => Future.wait([_fetchSummary(emit), _fetchAppointments(emit)]);

  Future<void> _onRefresh(
    HomeRefreshRequested event,
    Emitter<HomeState> emit,
  ) => Future.wait([
    _fetchSummary(emit, keepOnError: true),
    _fetchAppointments(emit),
  ]);

  Future<void> _fetchSummary(
    Emitter<HomeState> emit, {
    bool keepOnError = false,
  }) async {
    final requestId = ++_summaryRequestId;
    final key = (state.summaryDate, state.summaryDateTo);
    final result = await _repo.getAppointmentSummary(
      date: state.summaryDate,
      dateTo: state.summaryDateTo,
    );
    if (emit.isDone || requestId != _summaryRequestId) return;
    result.fold(
      (failure) {
        if (keepOnError && state.summary != null && _summaryFor == key) return;
        emit(state.copyWith(summary: null, summaryError: failure.displayMessage));
      },
      (summary) {
        _summaryFor = key;
        emit(state.copyWith(summary: summary, summaryError: null));
      },
    );
  }

  Future<void> _fetchAppointments(Emitter<HomeState> emit) async {
    emit(state.copyWith(appointments: state.appointments.loading()));
    final result = await _repo.getAppointments(
      filter: const CskhAppointmentFilter(
        status: AppointmentStatus.booked,
        allDates: true,
        sort: CskhAppointmentSort.createdDesc,
      ),
      size: 20,
    );
    if (emit.isDone) return;
    emit(
      state.copyWith(
        appointments: result.match(
          state.appointments.failed,
          (page) => state.appointments.loaded(
            Paginated(
              items: page.items
                  .where((a) => a.status == AppointmentStatus.booked)
                  .take(5)
                  .toList(growable: false),
              page: page.page,
              pageSize: page.pageSize,
              total: page.total,
              knownHasMore: false,
            ),
          ),
        ),
      ),
    );
  }

  /// Ngày của thẻ tổng quan; hôm nay lưu `null` để qua nửa đêm vẫn là "hôm nay".
  Future<void> _onSummaryDateChanged(
    HomeSummaryDateChanged event,
    Emitter<HomeState> emit,
  ) async {
    final picked = event.date;
    final now = DateTime.now();
    final day = picked == null
        ? null
        : DateTime(picked.year, picked.month, picked.day);
    final date =
        day == DateTime(now.year, now.month, now.day) &&
            (event.dateTo == null || event.dateTo == day)
        ? null
        : day;
    final to = event.dateTo == null
        ? null
        : DateTime(event.dateTo!.year, event.dateTo!.month, event.dateTo!.day);
    if (to != null &&
        day != null &&
        (to.isBefore(day) || to.difference(day).inDays > 365)) {
      return;
    }
    final end = to == day ? null : to;
    if (date == state.summaryDate && end == state.summaryDateTo) return;
    emit(state.copyWith(summaryDate: date, summaryDateTo: end));
    await _fetchSummary(emit);
  }
}
