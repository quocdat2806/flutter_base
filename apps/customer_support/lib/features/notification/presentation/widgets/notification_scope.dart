import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/notification_bloc.dart';

/// Giữ MỘT [NotificationBloc] cho cả khung CSKH: tab Thông báo và badge
/// dùng chung. Số chưa đọc tự làm mới mỗi [refreshInterval] khi app đang mở
/// (xuống nền ⇒ dừng) và khi app quay lại foreground.
class NotificationScope extends StatefulWidget {
  const NotificationScope({
    required this.create,
    required this.child,
    this.refreshInterval = const Duration(seconds: 60),
    super.key,
  });

  final NotificationBloc Function() create;
  final Widget child;
  final Duration refreshInterval;

  @override
  State<NotificationScope> createState() => _NotificationScopeState();
}

class _NotificationScopeState extends State<NotificationScope>
    with WidgetsBindingObserver {
  late final NotificationBloc _bloc = widget.create();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshAndSchedule();
  }

  void _refreshAndSchedule() {
    _timer?.cancel();
    _bloc.add(const NotificationUnreadCountRequested());
    _timer = Timer.periodic(
      widget.refreshInterval,
      (_) => _bloc.add(const NotificationUnreadCountRequested()),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _refreshAndSchedule();
      case AppLifecycleState.hidden ||
          AppLifecycleState.paused ||
          AppLifecycleState.detached:
        _timer?.cancel();
        _timer = null;
      case AppLifecycleState.inactive:
        break;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_bloc.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      BlocProvider<NotificationBloc>.value(value: _bloc, child: widget.child);
}
