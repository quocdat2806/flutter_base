import 'package:api_client/api_client.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repositories/repositories.dart';

final class _Repo with RepositoryMixin {}

void main() {
  tearDown(() {
    UnexpectedErrors.handler = null;
    ErrorMessages.resetForTesting();
    ErrorCodes.resetForTesting();
  });

  group('RepositoryMixin.safeCall', () {
    late List<Object> reported;
    setUp(() {
      reported = [];
      UnexpectedErrors.handler = (e, _) => reported.add(e);
    });

    test('value → Right; expected Failure → Left, not reported', () async {
      final repo = _Repo();
      expect((await repo.safeCall(() async => 1)).getRight().toNullable(), 1);
      final r = await repo.safeCall<int>(
        () async => throw const UnauthorizedFailure(),
      );
      expect(r.getLeft().toNullable(), isA<UnauthorizedFailure>());
      expect(reported, isEmpty);
    });

    test('bugs are reported with their stack; Failures pass through', () async {
      final repo = _Repo();
      StackTrace? stack;
      UnexpectedErrors.handler = (e, st) {
        reported.add(e);
        stack = st;
      };
      final bug = await repo.safeCall<int>(() async => throw StateError('x'));
      expect(bug.getLeft().toNullable(), isA<UnknownFailure>());
      expect(stack.toString(), contains('repositories_test.dart'));

      final parse = await repo.safeCall<int>(
        () async => throw const ParseFailure('shape'),
      );
      expect(parse.getLeft().toNullable(), isA<ParseFailure>());
      // ApiClient reports ParseFailures it creates; not reported twice here.
      expect(reported, [isA<StateError>()]);
    });
  });

  group('FacilityCodeInterceptor', () {
    test('header only when extra is set; works with apiOptions', () {
      const i = FacilityCodeInterceptor();
      final options = apiOptions(
        requiresAuth: false,
        extra: FacilityCodeInterceptor.extra(' S006 '),
      );
      final withCode = RequestOptions(path: 'x', extra: options.extra);
      final without = RequestOptions(path: 'x');
      i
        ..onRequest(withCode, RequestInterceptorHandler())
        ..onRequest(without, RequestInterceptorHandler());
      expect(withCode.headers['X-Facility-Code'], 'S006');
      expect(withCode.requiresAuth, isFalse); // apiOptions switches kept
      expect(without.headers.containsKey('X-Facility-Code'), isFalse);
      expect(FacilityCodeInterceptor.extra('  '), isEmpty);
    });

    test('code from regserid', () {
      expect(FacilityCodeInterceptor.fromRegserid('s006123'), 'S006');
      expect(FacilityCodeInterceptor.fromRegserid('X1'), isNull);
      expect(FacilityCodeInterceptor.forRegserid(' S001 ', 'S006x'), 'S001');
      expect(FacilityCodeInterceptor.forRegserid(null, 'S006x'), 'S006');
    });
  });

  group('domain error codes', () {
    setUp(registerDomainErrors);

    test('facility: overrides, retry flags, helpers', () {
      const forbidden = ServerFailure(
        'server text',
        statusCode: 403,
        errorCode: FacilityErrorCodes.tenantForbidden,
      );
      expect(forbidden.displayMessage, 'Bạn chưa liên kết hồ sơ ở cơ sở này');
      const stale = ServerFailure(
        'internal detail',
        errorCode: FacilityErrorCodes.tenantMismatch,
      );
      expect(stale.displayMessage, ErrorMessages.defaultMessage);
      expect(
        const ServerFailure(
          '',
          errorCode: FacilityErrorCodes.tenantUnavailable,
        ).shouldRetry,
        isTrue,
      );
      expect(
        ErrorCodes.nonRetryableCodes,
        containsAll([
          FacilityErrorCodes.tenantDisabled,
          BillingErrorCodes.einvoiceTimeout,
        ]),
      );
      expect(
        FacilityErrorCodes.shouldReloadFacilities(
          FacilityErrorCodes.tenantUnknown,
        ),
        isTrue,
      );
      expect(
        FacilityErrorCodes.requiresFacilityLink(
          FacilityErrorCodes.tenantForbidden,
        ),
        isTrue,
      );
    });

    test('appointment / identity helpers and fallbacks', () {
      expect(
        AppointmentErrorCodes.isSlotConflict(AppointmentErrorCodes.slotFull),
        isTrue,
      );
      expect(AppointmentErrorCodes.isSlotConflict('OTHER'), isFalse);
      expect(
        const ServerFailure(
          '',
          errorCode: AppointmentErrorCodes.slotFull,
        ).displayMessage,
        'Ca này đã đủ chỗ, vui lòng chọn ca khác',
      );
      expect(
        const ServerFailure(
          'x',
          errorCode: IdentityErrorCodes.cccdTaken,
        ).displayMessage,
        'Số CCCD này đã được đăng ký bởi một tài khoản khác',
      );
      expect(
        IdentityErrorCodes.requiresPidLink(
          IdentityErrorCodes.resultsLinkNotVerified,
        ),
        isTrue,
      );
    });
  });

  group('UserModel', () {
    test('common fields only, id as string, lenient dates', () {
      final AppUser user = UserModel.fromJson({
        'id': 'u-7',
        'staffId': '12',
        'fullName': 'A',
        'role': 'CSKH',
        'dob': '01/05/1990',
        'createdAt': '2026-01-01T08:00:00Z',
        'facilityLinks': [
          {'facilityId': 1},
        ],
      });
      expect((user.id, user.fullName, user.role), ('u-7', 'A', 'CSKH'));
      final model = user as UserModel;
      expect(model.staffId, 12); // "12" → 12
      expect(UserModel.fromJson({'staffId': 7}).staffId, 7);
      expect(UserModel.fromJson({}).staffId, isNull);
      expect(model.dob, DateTime(1990, 5, 1));
      expect(model.createdAt, DateTime.utc(2026, 1, 1, 8));
      expect(UserModel.fromJson({'id': 7}).id, '7'); // normalised
    });

    test('unparsable date reads as null instead of failing', () {
      const c = LenientDateTimeConverter();
      expect(c.fromJson('31/02/2000'), isNull);
      expect(c.fromJson('not a date'), isNull);
      expect(c.fromJson(0), DateTime.fromMillisecondsSinceEpoch(0));
      expect(c.fromJson('1990-05-01'), DateTime(1990, 5, 1));
      expect(UserModel.fromJson({'dob': 'garbage'}).dob, isNull);
    });
  });
}
