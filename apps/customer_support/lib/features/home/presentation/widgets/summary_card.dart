import 'package:flutter/material.dart';
import 'package:repositories/repositories.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../appointment/presentation/widgets/status_style.dart';
import '../../data/appointment_summary_model.dart';

/// Một phần của thẻ tổng quan (D4): nhãn + màu theo trạng thái.
class SummarySegment {
  const SummarySegment(this.key, this.label, this.color, this.count);

  final String key;
  final String label;
  final Color color;
  final int count;

  static List<SummarySegment> of(
    BuildContext context,
    AppointmentSummaryModel s,
  ) {
    Color color(AppointmentStatus status) =>
        StatusStyle.colorOf(context, status);
    return [
      SummarySegment(
        'booked',
        StatusStyle.labelOf(AppointmentStatus.booked),
        color(AppointmentStatus.booked),
        s.booked,
      ),
      SummarySegment(
        'accepted',
        StatusStyle.labelOf(AppointmentStatus.accepted),
        color(AppointmentStatus.accepted),
        s.accepted,
      ),
      SummarySegment(
        'confirmed',
        StatusStyle.labelOf(AppointmentStatus.confirmed),
        color(AppointmentStatus.confirmed),
        s.confirmed,
      ),
      SummarySegment(
        'waitingForExam',
        StatusStyle.labelOf(AppointmentStatus.waitingForExam),
        color(AppointmentStatus.waitingForExam),
        s.waitingForExam,
      ),
      SummarySegment(
        'cancelled',
        StatusStyle.labelOf(AppointmentStatus.cancelled),
        color(AppointmentStatus.cancelled),
        s.cancelled,
      ),
      SummarySegment(
        'missed',
        StatusStyle.missedLabel,
        Colors.orange.shade700,
        s.missed,
      ),
    ];
  }
}

/// Thẻ tổng quan ở Trang chủ CSKH: số lịch theo ngày và trạng thái.
/// [isToday] = ngày của [summary] là hôm nay.
class SummaryCard extends StatelessWidget {
  const SummaryCard({
    required this.summary,
    this.isToday = true,
    super.key,
  });

  final AppointmentSummaryModel summary;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final segments = SummarySegment.of(context, summary);
    final hasRange =
        summary.dateTo.isNotEmpty && summary.dateTo != summary.date;
    final dateLabel = hasRange
        ? '${summary.date} – ${summary.dateTo}'
        : '${isToday ? 'Hôm nay' : 'Ngày'} ${summary.date}';
    return Container(
      key: const Key('cskh-summary-card'),
      padding: EdgeInsets.all(t.space.sm + t.space.xxs),
      decoration: BoxDecoration(
        color: t.color.surfaceDefault,
        borderRadius: BorderRadius.circular(t.radius.lg),
        boxShadow: t.shadow(2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  dateLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: t.text.bodySmall.copyWith(
                    color: t.color.textSecondary,
                  ),
                ),
              ),
              SizedBox(width: t.space.xs),
              Text(
                summary.total == 0
                    ? 'Chưa có lịch hẹn mới'
                    : '${summary.total} lịch hẹn',
                key: const Key('cskh-summary-total'),
                style: t.text.bodyEmphasis.copyWith(
                  color: t.color.interactivePrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: t.space.sm + t.space.xxs),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _legendColumn(context, segments.take(3).toList()),
              SizedBox(width: t.space.sm),
              _legendColumn(context, segments.skip(3).toList()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legendColumn(BuildContext context, List<SummarySegment> items) {
    final t = context.tokens;
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) SizedBox(height: t.space.xs),
            _LegendItem(segment: items[i]),
          ],
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.segment});

  final SummarySegment segment;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Row(
      key: Key('cskh-summary-${segment.key}'),
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: segment.color, shape: BoxShape.circle),
        ),
        SizedBox(width: t.space.xs),
        Expanded(
          child: Text(
            segment.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: t.text.bodySmall.copyWith(color: t.color.textSecondary),
          ),
        ),
        SizedBox(width: t.space.xxs),
        Text(
          '${segment.count}',
          style: t.text.bodySmallEmphasis.copyWith(color: t.color.textPrimary),
        ),
      ],
    );
  }
}

