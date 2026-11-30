import 'package:api_client/api_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repositories/facility.dart';

import 'helpers/json_adapter.dart';

void main() {
  group('FacilityRepositoryImpl', () {
    test('parses the backend page into Paginated', () async {
      final adapter = JsonAdapter(
        (_) => ok(
          page([
            {'id': 1, 'name': 'Lê Trọng Tấn', 'code': 'S006'},
          ], total: 50),
        ),
      );
      final result = await FacilityRepositoryImpl(
        apiWith(adapter),
      ).getFacilities(page: 1, size: 20);

      final page1 = result.getRight().toNullable()!;
      expect(page1.items.single.code, 'S006');
      expect(page1.hasMore, isTrue);
      expect(
        adapter.requests.single.uri.toString(),
        'https://x/v1/facilities?page=1&size=20',
      );
    });

    test('services: blank search and null specialty are not sent', () async {
      final adapter = JsonAdapter((_) => ok(page([])));
      final repo = FacilityRepositoryImpl(apiWith(adapter));

      await repo.getServices(facilityId: 7, search: '  ');
      await repo.getServices(facilityId: 7, specialtyId: 2, search: ' tai ');

      expect(adapter.requests[0].uri.path, '/v1/facilities/7/services');
      expect(adapter.requests[0].queryParameters.keys, ['page', 'size']);
      expect(adapter.requests[1].queryParameters, {
        'specialtyId': 2,
        'search': 'tai',
        'page': 1,
        'size': 20,
      });
    });

    test('another backend format: pass a ResponseShape', () async {
      final adapter = JsonAdapter(
        (_) => {
          'items': [
            {'id': 4, 'name': 'X'},
          ],
          'pagination': {'current': 2, 'perPage': 1, 'count': 2},
        },
      );
      final result = await FacilityRepositoryImpl(
        apiWith(adapter),
        shape: const ResponseShape(
          itemsKey: 'items',
          metaKey: 'pagination',
          pageKey: 'current',
          pageSizeKey: 'perPage',
          totalKey: 'count',
          pageParam: 'p',
          pageSizeParam: 'limit',
        ),
      ).getFacilities(page: 2, size: 1);

      final p = result.getRight().toNullable()!;
      expect(p.items.single.id, 4);
      expect(p.hasMore, isFalse);
      expect(adapter.requests.single.queryParameters, {'p': 2, 'limit': 1});
    });

    test('parses a real GET facilities item (null phone ⇒ default)', () {
      final f = FacilityModel.fromJson({
        'linkAvailable': null,
        'linkUnavailableReason': null,
        'id': 2,
        'name': 'Vietlife 266 Lê Thanh Nghị',
        'address': 'Số 266 Đ. Lê Thanh Nghị, Hai Bà Trưng, Hà Nội',
        'phone': null,
        'active': true,
        'code': 'S006',
        'shortName': 'LTN',
        'imageUrl': 'https://example.com/a.jpg',
        'location': 'https://www.google.com/maps?cid=1',
      });
      expect(f.id, 2);
      expect(f.phone, '');
      expect(f.code, 'S006');
      expect(f.linkAvailable, isNull);
    });

    test('doctor display name adds the title when present', () {
      final d = DoctorModel.fromJson({
        'id': 1,
        'fullName': 'Nguyễn Văn A',
        'title': 'ThS.BS',
        'specialty': {'id': 3, 'name': 'Nội'},
      });
      expect(d.displayName, 'ThS.BS Nguyễn Văn A');
      expect(d.copyWith(title: ' ').displayName, 'Nguyễn Văn A');
      expect(d.specialty?.name, 'Nội');
    });
  });
}
