import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../data/cskh_appointment_filter.dart';
import '../../data/staff_option_model.dart';
import '../bloc/filter_options/cskh_filter_options_bloc.dart';
import '../widgets/appointment_labels.dart';

/// What the filter screen opens with: the list's current filter and the
/// facilities it already loaded.
final class CskhFilterArgs {
  const CskhFilterArgs({
    this.filter = const CskhAppointmentFilter(),
    this.facility,
    this.facilities = const [],
  });

  final CskhAppointmentFilter filter;
  final FacilityModel? facility;
  final List<FacilityModel> facilities;
}

/// Returned on "Apply"; `null` when backed out.
typedef CskhFilterResult = ({
  CskhAppointmentFilter filter,
  FacilityModel? facility,
});

/// Edits a draft of the list filter. Specialty / service / doctor need a
/// facility; changing the facility drops them.
class CskhAppointmentFilterPage extends StatefulWidget {
  const CskhAppointmentFilterPage({required this.args, super.key});

  final CskhFilterArgs args;

  @override
  State<CskhAppointmentFilterPage> createState() =>
      _CskhAppointmentFilterPageState();
}

class _CskhAppointmentFilterPageState extends State<CskhAppointmentFilterPage> {
  late var _filter = widget.args.filter;
  late var _facility = widget.args.facility;

  CskhFilterOptionsBloc get _options => context.read<CskhFilterOptionsBloc>();

  @override
  void initState() {
    super.initState();
    _options.add(CskhFilterOptionsEvent.facilityChanged(_facility?.id));
  }

  void _set(CskhAppointmentFilter f) => setState(() => _filter = f);

  void _selectFacility(FacilityModel? facility) {
    if (facility?.id == _facility?.id) return;
    setState(() {
      _facility = facility;
      _filter = _filter.withoutFacilityItems();
    });
    _options.add(CskhFilterOptionsEvent.facilityChanged(facility?.id));
  }

