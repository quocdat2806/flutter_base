import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:repositories/repositories.dart';

import '../../../data/cskh_appointment_repository.dart';
import '../../../data/staff_option_model.dart';

part 'cskh_filter_options_bloc.freezed.dart';
part 'cskh_filter_options_event.dart';
part 'cskh_filter_options_state.dart';

enum FilterOptionList { specialties, services, doctors }

/// Choices of the filter screen: specialties, services and doctors of one
/// facility (each paged on its own, not narrowed by one another) and the
/// staff for "accepted by".
final class CskhFilterOptionsBloc
    extends Bloc<CskhFilterOptionsEvent, CskhFilterOptionsState> {
  CskhFilterOptionsBloc(this._facilities, this._repo)
    : super(const CskhFilterOptionsState()) {
    on<CskhFilterOptionsFacilityChanged>(_onFacilityChanged);
    on<CskhFilterOptionsReloadRequested>((e, emit) => _load(e.list, emit));
    on<CskhFilterOptionsMoreRequested>(
      (e, emit) => _load(e.list, emit, more: true),
    );
    on<CskhFilterOptionsStaffRequested>(_onStaffRequested);
  }

  static const _pageSize = 100;

  final FacilityRepository _facilities;
  final CskhAppointmentRepository _repo;
  final _generation = {for (final l in FilterOptionList.values) l: 0};

  Future<void> _onFacilityChanged(
    CskhFilterOptionsFacilityChanged event,
    Emitter<CskhFilterOptionsState> emit,
  ) async {
    if (event.facilityId == state.facilityId) return;
    for (final l in FilterOptionList.values) {
      _generation[l] = _generation[l]! + 1;
    }
    // Staff do not depend on the facility: kept.
    emit(
      state.copyWith(
        facilityId: event.facilityId,
        specialties: const PageLoadState(),
        services: const PageLoadState(),
        doctors: const PageLoadState(),
      ),
    );
    if (event.facilityId == null) return;
    await Future.wait([
      for (final l in FilterOptionList.values) _load(l, emit),
    ]);
  }

  Future<void> _load(
    FilterOptionList list,
    Emitter<CskhFilterOptionsState> emit, {
    bool more = false,
  }) {
    final facilityId = state.facilityId;
    if (facilityId == null) return Future.value();
    return switch (list) {
      FilterOptionList.specialties => _loadPage(
        list,
        emit,
        more: more,
        read: (s) => s.specialties,
        write: (s, v) => s.copyWith(specialties: v),
        fetch: (page) => _facilities.getSpecialties(
          facilityId: facilityId,
          page: page,
          size: _pageSize,
        ),
      ),
      FilterOptionList.services => _loadPage(
        list,
        emit,
        more: more,
        read: (s) => s.services,
        write: (s, v) => s.copyWith(services: v),
        fetch: (page) => _facilities.getServices(
          facilityId: facilityId,
          page: page,
          size: _pageSize,
        ),
      ),
      FilterOptionList.doctors => _loadPage(
        list,
        emit,
        more: more,
        read: (s) => s.doctors,
        write: (s, v) => s.copyWith(doctors: v),
        fetch: (page) => _facilities.getDoctors(
          facilityId: facilityId,
          page: page,
          size: _pageSize,
        ),
      ),
    };
  }

  // shortcut: same first/next-page flow as BookingCatalogBloc._loadPage;
  // extract a shared helper when a third bloc needs it.
  Future<void> _loadPage<T>(
    FilterOptionList list,
    Emitter<CskhFilterOptionsState> emit, {
    required PageLoadState<T> Function(CskhFilterOptionsState) read,
    required CskhFilterOptionsState Function(
      CskhFilterOptionsState,
      PageLoadState<T>,
    )
    write,
    required AsyncResult<Paginated<T>> Function(int page) fetch,
    bool more = false,
  }) async {
    final current = read(state);
    if (more && !current.canLoadMore) return;
    final generation = more
        ? _generation[list]!
        : (_generation[list] = _generation[list]! + 1);
    emit(write(state, more ? current.loadingMore() : current.loading()));
    final result = await fetch(more ? current.nextPage : 1);
    if (emit.isDone || generation != _generation[list]) return;
    final now = read(state);
    emit(
      write(state, result.match(now.failed, more ? now.appended : now.loaded)),
    );
  }

  Future<void> _onStaffRequested(
    CskhFilterOptionsStaffRequested event,
    Emitter<CskhFilterOptionsState> emit,
  ) async {
    if (state.staffStatus == LoadStatus.loading ||
        state.staffStatus == LoadStatus.success) {
      return;
    }
    emit(state.copyWith(staffStatus: LoadStatus.loading, staffFailure: null));
    final result = await _repo.getStaff();
    if (emit.isDone) return;
    emit(
      result.match(
        (f) => state.copyWith(staffStatus: LoadStatus.error, staffFailure: f),
        (staff) =>
            state.copyWith(staffStatus: LoadStatus.success, staff: staff),
      ),
    );
  }
}
