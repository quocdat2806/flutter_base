import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:utils/utils.dart';

import '../../../../app/routes.dart';
import '../../../appointment/presentation/widgets/appointment_badges.dart';
import '../../../appointment/presentation/widgets/status_style.dart';
import '../bloc/home_bloc.dart';
import '../widgets/summary_card.dart';

/// Tổng quan công việc của CSKH: thẻ tổng quan + danh sách ngắn lịch cần xử lý.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const Duration summaryRefreshInterval = Duration(seconds: 60);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  Timer? _summaryTimer;

  HomeBloc get _bloc => context.read<HomeBloc>();
  bool get _isVisible =>
      mounted && TickerMode.getValuesNotifier(context).value.enabled;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _bloc.add(const HomeStarted());
    _startSummaryTimer();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        if (_summaryTimer != null) return;
        if (_isVisible) _bloc.add(const HomeSummaryRefreshRequested());
        _startSummaryTimer();
      case AppLifecycleState.hidden ||
          AppLifecycleState.paused ||
          AppLifecycleState.detached:
        _summaryTimer?.cancel();
        _summaryTimer = null;
      case AppLifecycleState.inactive:
        break;
    }
  }

  void _startSummaryTimer() {
    _summaryTimer?.cancel();
    _summaryTimer = Timer.periodic(
      HomePage.summaryRefreshInterval,
      (_) {
        if (_isVisible) _bloc.add(const HomeSummaryRefreshRequested());
      },
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _summaryTimer?.cancel();
    super.dispose();
  }

  Future<void> _refresh() async {
    _bloc.add(const HomeRefreshRequested());
    await _bloc.stream.firstWhere((s) => s.appointments.status != LoadStatus.loading);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final fullName = context.select(
      (SessionBloc<UserModel> b) => b.user?.fullName ?? '',
    );
    return AppBrandHeader(
      showBack: false,
      leading: Container(
        width: 40,
        height: 40,
        padding: EdgeInsets.all(t.space.xs),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: t.color.surfaceDefault,
        ),
        child: Center(
          child: Image.asset(
            AppImages.logo,
            package: AppAssets.package,
            fit: BoxFit.contain,
          ),
        ),
      ),
      titleWidget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'VIETLIFE',
            style: t.text.body.copyWith(
              color: t.color.textOnColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            'XIN CHÀO ${fullName.trim().toUpperCase()}',
            style: t.text.body.copyWith(color: t.color.textOnColor),
          ),
        ],
      ),
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) => RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(context.tokens.space.md),
            children: [
              _SectionHeader('Tổng quan'),
              SizedBox(height: t.space.xs),
              _summary(context, state),
              if (state.summary != null) ...[
                SizedBox(height: t.space.md),
                _HomeAppointments(state: state),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _summary(BuildContext context, HomeState state) {
    if (state.summary != null) {
      return SummaryCard(
        summary: state.summary!,
        isToday: state.isToday,
      );
    }
    if (state.summaryError != null) {
      return _SummaryError(message: state.summaryError!);
    }
    return const Padding(
      padding: EdgeInsets.all(32),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text, {this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return SizedBox(
      height: kMinInteractiveDimension,
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: t.text.title.copyWith(
                color: t.color.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class _HomeAppointments extends StatelessWidget {
  const _HomeAppointments({required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final list = state.appointments;
    final items = list.items;
    final bloc = context.read<HomeBloc>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeader(
          'Lịch cần xử lý',
          trailing: TextButton(
            onPressed: () => const AppointmentsRoute().go(context),
            child: const Text('Xem tất cả'),
          ),
        ),
        SizedBox(height: t.space.xs),
        if (list.status == LoadStatus.loading && items.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          )
        else if (list.status == LoadStatus.error && items.isEmpty)
          _HomeAppointmentMessage(
            message: 'Không tải được danh sách lịch cần xử lý',
            actionLabel: 'Thử lại',
            onPressed: () => bloc.add(const HomeStarted()),
          )
        else if (items.isEmpty)
          const _HomeAppointmentMessage(message: 'Không có lịch cần xử lý')
        else
          for (final item in items) ...[
            _HomeAppointmentCard(item: item),
            if (item != items.last) const SizedBox(height: 8),
          ],
      ],
    );
  }
}

class _HomeAppointmentCard extends StatelessWidget {
  const _HomeAppointmentCard({required this.item});

  final AppointmentModel item;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final statusColor = StatusStyle.colorOf(
      context,
      item.status,
      waitingStatus: item.waitingStatus,
    );
    final statusLabel = item.waitingStatus == WaitingStatus.missed
        ? StatusStyle.missedLabel
        : StatusStyle.labelOf(item.status);
    final phone = item.isUserDeleted || item.patientPhone.trim().isEmpty
        ? ''
        : PhoneFormatter.display(item.patientPhone);
    final date = item.appointmentDate == null
        ? 'Chưa có ngày khám'
        : DateFormatter.date(item.appointmentDate!);
    final time = item.startTime.isEmpty ? '' : ' (${item.formattedTime})';
    final clinic = item.facilityName.trim();

    return InkWell(
      key: Key('cskh-home-appointment-${item.id}'),
      borderRadius: BorderRadius.circular(t.radius.lg),
      onTap: () => AppointmentDetailRoute(id: item.id, $extra: item).push(context),
      child: Container(
        padding: EdgeInsets.all(t.space.sm + t.space.xxs),
        decoration: BoxDecoration(
          color: t.color.surfaceDefault,
          borderRadius: BorderRadius.circular(t.radius.lg),
          boxShadow: t.shadow(2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.patientFullName.trim().isEmpty
                  ? 'Khách hàng'
                  : item.patientFullName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: t.text.bodyEmphasis.copyWith(
                color: t.color.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (!item.isUserDeleted)
              InfoRow(
                icon: Icons.phone_outlined,
                iconSize: 22,
                label: 'Số điện thoại',
                value: phone,
              ),
            InfoRow(
              icon: Icons.event_outlined,
              iconSize: 22,
              label: 'Ngày khám',
              value: '$date$time',
            ),
            if (clinic.isNotEmpty)
              InfoRow(
                icon: Icons.local_hospital_outlined,
                iconSize: 22,
                label: 'Phòng khám',
                value: clinic,
              ),
            InfoRow(
              icon: Icons.flag_outlined,
              iconSize: 22,
              label: 'Trạng thái',
              value: statusLabel,
              valueColor: statusColor,
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeAppointmentMessage extends StatelessWidget {
  const _HomeAppointmentMessage({
    required this.message,
    this.actionLabel,
    this.onPressed,
  });

  final String message;
  final String? actionLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: t.space.sm + t.space.xxs,
        vertical: t.space.sm,
      ),
      decoration: BoxDecoration(
        color: t.color.surfaceDefault,
        borderRadius: BorderRadius.circular(t.radius.lg),
        border: Border.all(color: t.color.borderSubtle),
      ),
      child: Row(
        children: [
          Expanded(child: Text(message, style: t.text.bodySmall)),
          if (actionLabel != null) ...[
            const SizedBox(width: 8),
            TextButton(onPressed: onPressed, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}

class _SummaryError extends StatelessWidget {
  const _SummaryError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      key: const Key('cskh-summary-error'),
      padding: EdgeInsets.symmetric(
        horizontal: t.space.sm + t.space.xxs,
        vertical: t.space.sm,
      ),
      decoration: BoxDecoration(
        color: t.color.surfaceDefault,
        borderRadius: BorderRadius.circular(t.radius.lg),
        border: Border.all(color: t.color.borderSubtle),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, size: 18, color: t.color.feedbackDangerStrong),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Không tải được tổng quan: $message — kéo xuống để tải lại',
              style: t.text.caption.copyWith(color: t.color.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}
