import 'dart:async';
import 'dart:typed_data';

import 'package:app_core/app_core.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:storage/storage.dart';

class _Adapter implements HttpClientAdapter {
  _Adapter(this.contentType);
  final String? contentType;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    'x',
    200,
    headers: {
      if (contentType != null) Headers.contentTypeHeader: [contentType!],
    },
  );

  @override
  void close({bool force = false}) {}
}

class _ThrowingPrefs implements StorageService {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      Future<Never>.error(const CacheFailure('prefs down'));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SessionCacheGuard', () {
    late MemoryCacheStore store;
    late JsonCache json;
    late StorageService prefs;
    late int privateClears;
    late StreamController<AuthStatus> status;
    late SessionCacheGuard guard;
    String? owner;

    setUp(() async {
      SharedPreferencesAsyncPlatform.instance =
          InMemorySharedPreferencesAsync.empty();
      store = MemoryCacheStore();
      json = JsonCache(store);
      prefs = SharedPreferencesStorageService(namespace: 't');
      privateClears = 0;
      owner = 'u1';
      status = StreamController<AuthStatus>.broadcast();
      guard = SessionCacheGuard(
        jsonCache: json,
        store: store,
        clearPrivateFiles: () async => privateClears++,
        prefs: prefs,
      );
      await json.write('appointments', [1]);
      await json.write(CacheKeys.public('facilities'), [2]);
    });

    tearDown(() async {
      await guard.dispose();
      await status.close();
    });

    Future<bool> has(String key) async => await store.read(key) != null;

    test('sign-in claims the cache; sign-out wipes user data only', () async {
      await guard.start(
        status.stream,
        current: const Authenticated(),
        ownerId: () => owner,
      );
      expect(await prefs.get<String>(PrefKeys.cacheOwner), 'u1');
      // Startup drops leftover private files; the first claim wipes data
      // written before anyone owned it.
      expect(await has('appointments'), isFalse);
      await json.write('appointments', [1]);
      final clearsAfterStart = privateClears;

      status.add(const Unauthenticated(SignedOutReason.userInitiated));
      await pumpEventQueue();

      expect(await has('appointments'), isFalse);
      expect(await has(CacheKeys.public('facilities')), isTrue);
      expect(privateClears, clearsAfterStart + 1);
      expect(await prefs.get<String>(PrefKeys.cacheOwner), isNull);
    });

    test('same account keeps its cache; another account wipes it', () async {
      await prefs.set(PrefKeys.cacheOwner, 'u1');
      await guard.start(
        status.stream,
        current: const Authenticated(),
        ownerId: () => owner,
      );
      expect(await has('appointments'), isTrue);

      // Replayed current status is ignored.
      status.add(const Authenticated());
      await pumpEventQueue();
      expect(await has('appointments'), isTrue);

      status.add(const Unauthenticated());
      owner = 'u2';
      await json.write('appointments', [1]);
      await pumpEventQueue();
      status.add(const Authenticated());
      await pumpEventQueue();
      expect(await prefs.get<String>(PrefKeys.cacheOwner), 'u2');
    });

    test('a failing claim neither breaks startup nor later wipes', () async {
      final broken = SessionCacheGuard(
        jsonCache: json,
        store: store,
        clearPrivateFiles: () async => privateClears++,
        prefs: _ThrowingPrefs(),
      );
      await broken.start(
        status.stream,
        current: const Authenticated(),
        ownerId: () => owner,
      );
      await json.write('appointments', [1]);

      status.add(const Unauthenticated());
      await pumpEventQueue();
      expect(await has('appointments'), isFalse);
      await broken.dispose();
    });
  });

  group('DioFileService', () {
    Future<String> extensionFor(String url, String? contentType) async {
      final dio = Dio()..httpClientAdapter = _Adapter(contentType);
      final service = DioFileService(
        dio,
        apiBaseUri: Uri.parse('https://api.test/v1/'),
        authenticate: false,
        validFor: const Duration(days: 1),
      );
      return (await service.get(url)).fileExtension;
    }

    test('file extension: content type, then URL, then .bin', () async {
      expect(await extensionFor('files/1', 'application/pdf'), '.pdf');
      expect(await extensionFor('files/a.JPG', null), '.jpg');
      expect(await extensionFor('files/a.p/../x', 'text/x-unknown'), '.bin');
      expect(await extensionFor('files/evil.sh;rm -rf', null), '.bin');
    });
  });

  test('AppBlocObserver reports bugs, not expected failures', () {
    expect(AppBlocObserver.isBug(StateError('x')), isTrue);
    expect(AppBlocObserver.isBug(const ParseFailure()), isTrue);
    expect(AppBlocObserver.isBug(const NetworkFailure('x')), isFalse);
    expect(AppBlocObserver.isBug(const CancelledFailure()), isFalse);
  });
}
