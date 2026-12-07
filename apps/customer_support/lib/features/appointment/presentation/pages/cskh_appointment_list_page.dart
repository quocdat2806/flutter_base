import 'package:app_core/app_core.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:utils/utils.dart';

import '../../../../app/routes.dart';
import '../../data/cskh_appointment_filter.dart';
import '../bloc/list/cskh_appointment_list_bloc.dart';
import '../widgets/appointment_labels.dart';
import '../widgets/cskh_appointment_card.dart';
import 'cskh_appointment_filter_page.dart';

/// Appointments tab: search, status tabs, active filter chips, paged list.
class CskhAppointmentListPage extends StatefulWidget {
  const CskhAppointmentListPage({super.key});

  @override
  State<CskhAppointmentListPage> createState() =>
      _CskhAppointmentListPageState();
}

class _CskhAppointmentListPageState extends State<CskhAppointmentListPage>
    with SingleTickerProviderStateMixin {
  final _search = TextEditingController();
  final _debounce = Debouncer();
  late final _tabs = TabController(length: cskhStatusTabs.length, vsync: this);

  CskhAppointmentListBloc get _bloc => context.read<CskhAppointmentListBloc>();

  @override
  void dispose() {
    _search.dispose();
    _debounce.dispose();
    _tabs.dispose();
    super.dispose();
  }

  void _onSearch(String value, {bool now = false}) {
    setState(() {}); // clear button
    void send() => _bloc.add(CskhAppointmentListEvent.searchChanged(value));
    if (now) {
      _debounce.cancel();
      send();
    } else {
      _debounce.run(send);
    }
  }

  void _apply(CskhAppointmentFilter filter) =>
      _bloc.add(CskhAppointmentListEvent.filterApplied(filter));

  Future<void> _openFilter(CskhAppointmentListState state) async {
    final bloc = _bloc;
    final result = await AppointmentFilterRoute(
      $extra: CskhFilterArgs(
        filter: state.filter,
        facility: state.facility,
        facilities: state.facilities.items,
      ),
    ).push<CskhFilterResult>(context);
    if (result == null || bloc.isClosed) return;
    bloc.add(
      result.facility?.id == bloc.state.facility?.id
          ? CskhAppointmentListEvent.filterApplied(result.filter)
          : CskhAppointmentListEvent.facilitySelected(
              result.facility,
              filter: result.filter,
            ),
    );
  }

  Future<void> _openDetail(AppointmentModel item) async {
    final bloc = _bloc;
    await AppointmentDetailRoute(id: item.id, $extra: item).push<void>(context);
    // Another staff member may have accepted / confirmed it meanwhile.
    if (!bloc.isClosed) {
      bloc.add(const CskhAppointmentListEvent.refreshRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final myStaffId = context.select(
      (SessionBloc<UserModel> b) => b.user?.staffId,
    );
    return BlocConsumer<CskhAppointmentListBloc, CskhAppointmentListState>(
      listenWhen: (a, b) => a.filter.status != b.filter.status,
      listener: (_, state) =>
          _tabs.animateTo(cskhStatusTabs.indexOf(state.filter.status)),
      builder: (context, state) => AppBrandHeader(
        title: 'Danh sách đặt lịch',
        centerTitle: true,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                t.space.md,
                t.space.md,
                t.space.md,
                t.space.xs,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      key: const Key('cskh-search'),
                      controller: _search,
                      textInputAction: TextInputAction.search,
                      onChanged: _onSearch,
                      onSubmitted: (v) => _onSearch(v, now: true),
                      decoration: InputDecoration(
                        hintText: 'Mã lịch, tên hoặc SĐT',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: _search.text.isEmpty
                            ? null
                            : IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  _search.clear();
                                  _onSearch('', now: true);
                                },
                              ),
                      ),
                    ),
                  ),
                  SizedBox(width: t.space.sm),
                  IconButton.filledTonal(
                    key: const Key('cskh-open-filter'),
                    tooltip: 'Bộ lọc',
                    onPressed: () => _openFilter(state),
                    icon: const Icon(Icons.tune),
                  ),
                ],
              ),
            ),
            TabBar(
              controller: _tabs,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              onTap: (i) =>
                  _apply(state.filter.copyWith(status: cskhStatusTabs[i])),
              tabs: [
                for (final s in cskhStatusTabs)
                  Tab(text: statusLabel(context, s)),
              ],
            ),
            _FilterChips(
              state: state,
              onApply: _apply,
              myStaffId: myStaffId,
            ),
            Expanded(
              child: _Content(state: state, onOpen: _openDetail),
            ),
          ],
        ),
      ),
    );
  }
}

/// Active filters; ✕ removes one. The status is shown by the tabs.
class _FilterChips extends StatelessWidget {
  const _FilterChips({
    required this.state,
    required this.onApply,
    this.myStaffId,
  });

  final CskhAppointmentListState state;
  final ValueChanged<CskhAppointmentFilter> onApply;