  Future<void> _pickDates() async {
    final now = DateTime.now();
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 1, 12, 31),
      initialDateRange: _filter.fromDate != null && _filter.toDate != null
          ? DateTimeRange(start: _filter.fromDate!, end: _filter.toDate!)
          : null,
    );
    if (range == null) return;
    _set(
      _filter.copyWith(
        fromDate: range.start,
        toDate: range.end,
        allDates: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final noFacility = _facility == null;
    Widget section(String title) => Padding(
      padding: EdgeInsets.only(top: t.space.lg, bottom: t.space.sm),
      child: Text(
        title,
        style: t.text.bodyEmphasis.copyWith(color: t.color.textPrimary),
      ),
    );
    Widget choices<T>(
      List<T> values,
      T selected,
      String Function(T) label,
      ValueChanged<T> onSelected,
    ) => Wrap(
      spacing: t.space.xs,
      runSpacing: t.space.xs,
      children: [
        for (final v in values)
          ChoiceChip(
            label: Text(label(v)),
            selected: v == selected,
            onSelected: (_) => onSelected(v),
          ),
      ],
    );

    return AppBrandHeader(
      title: 'Bộ lọc',
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                t.space.md,
                0,
                t.space.md,
                t.space.md,
              ),
              children: [
                section('Cơ sở'),
                AppPickerField<FacilityModel>(
                  key: const Key('filter-facility'),
                  hint: 'Tất cả cơ sở',
                  prefixIcon: Icons.local_hospital_outlined,
                  items: widget.args.facilities,
                  value: _facility,
                  itemTitle: (f) => f.name,
                  onChanged: _selectFacility,
                ),
                section('Trạng thái'),
                choices<AppointmentStatus?>(
                  cskhStatusTabs,
                  _filter.status,
                  (s) => statusLabel(context, s),
                  (s) => _set(_filter.copyWith(status: s)),
                ),
                section('Thời gian'),
                choices<CskhDateType>(
                  CskhDateType.values,
                  _filter.dateType,
                  (d) => d.label,
                  (d) => _set(_filter.copyWith(dateType: d)),
                ),
                SizedBox(height: t.space.sm),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('filter-dates'),
                        onPressed: _pickDates,
                        icon: const Icon(Icons.date_range),
                        label: Text(
                          _filter.fromDate == null && _filter.toDate == null
                              ? 'Từ hôm nay'
                              : _rangeText(_filter),
                        ),
                      ),
                    ),
                    SizedBox(width: t.space.sm),
                    FilterChip(
                      label: const Text('Mọi ngày'),
                      selected: _filter.allDates,
                      onSelected: (v) => _set(
                        _filter.copyWith(
                          allDates: v,
                          fromDate: v ? null : _filter.fromDate,
                          toDate: v ? null : _filter.toDate,
                        ),
                      ),
                    ),
                  ],
                ),
                section('Sắp xếp'),
                choices<CskhAppointmentSort>(
                  CskhAppointmentSort.values,
                  _filter.sort,
                  (s) => s.label,
                  (s) => _set(_filter.copyWith(sort: s)),
                ),
                section('Người tiếp nhận'),
                _StaffPicker(filter: _filter, onChanged: _set),
                section('Chuyên khoa, dịch vụ, bác sĩ'),
                if (noFacility)
                  Padding(
                    padding: EdgeInsets.only(bottom: t.space.sm),
                    child: Text(
                      'Chọn một cơ sở để lọc theo chuyên khoa, dịch vụ, bác sĩ.',
                      style: t.text.caption.copyWith(
                        color: t.color.textSecondary,
                      ),
                    ),
                  ),
                _CatalogPickers(
                  filter: _filter,
                  enabled: !noFacility,
                  onChanged: _set,
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.all(t.space.md),
              child: Row(
                children: [
                  Expanded(
                    child: AppButton.outlined(
                      key: const Key('filter-reset'),
                      label: 'Xoá bộ lọc',
                      onPressed: () {
                        _selectFacility(null);
                        _set(CskhAppointmentFilter(status: _filter.status));
                      },
                    ),
                  ),
                  SizedBox(width: t.space.sm),
                  Expanded(
                    child: AppButton(
                      key: const Key('filter-apply'),
                      label: 'Áp dụng',
                      onPressed: () =>
                          Navigator.of(context).pop<CskhFilterResult>((
                            filter: _filter,
                            facility: _facility,
                          )),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _rangeText(CskhAppointmentFilter f) {
    final from = f.fromDate == null ? '…' : formatDay(f.fromDate!);
    final to = f.toDate == null ? '…' : formatDay(f.toDate!);
    return '$from – $to';
  }
}

class _StaffPicker extends StatelessWidget {
  const _StaffPicker({required this.filter, required this.onChanged});

  final CskhAppointmentFilter filter;
  final ValueChanged<CskhAppointmentFilter> onChanged;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CskhFilterOptionsBloc, CskhFilterOptionsState>(
        buildWhen: (a, b) =>
            a.staff != b.staff || a.staffStatus != b.staffStatus,
        builder: (context, s) {
          final bloc = context.read<CskhFilterOptionsBloc>();
          final selected = filter.acceptedById == null
              ? null
              : s.staff
                        .where((x) => x.staffId == filter.acceptedById)
                        .firstOrNull ??
                    StaffOptionModel(
                      staffId: filter.acceptedById!,
                      fullName:
                          filter.acceptedByName ?? '#${filter.acceptedById}',
                    );
          return AppPickerField<StaffOptionModel>(
            key: const Key('filter-staff'),
            hint: 'Tất cả nhân viên',
            prefixIcon: Icons.support_agent_outlined,
            searchable: true,
            items: s.staff,
            isLoading: s.staffStatus == LoadStatus.loading,
            errorText: s.staffFailure?.displayMessage,
            onRetry: () =>
                bloc.add(const CskhFilterOptionsEvent.staffRequested()),
            onOpen: () =>
                bloc.add(const CskhFilterOptionsEvent.staffRequested()),
            value: selected,
            itemTitle: (x) => x.fullName,
            itemSubtitle: (x) =>
                x.active ? x.role : '${x.role ?? ''} · Đã khoá',
            onChanged: (x) => onChanged(
              filter.copyWith(
                acceptedById: x?.staffId,
                acceptedByName: x?.fullName,
              ),
            ),
          );
        },
      );
}

class _CatalogPickers extends StatelessWidget {
  const _CatalogPickers({
    required this.filter,
    required this.enabled,
    required this.onChanged,
  });

  final CskhAppointmentFilter filter;
  final bool enabled;
  final ValueChanged<CskhAppointmentFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return BlocBuilder<CskhFilterOptionsBloc, CskhFilterOptionsState>(
      builder: (context, s) {
        final bloc = context.read<CskhFilterOptionsBloc>();
        AppPickerField<T> picker<T>({
          required Key key,
          required String hint,
          required IconData icon,
          required FilterOptionList list,
          required PageLoadState<T> page,
          required T? value,
          required String Function(T) title,
          required CskhAppointmentFilter Function(T?) apply,
        }) => AppPickerField<T>(
          key: key,
          hint: hint,
          prefixIcon: icon,
          enabled: enabled,
          searchable: true,
          items: page.items,
          isLoading: page.status == LoadStatus.loading || page.isLoadingMore,
          hasMore: page.hasMore,
          errorText: page.failure?.displayMessage,
          onLoadMore: () =>
              bloc.add(CskhFilterOptionsEvent.moreRequested(list)),
          onRetry: () => bloc.add(
            page.items.isEmpty
                ? CskhFilterOptionsEvent.reloadRequested(list)
                : CskhFilterOptionsEvent.moreRequested(list),
          ),
          value: value,
          itemTitle: title,
          onChanged: (v) => onChanged(apply(v)),
        );

        return Column(
          spacing: t.space.sm,
          children: [
            picker<SpecialtyModel>(
              key: const Key('filter-specialty'),
              hint: 'Tất cả chuyên khoa',
              icon: Icons.medical_services_outlined,
              list: FilterOptionList.specialties,
              page: s.specialties,
              value: filter.specialty,
              title: (x) => x.name,
              apply: (x) => filter.copyWith(specialty: x),
            ),
            picker<MedicalServiceModel>(
              key: const Key('filter-service'),
              hint: 'Tất cả dịch vụ',
              icon: Icons.assignment_outlined,
              list: FilterOptionList.services,
              page: s.services,
              value: filter.service,
              title: (x) => x.name,
              apply: (x) => filter.copyWith(service: x),
            ),
            picker<DoctorModel>(
              key: const Key('filter-doctor'),
              hint: 'Tất cả bác sĩ',
              icon: Icons.person_pin_outlined,
              list: FilterOptionList.doctors,
              page: s.doctors,
              value: filter.doctor,
              title: (x) => x.displayName,
              apply: (x) => filter.copyWith(doctor: x),
            ),
          ],
        );
      },
    );
  }
}
