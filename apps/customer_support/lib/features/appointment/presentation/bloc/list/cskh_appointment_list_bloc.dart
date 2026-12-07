import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:repositories/repositories.dart';

import '../../../data/cskh_appointment_filter.dart';
import '../../../data/cskh_appointment_repository.dart';

part 'cskh_appointment_list_bloc.freezed.dart';
part 'cskh_appointment_list_event.dart';
part 'cskh_appointment_list_state.dart';

/// Staff appointment list: facility, filter, search, paging.
final class CskhAppointmentListBloc
    extends Bloc<CskhAppointmentListEvent, CskhAppointmentListState> {
  CskhAppointmentListBloc(this._repo, this._facilities)
    : super(const CskhAppointmentListState()) {
    on<CskhAppointmentListStarted>(_onStarted);
    on<CskhAppointmentListFacilitySelected>(_onFacilitySelected);
    on<CskhAppointmentListFilterApplied>(
      (e, emit) => _reload(emit, state.copyWith(filter: e.filter)),
    );
    on<CskhAppointmentListSearchChanged>(_onSearchChanged);
    on<CskhAppointmentListRefreshRequested>((_, emit) => _reload(emit, state));
    on<CskhAppointmentListMoreRequested>(_onMore);
  }

  final CskhAppointmentRepository _repo;
  final FacilityRepository _facilities;

  /// Bumped per first-page load; a response of an older one is dropped.
  int _generation = 0;

  Future<void> _onStarted(
    CskhAppointmentListStarted event,
    Emitter<CskhAppointmentListState> emit,
  ) async {
    emit(state.copyWith(facilities: state.facilities.loading()));
    await Future.wait([
      _reload(emit, state),
      // The backend serves fewer than 100 facilities: one page is all.
      _facilities
          .getFacilities(size: 100)
          .then(
            (r) => emit.isDone
                ? null
                : emit(
                    state.copyWith(
                      facilities: r.match(
                        state.facilities.failed,
                        state.facilities.loaded,
                      ),
                    ),
                  ),
          ),
    ]);
  }

  Future<void> _onFacilitySelected(
    CskhAppointmentListFacilitySelected event,
    Emitter<CskhAppointmentListState> emit,
  ) {
    final filter = event.filter ?? state.filter;
    return _reload(
      emit,
      state.copyWith(
        facility: event.facility,
        filter: event.facility?.id == state.facility?.id
            ? filter
            : filter.withoutFacilityItems(),
      ),
    );
  }

  Future<void> _onSearchChanged(
    CskhAppointmentListSearchChanged event,
    Emitter<CskhAppointmentListState> emit,
  ) {
    final search = event.query.trim();
    if (search == state.search) return Future.value();
    return _reload(emit, state.copyWith(search: search));
  }

  Future<void> _reload(
    Emitter<CskhAppointmentListState> emit,
    CskhAppointmentListState next,
  ) async {
    final generation = ++_generation;
    emit(next.copyWith(appointments: next.appointments.loading()));
    final result = await _fetch(1);
    if (emit.isDone || generation != _generation) return;
    emit(
      state.copyWith(
        appointments: result.match(
          state.appointments.failed,
          state.appointments.loaded,
        ),
      ),
    );
  }

  Future<void> _onMore(
    CskhAppointmentListMoreRequested event,
    Emitter<CskhAppointmentListState> emit,
  ) async {
    final list = state.appointments;
    if (!list.canLoadMore || list.status == LoadStatus.loading) return;
    final generation = _generation;
    emit(state.copyWith(appointments: list.loadingMore()));
    final result = await _fetch(list.nextPage);
    if (emit.isDone || generation != _generation) return;
    emit(
      state.copyWith(
        appointments: result.match(
          state.appointments.failed,
          state.appointments.appended,
        ),
      ),
    );
  }

  AsyncResult<Paginated<AppointmentModel>> _fetch(int page) =>
      _repo.getAppointments(
        facilityId: state.facility?.id,
        filter: state.filter,
        search: state.search,
        page: page,
      );
}