  /// Staff id of the signed-in user; shows the "Lịch tôi tiếp nhận" chip.
  final int? myStaffId;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final f = state.filter;
    final bloc = context.read<CskhAppointmentListBloc>();
    final mine = myStaffId != null && f.acceptedById == myStaffId;
    Widget chip(String label, VoidCallback onDeleted) => Padding(
      padding: EdgeInsets.only(right: t.space.xs),
      child: InputChip(label: Text(label), onDeleted: onDeleted),
    );
    final chips = <Widget>[
      if (myStaffId != null)
        Padding(
          padding: EdgeInsets.only(right: t.space.xs),
          child: FilterChip(
            key: const Key('cskh-chip-mine'),
            label: const Text('Lịch tôi tiếp nhận'),
            selected: mine,
            onSelected: (_) => onApply(
              f.copyWith(
                acceptedById: mine ? null : myStaffId,
                acceptedByName: null,
              ),
            ),
          ),
        ),
      if (state.facility case final facility?)
        chip(
          'Cơ sở: ${facility.name}',
          () => bloc.add(const CskhAppointmentListEvent.facilitySelected(null)),
        ),
      if (f.sort != CskhAppointmentSort.appointmentTime)
        chip(
          'Sắp xếp: ${f.sort.label}',
          () => onApply(f.copyWith(sort: CskhAppointmentSort.appointmentTime)),
        ),
      if (f.allDates || f.fromDate != null || f.toDate != null)
        chip(
          '${f.dateType.label}: ${dateRangeLabel(f)}',
          () => onApply(
            f.copyWith(fromDate: null, toDate: null, allDates: false),
          ),
        ),
      if (f.specialty case final s?)
        chip(
          'Chuyên khoa: ${s.name}',
          () => onApply(f.copyWith(specialty: null)),
        ),
      if (f.service case final s?)
        chip('Dịch vụ: ${s.name}', () => onApply(f.copyWith(service: null))),
      if (f.doctor case final d?)
        chip(
          'Bác sĩ: ${d.displayName}',
          () => onApply(f.copyWith(doctor: null)),
        ),
      if (f.acceptedById case final id? when !mine)
        chip(
          'Tiếp nhận: ${f.acceptedByName ?? '#$id'}',
          () => onApply(f.copyWith(acceptedById: null, acceptedByName: null)),
        ),
    ];
    if (chips.isEmpty) return const SizedBox.shrink();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.fromLTRB(t.space.md, t.space.sm, t.space.md, 0),
      child: Row(children: chips),
    );
  }
}

String dateRangeLabel(CskhAppointmentFilter f) {
  if (f.allDates) return 'Mọi ngày';
  final from = f.fromDate == null ? null : formatDay(f.fromDate!);
  final to = f.toDate == null ? null : formatDay(f.toDate!);
  if (from != null && to != null) return '$from – $to';
  return from != null ? 'từ $from' : 'đến $to';
}

class _Content extends StatelessWidget {
  const _Content({required this.state, required this.onOpen});

  final CskhAppointmentListState state;
  final ValueChanged<AppointmentModel> onOpen;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final bloc = context.read<CskhAppointmentListBloc>();
    final list = state.appointments;
    final items = list.items;

    Future<void> refresh() async {
      bloc.add(const CskhAppointmentListEvent.refreshRequested());
      await bloc.stream.firstWhere(
        (s) => s.appointments.status != LoadStatus.loading,
      );
    }

    Widget fill(Widget child) => LayoutBuilder(
      builder: (_, c) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: SizedBox(height: c.maxHeight, child: child),
      ),
    );

    final Widget body;
    if (items.isEmpty && list.status != LoadStatus.error) {
      body = fill(
        list.status == LoadStatus.success
            ? AppEmptyState(
                icon: Icons.event_busy_outlined,
                title: state.search.isNotEmpty
                    ? 'Không tìm thấy lịch hẹn phù hợp'
                    : 'Không có lịch hẹn',
              )
            : const Center(child: CircularProgressIndicator()),
      );
    } else if (items.isEmpty) {
      body = fill(
        AppEmptyState(
          icon: Icons.error_outline,
          title: list.failure?.displayMessage ?? 'Có lỗi xảy ra',
          actionLabel: 'Thử lại',
          onAction: () =>
              bloc.add(const CskhAppointmentListEvent.refreshRequested()),
        ),
      );
    } else {
      body = NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (n.metrics.extentAfter < 400 && list.canLoadMore) {
            bloc.add(const CskhAppointmentListEvent.moreRequested());
          }
          return false;
        },
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(t.space.md),
          itemCount: items.length + 1,
          separatorBuilder: (_, _) => SizedBox(height: t.space.sm),
          itemBuilder: (context, i) {
            if (i < items.length) {
              return CskhAppointmentCard(
                item: items[i],
                onTap: () => onOpen(items[i]),
              );
            }
            if (list.isLoadingMore) {
              return const Center(child: CircularProgressIndicator());
            }
            if (list.failure != null && list.hasMore) {
              return Center(
                child: TextButton(
                  onPressed: () =>
                      bloc.add(const CskhAppointmentListEvent.moreRequested()),
                  child: const Text('Không tải thêm được — thử lại'),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      );
    }
    return Stack(
      children: [
        RefreshIndicator(onRefresh: refresh, child: body),
        // Reloading after a filter change: keep the old rows, show a bar.
        if (list.status == LoadStatus.loading && items.isNotEmpty)
          const LinearProgressIndicator(minHeight: 2),
      ],
    );
  }
}
