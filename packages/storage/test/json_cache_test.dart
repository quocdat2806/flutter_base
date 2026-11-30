import 'dart:async';

import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storage/storage.dart';

/// A store whose reads / writes can be made to fail.
class _FlakyStore implements CacheStore {
  _FlakyStore({required DateTime Function() clock})
    : _inner = MemoryCacheStore(clock: clock);
  final MemoryCacheStore _inner;
  bool failReads = false;
  bool failWrites = false;

  @override
  Future<CacheRecord?> read(String key) async {
    if (failReads) throw const CacheFailure('disk');
    return _inner.read(key);
  }

  @override
  Future<void> write(String key, String value, {Duration? maxAge}) async {
    if (failWrites) throw const CacheFailure('disk');
    return _inner.write(key, value, maxAge: maxAge);
  }

  @override
  Future<void> remove(String key) => _inner.remove(key);
  @override
  Future<void> removeWhere({required String prefix}) =>
      _inner.removeWhere(prefix: prefix);
  @override
  Future<void> clear({String? keepPrefix}) =>
      _inner.clear(keepPrefix: keepPrefix);
  @override
  Future<int> purgeExpired() => _inner.purgeExpired();
}

void main() {
  late DateTime now;
  late _FlakyStore store;
  late JsonCache cache;

  setUp(() {
    now = DateTime(2026, 1, 1, 12);
    store = _FlakyStore(clock: () => now);
    cache = JsonCache(store, clock: () => now);
  });

  Future<int> run(CachePolicy policy, Future<int> Function() fetch) =>
      cache.fetch<int>(
        key: 'k',
        policy: policy,
        ttl: const Duration(minutes: 5),
        fetch: fetch,
        encode: (v) => v,
        decode: (j) => j! as int,
      );

  test('cacheFirst serves fresh cache without network', () async {
    expect(await run(CachePolicy.cacheFirst, () async => 1), 1);
    expect(await run(CachePolicy.cacheFirst, () async => 2), 1);
    now = now.add(const Duration(minutes: 6));
    expect(await run(CachePolicy.cacheFirst, () async => 3), 3);
  });

  test('cacheFirst serves stale cache only when offline', () async {
    await run(CachePolicy.networkOnly, () async => 1);
    now = now.add(const Duration(hours: 1));
    expect(
      await run(
        CachePolicy.cacheFirst,
        () async => throw const TimeoutFailure(),
      ),
      1,
    );
    await expectLater(
      run(
        CachePolicy.cacheFirst,
        () async => throw const ValidationFailure('bad'),
      ),
      throwsA(isA<ValidationFailure>()),
    );
  });

  test('networkFirst falls back to stale cache only when offline', () async {
    await run(CachePolicy.networkOnly, () async => 1);
    now = now.add(const Duration(days: 1));
    expect(
      await run(
        CachePolicy.networkFirst,
        () async => throw const NetworkFailure(),
      ),
      1,
    );
    await expectLater(
      run(
        CachePolicy.networkFirst,
        () async => throw const UnauthorizedFailure(),
      ),
      throwsA(isA<UnauthorizedFailure>()),
    );
  });

  test('cacheOnly miss throws CacheFailure', () async {
    await expectLater(
      run(CachePolicy.cacheOnly, () async => 1),
      throwsA(isA<CacheFailure>()),
    );
  });

  test('a failing cache write keeps the network answer', () async {
    store.failWrites = true;
    expect(await run(CachePolicy.networkFirst, () async => 7), 7);
  });

  test('a failing cache read falls through to the network', () async {
    store.failReads = true;
    expect(await run(CachePolicy.cacheFirst, () async => 8), 8);
  });

  test('a response landing after logout is not cached', () async {
    final gate = Completer<int>();
    final pending = run(CachePolicy.networkOnly, () => gate.future);
    cache.resetSession(); // logout while the request is in flight
    gate.complete(9);
    expect(await pending, 9);
    expect(await store.read('k'), isNull);
  });

  test('a fetch started before logout is not joined after it', () async {
    final oldUser = Completer<int>();
    final first = run(CachePolicy.networkFirst, () => oldUser.future);
    cache.resetSession();
    final second = run(CachePolicy.networkFirst, () async => 2);
    expect(await second, 2);
    oldUser.complete(1);
    expect(await first, 1);
  });

  test('concurrent fetches of one key share the network call', () async {
    var calls = 0;
    final gate = Completer<int>();
    Future<int> slow() {
      calls++;
      return gate.future;
    }

    final a = run(CachePolicy.networkFirst, slow);
    final b = run(CachePolicy.networkFirst, slow);
    gate.complete(5);
    expect(await Future.wait([a, b]), [5, 5]);
    expect(calls, 1);

    // Once done, the next call fetches again.
    expect(await run(CachePolicy.networkOnly, () async => 6), 6);
  });

  test(
    'a value that no longer decodes reads as a miss and is removed',
    () async {
      await cache.write('k', 'not an int');
      expect(await cache.read('k', (j) => j! as int), isNull);
      expect(await store.read('k'), isNull);
    },
  );
}
