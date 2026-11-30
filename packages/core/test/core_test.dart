import 'dart:io';

import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

void main() {
  group('Result', () {
    test('map / flatMap / fold', () {
      const Result<int> ok = Right(2);
      expect(ok.map((v) => v * 2).getRight().toNullable(), 4);
      expect(ok.flatMap((v) => Right('$v')).getRight().toNullable(), '2');
      const Result<int> ko = Left(UnauthorizedFailure());
      expect(ko.map((v) => v * 2).isLeft(), isTrue);
      expect(ko.fold((_) => 'err', (_) => 'ok'), 'err');
      expect(ko.getOrElse((_) => -1), -1);
    });
  });

  group('Failure', () {
    test('ValidationFailure.getFieldError', () {
      const e = ValidationFailure(
        'bad',
        fieldErrors: {
          'phone': ['invalid'],
        },
      );
      expect(e.getFieldError('phone'), 'invalid');
      expect(e.getFieldError('email'), isNull);
    });

    test('retry flag', () {
      expect(const NetworkFailure().shouldRetry, isTrue);
      expect(const ServerFailure('x', statusCode: 400).shouldRetry, isFalse);
    });

    test('UnknownFailure never shows technical text', () {
      const f = UnknownFailure('StateError: Bad state: no element');
      expect(f.displayMessage, ErrorMessages.defaultMessage);
      expect(f.message, contains('StateError'));
    });

    test('equality by type, message, code and subtype fields', () {
      expect(const ParseFailure('x'), const ParseFailure('x'));
      expect(const ParseFailure('x'), isNot(const UnknownFailure('x')));
      expect(
        const ServerFailure('m', statusCode: 500),
        isNot(const ServerFailure('m', statusCode: 503)),
      );
      expect(
        const ValidationFailure(
          'v',
          fieldErrors: {
            'a': ['1'],
          },
        ),
        const ValidationFailure(
          'v',
          fieldErrors: {
            'a': ['1'],
          },
        ),
      );
      expect(
        const ValidationFailure(
          'v',
          fieldErrors: {
            'a': ['1'],
          },
        ),
        isNot(
          const ValidationFailure(
            'v',
            fieldErrors: {
              'a': ['2'],
            },
          ),
        ),
      );
      expect(const CacheFailure('c', 'DISK_FULL').errorCode, 'DISK_FULL');
    });

    test('registry: register, then reset for tests', () {
      addTearDown(() {
        ErrorMessages.resetForTesting();
        ErrorCodes.resetForTesting();
      });
      ErrorMessages.register(fallbacks: {'SLOT_TAKEN': 'Đã có người đặt'});
      ErrorCodes.retryCodes.add('SLOT_TAKEN');
      const f = ServerFailure('', errorCode: 'SLOT_TAKEN', statusCode: 409);
      expect(f.displayMessage, 'Đã có người đặt');
      expect(f.shouldRetry, isTrue);

      ErrorMessages.resetForTesting();
      ErrorCodes.resetForTesting();
      expect(f.displayMessage, ErrorMessages.defaultMessage);
      expect(f.shouldRetry, isFalse);
      expect(
        const ServerFailure('', statusCode: 503).displayMessage,
        'Máy chủ gặp lỗi, vui lòng thử lại sau',
      );
    });
  });

  group('Paginated', () {
    test('hasMore from total and merge', () {
      const p1 = Paginated(items: [1, 2], page: 1, pageSize: 2, total: 3);
      expect(p1.hasMore, isTrue);
      final merged = p1.merge(
        const Paginated(items: [3], page: 2, pageSize: 2, total: 3),
      );
      expect(merged.items, [1, 2, 3]);
      expect(merged.hasMore, isFalse);
    });
  });

  group('generated code', () {
    test('infinite scroll stops after a short or empty last page', () {
      Paginated<int> page(int p, int n, {bool? hasMore}) => Paginated(
        items: List.filled(n, p),
        page: p,
        pageSize: 20,
        knownHasMore: hasMore,
      );
      final p1 = page(1, 20);
      expect(p1.hasMore, isTrue);
      final short = p1.merge(page(2, 5));
      expect(short.items, hasLength(25));
      expect(short.hasMore, isFalse);
      expect(p1.merge(page(2, 20)).merge(page(3, 0)).hasMore, isFalse);
      // An earlier "no more" is not resurrected by a page without the flag:
      // the merged state follows the newest page only.
      expect(page(1, 3, hasMore: false).hasMore, isFalse);
      expect(page(1, 20).merge(page(2, 20, hasMore: false)).hasMore, isFalse);
    });

    test('Paginated equality, copyWith, unmodifiable items', () {
      final a = Paginated(items: [1, 2], page: 1, pageSize: 2);
      expect(a, Paginated(items: [1, 2], page: 1, pageSize: 2));
      expect(a.copyWith(page: 2).page, 2);
      expect(() => a.items.add(3), throwsUnsupportedError);
      expect(Paginated<int>.empty().hasMore, isFalse);
    });

    test('Paginated JSON round-trip', () {
      final page = Paginated<String>.fromJson({
        'items': ['a', 'b'],
        'page': 2,
        'pageSize': 2,
        'total': 5,
      }, (e) => e! as String);
      expect(page.items, ['a', 'b']);
      expect(page.hasMore, isTrue);
      expect(page.toJson((e) => e), {
        'items': ['a', 'b'],
        'page': 2,
        'pageSize': 2,
        'total': 5,
        'hasMore': null,
      });
    });

    test('AppConfig equality and copyWith', () {
      final a = AppConfig(flavor: Flavor.dev, apiBaseUrl: 'https://x');
      expect(a, AppConfig(flavor: Flavor.dev, apiBaseUrl: 'https://x'));
      final b = a.copyWith(apiBaseUrl: 'https://y/v1');
      expect(b.apiBaseUrl, 'https://y/v1/');
      expect(b.flavor, Flavor.dev);
      expect(b, isNot(a));
    });
  });

  test('AppConfig defaults by flavor', () {
    final prod = AppConfig(flavor: Flavor.prod, apiBaseUrl: 'https://x/v1');
    expect(prod.enableNetworkLogs, isFalse);
    expect(Flavor.fromName('nope'), Flavor.dev);
    // Dio joins base URL and path as strings: the trailing slash matters.
    expect(prod.apiBaseUrl, 'https://x/v1/');
    expect(
      AppConfig(flavor: Flavor.dev, apiBaseUrl: 'https://x/v1/').apiBaseUrl,
      'https://x/v1/',
    );
  });

  test('core stays pure Dart: lib/ imports no Flutter or dart:ui', () {
    final offenders = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .where(
          (f) => f.readAsLinesSync().any(
            (line) => RegExp(
              r'''^\s*(import|export)\s+['"](package:flutter|dart:ui)''',
            ).hasMatch(line),
          ),
        )
        .map((f) => f.path)
        .toList();
    expect(offenders, isEmpty);
  });

  group('PageLoadState', () {
    Paginated<int> page(int n, List<int> items, {int total = 4}) =>
        Paginated(items: items, page: n, pageSize: 2, total: total);

    test('loads, appends and keeps items on failure', () {
      var s = const PageLoadState<int>();
      expect(s.canLoadMore, isFalse);
      expect(s.nextPage, 1);

      s = s.loading();
      expect(s.status, LoadStatus.loading);

      s = s.loaded(page(1, [1, 2]));
      expect(s.items, [1, 2]);
      expect(s.canLoadMore, isTrue);
      expect(s.nextPage, 2);

      s = s.loadingMore();
      expect(s.canLoadMore, isFalse);

      s = s.failed(const NetworkFailure());
      expect(s.items, [1, 2]);
      expect(s.isLoadingMore, isFalse);
      expect(s.failure, isA<NetworkFailure>());
      expect(s.canLoadMore, isTrue, reason: 'retry the failed page');

      s = s.appended(page(2, [3, 4]));
      expect(s.items, [1, 2, 3, 4]);
      expect(s.failure, isNull);
      expect(s.hasMore, isFalse);
    });
  });
}
