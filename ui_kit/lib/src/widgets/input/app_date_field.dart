import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'app_field_shell.dart';
import 'reactive_app_text_field.dart';

enum DateFieldMode {
  /// Past or today only (e.g. date of birth).
  pastOrToday,

  /// Today or future only (e.g. appointment date).
  todayOrFuture,

  /// Any date (e.g. a from-to filter).
  any,
}

/// Date field backed by [ReactiveDatePicker], displayed `dd/MM/yyyy`.
class AppDateField extends StatefulWidget {
  const AppDateField({
    required this.form,
    required this.controlName,
    super.key,
    this.mode = DateFieldMode.any,
    this.label,
    this.isRequired = false,
    this.hintText,
    this.icon = Icons.calendar_today_outlined,
    this.prefixIcon,
    this.firstDate,
    this.lastDate,
    this.rangeEndControlName,
    this.onChanged,
    this.requiredMessage,
    this.futureMessage,
    this.pastMessage,
    this.outOfRangeMessage,
    this.rangeMessage,
    this.invalidMessage,
    this.selectableDayPredicate,
  });

  final FormGroup form;
  final String controlName;
  final DateFieldMode mode;
  final String? label;
  final bool isRequired;
  final String? hintText;
  final IconData? icon;

  /// Custom leading widget (e.g. an SVG `AppSvgIcon`); overrides [icon].
  final Widget? prefixIcon;
  final DateTime? firstDate;
  final DateTime? lastDate;

  /// When set, this control must be ≤ the control named [rangeEndControlName].
  final String? rangeEndControlName;
  final ValueChanged<DateTime?>? onChanged;
  final String? requiredMessage;
  final String? futureMessage;
  final String? pastMessage;
  final String? outOfRangeMessage;
  final String? rangeMessage;
  final String? invalidMessage;
  final SelectableDayPredicate? selectableDayPredicate;

  @override
  State<AppDateField> createState() => _AppDateFieldState();
}

class _AppDateFieldState extends State<AppDateField> {
  StreamSubscription<DateTime?>? _startSubscription;
  StreamSubscription<DateTime?>? _endSubscription;
  StreamSubscription<DateTime?>? _changeSubscription;
  bool _rangeInvalid = false;

  FormControl<DateTime> get _control =>
      widget.form.control(widget.controlName) as FormControl<DateTime>;

  @override
  void initState() {
    super.initState();
    _startSubscription = _control.valueChanges.listen((_) => _evaluateRange());
    _changeSubscription = _control.valueChanges.listen(
      (value) => widget.onChanged?.call(value),
    );
    final endName = widget.rangeEndControlName;
    if (endName != null) {
      _endSubscription = (widget.form.control(endName) as FormControl<DateTime>)
          .valueChanges
          .listen((_) => _evaluateRange());
    }
  }

  void _evaluateRange() {
    final endName = widget.rangeEndControlName;
    if (endName == null) return;
    final from = _control.value;
    final to = widget.form.control(endName).value as DateTime?;
    final invalid = from != null && to != null && from.isAfter(to);
    if (invalid != _rangeInvalid && mounted) {
      setState(() => _rangeInvalid = invalid);
    }
  }

  @override
  void dispose() {
    unawaited(_startSubscription?.cancel());
    unawaited(_endSubscription?.cancel());
    unawaited(_changeSubscription?.cancel());
    super.dispose();
  }

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  DateTime get _effectiveFirstDate {
    if (widget.firstDate != null) return widget.firstDate!;
    return widget.mode == DateFieldMode.todayOrFuture ? _today : DateTime(1900);
  }

  DateTime get _effectiveLastDate {
    if (widget.lastDate != null) return widget.lastDate!;
    switch (widget.mode) {
      case DateFieldMode.pastOrToday:
        return _today;
      case DateFieldMode.todayOrFuture:
        return _today.add(const Duration(days: 90));
      case DateFieldMode.any:
        return DateTime(2100);
    }
  }

  DateTime? _selectableInitialDate(SelectableDayPredicate predicate) {
    final first = _effectiveFirstDate;
    final last = _effectiveLastDate;
    var current = _control.value ?? _today;
    current = DateTime(current.year, current.month, current.day);
    if (!current.isBefore(first) &&
        !current.isAfter(last) &&
        predicate(current)) {
      return current;
    }
    for (
      var day = DateTime(first.year, first.month, first.day);
      !day.isAfter(last);
      day = DateTime(day.year, day.month, day.day + 1)
    ) {
      if (predicate(day)) return day;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final predicate = widget.selectableDayPredicate;
    final initialDate = predicate == null
        ? null
        : _selectableInitialDate(predicate);
    final effectivePredicate = initialDate == null ? null : predicate;

    return ReactiveDatePicker<DateTime>(
      formControlName: widget.controlName,
      firstDate: _effectiveFirstDate,
      lastDate: _effectiveLastDate,
      errorFormatText: widget.invalidMessage,
      fieldHintText: widget.hintText ?? 'Chọn ngày',
      errorInvalidText: widget.outOfRangeMessage ?? widget.invalidMessage,
      selectableDayPredicate: effectivePredicate,
      initialDate: initialDate,
      builder: (context, picker, child) {
        return AppFieldShell(
          label: widget.label ?? 'Ngày',
          isRequired: widget.isRequired,
          onLabelTap: () => picker.showPicker(),
          child: ReactiveAppTextField<DateTime>(
            formControlName: widget.controlName,
            hintText: widget.hintText ?? 'Chọn ngày',
            icon: widget.icon,
            prefixIcon: widget.prefixIcon,
            isRequired: false,
            readOnly: true,
            onTap: (_) => picker.showPicker(),
            valueAccessor: DateTimeValueAccessor(
              dateTimeFormat: DateFormat('dd/MM/yyyy'),
            ),
            externalErrorText: _rangeInvalid
                ? (widget.rangeMessage ?? 'Khoảng ngày không hợp lệ')
                : null,
            validationMessages: {
              ValidationMessage.required: (_) =>
                  widget.requiredMessage ?? 'Vui lòng chọn ngày',
              'futureDate': (_) =>
                  widget.futureMessage ??
                  widget.invalidMessage ??
                  'Ngày không được ở tương lai',
              'pastDate': (_) =>
                  widget.pastMessage ??
                  widget.invalidMessage ??
                  'Ngày không được ở quá khứ',
              ValidationMessage.compare: (_) =>
                  widget.pastMessage ??
                  widget.invalidMessage ??
                  'Ngày không hợp lệ',
            },
          ),
        );
      },
    );
  }
}
