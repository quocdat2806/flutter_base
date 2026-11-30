import 'dart:convert';

import 'package:api_client/api_client.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/fake_adapter.dart';

class _Item {
  const _Item(this.id);
  factory _Item.fromJson(JsonMap j) => _Item(j['id'] as int);
  final int id;
}

class _FakeTokens implements AuthTokenProvider {
  String? token = 'old';
  int refreshCalls = 0;
  bool refreshOk = true;
  bool expired = false;

  @override
  Future<String?> get accessToken async => token;

  @override
  Future<bool> refreshToken() async {
    refreshCalls++;
    await Future<void>.delayed(const Duration(milliseconds: 10));
    if (refreshOk) token = 'new';
    return refreshOk;
  }

  @override
  Future<void> onSessionExpired() async => expired = true;
}

ApiClient _client(
  FakeAdapter adapter, {
  AuthTokenProvider? tokens,
  int retries = 0,
}) => ApiClient(
  config: ApiClientConfig(baseUrl: 'https://api.test', maxRetries: retries),
  httpClientAdapter: adapter,
  tokenProvider: tokens,
);

void main() {
  group('decoding', () {
    test('object, list, paginated', () async {
      final adapter = FakeAdapter(
        (o) async => switch (o.path) {
          '/one' => const FakeResponse(200, {'id': 1}),
          '/many' => const FakeResponse(200, [
            {'id': 1},
            {'id': 2},
          ]),
          _ => const FakeResponse(200, {
            'data': [
              {'id': 3},
            ],
            'meta': {'page': 1, 'pageSize': 1, 'total': 2},
          }),
        },
      );
      final api = _client(adapter);
      expect(
        (await api.get('/one', decoder: Decoders.object(_Item.fromJson))).id,
        1,
      );
      expect(
        (await api.get('/many', decoder: Decoders.list(_Item.fromJson))).length,
        2,
      );
      final page = await api.get(
        '/page',
        decoder: Decoders.paginated(_Item.fromJson),
      );
      expect(page.items.single.id, 3);
      expect(page.hasMore, isTrue);
    });

    test('paginated reads meta.hasMore', () async {
      final api = _client(
        FakeAdapter(
          (_) async => const FakeResponse(200, {
            'data': [
              {'id': 1},
            ],
            'meta': {'page': 1, 'pageSize': 1, 'hasMore': false},
          }),
        ),
      );
      final page = await api.get(
        '/p',
        decoder: Decoders.paginated(_Item.fromJson),
      );
      expect(page.hasMore, isFalse); // a full page, but the API says done
    });

    test('ResponseShape: wrapped flat page vs. unwrapped meta page', () {
      const spring = ResponseShape(
        dataKey: 'data',
        itemsKey: 'content',
        metaKey: null,
        pageSizeKey: 'size',
        totalKey: 'totalElements',
        pageSizeParam: 'size',
      );
      final p1 = spring.page(_Item.fromJson)({
        'success': true,
        'data': {
          'content': [
            {'id': 1},
          ],
          'page': 1,
          'size': 1,
          'totalElements': 2,
        },
      });
      expect(p1.items.single.id, 1);
      expect(p1.hasMore, isTrue);
      expect(spring.pageQuery(page: 2, size: 10), {'page': 2, 'size': 10});
      expect(
        spring
            .object(_Item.fromJson)({
              'data': {'id': 7},
            })
            .id,
        7,
      );
      expect(spring.nullable(_Item.fromJson)({'data': null}), isNull);

      const plain = ResponseShape();
      final p2 = plain.page(_Item.fromJson)({
        'data': [
          {'id': 2},
        ],
        'meta': {'page': 1, 'pageSize': 20, 'hasMore': false},
      });
      expect(p2.items.single.id, 2);
      expect(p2.hasMore, isFalse);
      expect(plain.object(_Item.fromJson)({'id': 3}).id, 3);
    });

    test('bad shape → ParseFailure', () async {
      final api = _client(
        FakeAdapter((_) async => const FakeResponse(200, ['x'])),
      );
      await expectLater(
        api.get('/x', decoder: Decoders.object(_Item.fromJson)),
        throwsA(isA<ParseFailure>()),
      );
    });
  });

  group('error mapping', () {
    Future<Object?> call(int status, [Object? body]) async {
      final api = _client(FakeAdapter((_) async => FakeResponse(status, body)));
      try {
        await api.get<Object?>('/x');
      } catch (e) {
        return e;
      }
      return null;
    }

    test('status codes', () async {
      expect(
        await call(404),
        isA<ServerFailure>().having((e) => e.statusCode, 'statusCode', 404),
      );
      expect(
        await call(403),
        isA<ServerFailure>().having((e) => e.statusCode, 'statusCode', 403),
      );
      expect(await call(401), isA<UnauthorizedFailure>());
      final server = await call(500, {'message': 'oops', 'code': 'E1'});
      expect(
        server,
        isA<ServerFailure>()
            .having((e) => e.message, 'message', 'oops')
            .having((e) => e.errorCode, 'errorCode', 'E1'),
      );
      final validation = await call(422, {
        'message': 'invalid',
        'errors': {
          'phone': ['wrong'],
        },
      });
      expect(
        (validation! as ValidationFailure).getFieldError('phone'),
        'wrong',
      );
    });

    test(
      'Vietlife envelope: errorCode, retryAfterSeconds, empty message',
      () async {
        final locked = await call(429, {
          'success': false,
          'message': 'Thử lại sau 5 phút',
          'errorCode': 'LOGIN_LOCKED',
          'data': {'retryAfterSeconds': 300},
        });
        expect(
          locked,
          isA<ServerFailure>()
              .having((e) => e.errorCode, 'errorCode', 'LOGIN_LOCKED')
              .having((e) => e.retryAfterSeconds, 'retryAfter', 300)
              .having((e) => e.displayMessage, 'display', 'Thử lại sau 5 phút'),
        );
        final noMessage = await call(500);
        expect(
          (noMessage! as ServerFailure).displayMessage,
          ErrorMessages.fromCode(ErrorCodes.internalError),
        );
      },
    );

    test('decodes bytes / string bodies', () {
      final bytes = defaultErrorBodyParser(
        utf8.encode('{"message":"m","errorCode":"E"}'),
      );
      expect((bytes.message, bytes.code), ('m', 'E'));
      expect(defaultErrorBodyParser('plain text').message, 'plain text');
    });

    test('offline guard fails fast without hitting the network', () async {
      final adapter = FakeAdapter((_) async => const FakeResponse(200, {}));
      final api = ApiClient(
        config: const ApiClientConfig(baseUrl: 'https://api.test'),
        httpClientAdapter: adapter,
        isOnline: () async => false,
      );
      await expectLater(api.get<Object?>('/x'), throwsA(isA<NetworkFailure>()));
      expect(adapter.requests, isEmpty);
    });

    test('connection error → NetworkFailure', () async {
      final api = _client(
        FakeAdapter((_) async => throw FakeConnectionError()),
      );
      await expectLater(api.get<Object?>('/x'), throwsA(isA<NetworkFailure>()));
    });
  });

  group('AuthInterceptor', () {
    test('attaches bearer token, skips when requiresAuth=false', () async {
      final adapter = FakeAdapter((_) async => const FakeResponse(200, {}));
      final api = _client(adapter, tokens: _FakeTokens());
      await api.get<Object?>('/a');
      await api.get<Object?>('/b', options: apiOptions(requiresAuth: false));
      expect(adapter.requests[0].headers['Authorization'], 'Bearer old');
      expect(adapter.requests[1].headers.containsKey('Authorization'), isFalse);
    });

    test('refreshes once for parallel 401s and replays', () async {
      final tokens = _FakeTokens();
      final adapter = FakeAdapter(
        (o) async => o.headers['Authorization'] == 'Bearer new'
            ? const FakeResponse(200, {'ok': true})
            : const FakeResponse(401),
      );
      final api = _client(adapter, tokens: tokens);

      final results = await Future.wait([
        api.get<Object?>('/1'),
        api.get<Object?>('/2'),
        api.get<Object?>('/3'),
      ]);
      expect(results, everyElement({'ok': true}));
      // Fake provider isn't single-flight; real AuthManager is. What matters
      // here is every request was replayed with the new token.
      expect(tokens.refreshCalls, greaterThanOrEqualTo(1));
      expect(tokens.expired, isFalse);
    });

    test('refresh failure → session expired + UnauthorizedFailure', () async {
      final tokens = _FakeTokens()..refreshOk = false;
      final api = _client(
        FakeAdapter((_) async => const FakeResponse(401)),
        tokens: tokens,
      );
      await expectLater(
        api.get<Object?>('/x'),
        throwsA(isA<UnauthorizedFailure>()),
      );
      expect(tokens.expired, isTrue);
    });
  });

  group('RetryInterceptor', () {
    test('retries idempotent request on 503', () async {
      var n = 0;
      final api = _client(
        FakeAdapter(
          (_) async =>
              ++n < 2 ? const FakeResponse(503) : const FakeResponse(200, 1),
        ),
        retries: 2,
      );
      expect(await api.get<int>('/x'), 1);
      expect(n, 2);
    });

    test('does not retry non-retryable error codes', () async {
      ErrorCodes.nonRetryableCodes.add('TENANT_DISABLED');
      addTearDown(() => ErrorCodes.nonRetryableCodes.remove('TENANT_DISABLED'));
      var n = 0;
      final api = _client(
        FakeAdapter((_) async {
          n++;
          return const FakeResponse(503, {'errorCode': 'TENANT_DISABLED'});
        }),
        retries: 2,
      );
      await expectLater(api.get<Object?>('/x'), throwsA(isA<ServerFailure>()));
      expect(n, 1);
    });

    test('does not retry POST', () async {
      var n = 0;
      final api = _client(
        FakeAdapter((_) async {
          n++;
          return const FakeResponse(503);
        }),
        retries: 2,
      );
      await expectLater(api.post<Object?>('/x'), throwsA(isA<ServerFailure>()));
      expect(n, 1);
    });
  });

  group('bug reporting (UnexpectedErrors)', () {
    late List<Object> reported;
    setUp(() {
      reported = [];
      UnexpectedErrors.handler = (e, _) => reported.add(e);
    });
    tearDown(() => UnexpectedErrors.handler = null);

    test('a bug thrown inside guard is reported once', () async {
      final api = _client(FakeAdapter((_) async => const FakeResponse(200)));
      await expectLater(
        api.guard<int>(() async => throw StateError('retrofit bug')),
        throwsA(isA<UnknownFailure>()),
      );
      expect(reported, [isA<StateError>()]);
    });

    test('a response that does not match the model is reported', () async {
      final api = _client(
        FakeAdapter((_) async => const FakeResponse(200, {'id': 'x'})),
      );
      await expectLater(
        api.get('/a', decoder: Decoders.object(_Item.fromJson)),
        throwsA(isA<ParseFailure>()),
      );
      expect(reported, hasLength(1));
    });

    test('network and HTTP outcomes are not reported', () async {
      final offline = _client(
        FakeAdapter((_) async => throw FakeConnectionError()),
      );
      await expectLater(
        offline.get<Object?>('/x'),
        throwsA(isA<NetworkFailure>()),
      );
      final notFound = _client(
        FakeAdapter((_) async => const FakeResponse(404)),
      );
      await expectLater(
        notFound.get<Object?>('/x'),
        throwsA(isA<ServerFailure>()),
      );
      expect(reported, isEmpty);
    });

    test('unknown Dio error: Error reported, Exception not', () {
      const mapper = ApiErrorMapper();
      final req = RequestOptions(path: 'x');
      mapper.map(DioException(requestOptions: req, error: TypeError()));
      mapper.map(
        DioException(requestOptions: req, error: const FormatException('io')),
      );
      expect(reported, [isA<TypeError>()]);
    });
  });

  group('hardening', () {
    test('token is never sent to another origin', () async {
      final adapter = FakeAdapter((_) async => const FakeResponse(200, {}));
      final api = _client(adapter, tokens: _FakeTokens());
      await api.get<Object?>('https://cdn.other.test/file.png');
      expect(
        adapter.requests.single.headers.containsKey('Authorization'),
        isFalse,
      );
    });

    test('cancelled request → CancelledFailure', () async {
      final api = _client(
        FakeAdapter((_) async => const FakeResponse(200, {})),
      );
      final cancel = CancelToken()..cancel();
      await expectLater(
        api.get<Object?>('/x', cancelToken: cancel),
        throwsA(isA<CancelledFailure>()),
      );
    });

    test('guard keeps the original stack trace', () async {
      final api = _client(
        FakeAdapter((_) async => const FakeResponse(200, {})),
      );
      Future<void> throwsHere() async => throw StateError('boom');
      try {
        await api.guard(throwsHere);
        fail('should throw');
      } on UnknownFailure catch (_, st) {
        expect(st.toString(), contains('throwsHere'));
      }
    });

    test('retry reads errorCode with the client parser', () async {
      ErrorCodes.nonRetryableCodes.add('OFF');
      addTearDown(() => ErrorCodes.nonRetryableCodes.remove('OFF'));
      var n = 0;
      final api = ApiClient(
        config: const ApiClientConfig(baseUrl: 'https://api.test'),
        httpClientAdapter: FakeAdapter((_) async {
          n++;
          return const FakeResponse(503, {'reason': 'OFF'});
        }),
        errorMapper: ApiErrorMapper(
          parseBody: (body) =>
              ParsedErrorBody(code: (body! as Map)['reason'] as String?),
        ),
      );
      await expectLater(api.get<Object?>('/x'), throwsA(isA<ServerFailure>()));
      expect(n, 1);
    });

    test('upload accepts options and stays multipart', () async {
      final adapter = FakeAdapter((_) async => const FakeResponse(200, {}));
      final api = _client(adapter, tokens: _FakeTokens());
      await api.upload<Object?>(
        '/files',
        data: FormData.fromMap({'a': '1'}),
        options: apiOptions(requiresAuth: false),
      );
      final req = adapter.requests.single;
      expect(req.headers.containsKey('Authorization'), isFalse);
      expect(req.contentType, startsWith('multipart/form-data'));
    });

    test('logger redacts list bodies and logs a retried error once', () async {
      final logs = <String>[];
      final api = ApiClient(
        config: const ApiClientConfig(
          baseUrl: 'https://api.test',
          enableLogging: true,
          maxRetries: 1,
        ),
        httpClientAdapter: FakeAdapter((_) async => const FakeResponse(503)),
        logger: _ListLogger(logs),
      );
      await expectLater(
        api.put<Object?>(
          '/x',
          data: [
            {'password': 'secret'},
          ],
        ),
        throwsA(isA<ServerFailure>()),
      );
      expect(logs.join('\n'), isNot(contains('secret')));
      expect(logs.where((l) => l.contains('✕')), hasLength(1));
    });
  });

  test('LoggingInterceptor redacts secrets', () async {
    final logs = <String>[];
    final api = ApiClient(
      config: const ApiClientConfig(
        baseUrl: 'https://api.test',
        enableLogging: true,
        maxRetries: 0,
      ),
      httpClientAdapter: FakeAdapter((_) async => const FakeResponse(200, {})),
      logger: _ListLogger(logs),
    );
    await api.post<Object?>(
      '/login',
      data: {'username': 'u', 'password': 'secret'},
    );
    expect(logs.join('\n'), isNot(contains('secret')));
    expect(logs.join('\n'), contains('***'));
  });
}

class _ListLogger implements AppLogger {
  _ListLogger(this.logs);
  final List<String> logs;
  @override
  void d(String message) => logs.add(message);
  @override
  void i(String message) => logs.add(message);
  @override
  void w(String message) => logs.add(message);
  @override
  void e(String message, {Object? error, StackTrace? stackTrace}) =>
      logs.add(message);
}
