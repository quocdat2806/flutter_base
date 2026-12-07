import 'package:customer_support/features/notification/data/notification_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repositories/testing.dart';

void main() {
  (NotificationRepositoryImpl, JsonAdapter) setUpRepo(Object? body) {
    final adapter = JsonAdapter((_) => body);
    return (NotificationRepositoryImpl(apiWith(adapter)), adapter);
  }

  test('getNotifications: query params + parses items', () async {
    final (repo, adapter) = setUpRepo(
      ok(
        page([
          {'id': 1, 'type': 'NEW_BOOKING', 'message': 'Lịch mới', 'read': false},
        ], total: 30),
      ),
    );
    final result = await repo.getNotifications(
      unreadOnly: true,
      facilityId: 2,
      page: 2,
    );

    final p = result.getOrElse((f) => throw f);
    expect(p.items.single.id, 1);
    expect(p.items.single.type, 'NEW_BOOKING');
    expect(p.hasMore, isTrue);
    expect(adapter.requests.single.uri.path, '/v1/cskh/notifications');
    expect(adapter.requests.single.queryParameters, {
      'facilityId': 2,
      'unreadOnly': true,
      'page': 2,
      'size': 20,
    });
  });

  test('getNotifications: unreadOnly omitted when false', () async {
    final (repo, adapter) = setUpRepo(ok(page([])));
    await repo.getNotifications();
    expect(
      adapter.requests.single.queryParameters.containsKey('unreadOnly'),
      isFalse,
    );
  });

  test('getUnreadCount parses the number in data', () async {
    final (repo, _) = setUpRepo(ok(7));
    final count = (await repo.getUnreadCount()).getOrElse((f) => throw f);
    expect(count, 7);
  });

  test('markRead / resolve / markAllRead hit the right paths', () async {
    final (repo, adapter) = setUpRepo(ok(null));
    await repo.markRead(5);
    await repo.resolve(6);
    await repo.markAllRead(facilityId: 3);

    expect(adapter.requests[0].uri.path, '/v1/cskh/notifications/5/read');
    expect(adapter.requests[0].method, 'PUT');
    expect(adapter.requests[1].uri.path, '/v1/cskh/notifications/6/resolve');
    expect(adapter.requests[2].uri.path, '/v1/cskh/notifications/read-all');
    expect(adapter.requests[2].queryParameters, {'facilityId': 3});
  });
}
