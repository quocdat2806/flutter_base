import 'package:core/core.dart';
import 'package:customer_support/features/notification/data/notification_repository.dart';
import 'package:customer_support/features/notification/data/staff_notification_model.dart';
import 'package:customer_support/features/notification/presentation/bloc/notification_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import '../appointment/fakes.dart';
StaffNotificationModel notif(int id, {String type = 'NEW_BOOKING', int? appointmentId}) =>
    StaffNotificationModel(
      id: id,
      type: type,
      message: 'msg $id',
      appointmentId: appointmentId,
      patientName: 'Bệnh nhân $id',
    );

class FakeNotificationRepo implements NotificationRepository {
  final calls = <({bool unreadOnly, int? facilityId, int page})>[];
  int unreadCount = 3;

  @override
  AsyncResult<Paginated<StaffNotificationModel>> getNotifications({
    bool unreadOnly = false,
    int? facilityId,
    int page = 1,
    int size = 20,
  }) async {
    calls.add((unreadOnly: unreadOnly, facilityId: facilityId, page: page));
    return Right(pageOf([notif(page)], page: page, more: page < 2));
  }

  @override
  AsyncResult<int> getUnreadCount({int? facilityId}) async =>
      Right(unreadCount);

  @override
  AsyncResult<void> markRead(int id) async => const Right(null);

  @override
  AsyncResult<void> resolve(int id) async => const Right(null);

  @override
  AsyncResult<void> markAllRead({int? facilityId}) async => const Right(null);
}

void main() {
  late FakeNotificationRepo repo;
  late FakeAppointmentRepo appointments;

  NotificationBloc bloc() => NotificationBloc(repo, appointments);

  setUp(() {
    repo = FakeNotificationRepo();
    appointments = FakeAppointmentRepo();
  });

  test('load: items, pagination and unread count', () async {
    final b = bloc();
    b.add(const NotificationLoadRequested());
    await pumpEventQueue();

    expect(b.state.status, LoadStatus.success);
    expect(b.state.items.single.id, 1);
    expect(b.state.unreadCount, 3);
    expect(b.state.hasMore, isTrue);
    expect(repo.calls.single.unreadOnly, isFalse);
  });

  test('unreadOnly toggle reloads with the flag', () async {
    final b = bloc();
    b.add(const NotificationLoadRequested());
    await pumpEventQueue();
    b.add(const NotificationUnreadOnlyChanged(true));
    await pumpEventQueue();

    expect(b.state.unreadOnly, isTrue);
    expect(repo.calls.last.unreadOnly, isTrue);
  });

  test('markRead marks the item read and lowers the counter', () async {
    final b = bloc();
    b.add(const NotificationLoadRequested());
    await pumpEventQueue();
    final item = b.state.items.single;
    b.add(NotificationMarkReadRequested(item));
    await pumpEventQueue();

    expect(b.state.items.single.read, isTrue);
    expect(b.state.unreadCount, 2);
  });

  test('MICOM_FIX_* markRead resolves instead', () async {
    final b = bloc();
    b.add(const NotificationLoadRequested());
    await pumpEventQueue();
    final item = notif(9, type: 'MICOM_FIX_CANCELLED');
    b.add(NotificationMarkReadRequested(item));
    await pumpEventQueue();
    // Resolve does not change items locally (item was not in the list).
    expect(b.state.unreadCount, 2);
  });

  test('opened fetches the appointment and emits it once', () async {
    final b = bloc();
    b.add(const NotificationLoadRequested());
    await pumpEventQueue();
    b.add(NotificationOpened(notif(1, appointmentId: 42)));
    await pumpEventQueue();

    expect(appointments.requestedIds, [42]);
    expect(b.state.appointmentToOpen?.id, 1);
    b.add(const NotificationAppointmentHandled());
    await pumpEventQueue();
    expect(b.state.appointmentToOpen, isNull);
  });
}
