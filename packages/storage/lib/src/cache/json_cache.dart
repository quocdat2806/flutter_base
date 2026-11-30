import 'dart:convert';

import 'package:core/core.dart';

import 'cache_policy.dart';

/// Cached value with its write time.
final class CacheEntry<T> {
  const CacheEntry(this.value, this.savedAt);

  final T value;

  /// Show "updated at …" in the UI when serving this while offline.
  final DateTime savedAt;

  bool isFresh(Duration ttl, {DateTime? now}) =>
      (now ?? DateTime.now()).difference(savedAt) < ttl;
}

/// TTL cache of JSON-serialisable values on top of a [CacheStore].
///
/// * `ttl` – how long a value counts as fresh ([CachePolicy.cacheFirst]).
/// * `maxAge` – hard limit; after it the value is gone, even offline. Use
///   [CacheTtl.sensitiveMaxAge] for health data.
///
/// Keys follow [CacheKeys]: user data is wiped on logout, keys starting with
/// [CacheKeys.publicPrefix] are kept.
///
/// The cache is best effort: a failing read or write is logged and treated
/// as a miss, never turned into an error for the caller. Concurrent [fetch]es
/// of the same key share one network call.
final class JsonCache {
  JsonCache(this._store, {DateTime Function()? clock, AppLogger? logger})
    : _clock = clock ?? DateTime.now,
      _logger = logger ?? log;

  final CacheStore _store;
  final DateTime Function() _clock;
  final AppLogger _logger;
  final _inFlight = <String, Future<Object?>>{};

  int _session = 0;

  /// Current session number. Capture it before a network call and pass it
  /// to [write], so a response that lands after logout isn't stored.
  int get session => _session;

  /// Starts a new session: writes tagged with an older [session] are
  /// dropped, and running fetches are no longer joined (their response
  /// belongs to the previous user). Call right before wiping the cache on
  /// logout.
  void resetSession() {
    _session++;
    _inFlight.clear();
  }

  Future<CacheEntry<T>?> read<T>(
    String key,
    T Function(Object? json) decode,
  ) async {
    final record = await _store.read(key);
    if (record == null) return null;
    try {
      return CacheEntry(decode(jsonDecode(record.value)), record.savedAt);
    } catch (_) {
      // Schema changed or corrupted → behave as a miss.
      await invalidate(key);
      return null;
    }
  }

  /// Stores [json]. When [session] is given and a logout happened since it
  /// was captured, nothing is written.
  Future<void> write(
    String key,
    Object? json, {
    Duration? maxAge,
    int? session,
  }) async {
    if (session != null && session != _session) return;
    await _store.write(key, jsonEncode(json), maxAge: maxAge);
  }

  Future<void> invalidate(String key) => _store.remove(key);

  /// Drops every key starting with [prefix], e.g. `'appointment.'`.
  Future<void> invalidatePrefix(String prefix) =>
      _store.removeWhere(prefix: prefix);

  /// Applies [policy] to a single read.
  ///
  /// * [fetch] loads from the network (throws [Failure]).
  /// * [encode] / [decode] convert between the model and JSON.
  ///
  /// A call for a [key] that is already being fetched joins it.
  Future<T> fetch<T>({
    required String key,
    required Future<T> Function() fetch,
    required Object? Function(T value) encode,
    required T Function(Object? json) decode,
    CachePolicy policy = CachePolicy.networkFirst,
    Duration ttl = const Duration(minutes: 5),
    Duration? maxAge,
  }) {
    if (policy == CachePolicy.cacheOnly) {
      return _fetch(
        key: key,
        fetch: fetch,
        encode: encode,
        decode: decode,
        policy: policy,
        ttl: ttl,
        maxAge: maxAge,
      );
    }
    final running = _inFlight[key];
    if (running != null) return running.then((v) => v as T);
    final future = _fetch(
      key: key,
      fetch: fetch,
      encode: encode,
      decode: decode,
      policy: policy,
      ttl: ttl,
      maxAge: maxAge,
    );
    _inFlight[key] = future;
    return future.whenComplete(() {
      // resetSession() may have dropped ours and a new fetch taken the key.
      if (identical(_inFlight[key], future)) _inFlight.remove(key);
    });
  }

  Future<T> _fetch<T>({
    required String key,
    required Future<T> Function() fetch,
    required Object? Function(T value) encode,
    required T Function(Object? json) decode,
    required CachePolicy policy,
    required Duration ttl,
    required Duration? maxAge,
  }) async {
    Future<CacheEntry<T>?> readSafe() async {
      try {
        return await read(key, decode);
      } catch (e, st) {
        _logger.w('[cache] read "$key" failed: $e\n$st');
        return null;
      }
    }

    Future<T> fetchAndStore() async {
      final session = _session;
      final value = await fetch();
      // The network answered: a cache problem must not lose that answer.
      try {
        await write(key, encode(value), maxAge: maxAge, session: session);
      } catch (e, st) {
        _logger.w('[cache] write "$key" failed: $e\n$st');
      }
      return value;
    }

    switch (policy) {
      case CachePolicy.networkOnly:
        return fetchAndStore();

      case CachePolicy.cacheOnly:
        final cached = await readSafe();
        if (cached == null) {
          throw CacheFailure('No cached value for "$key"');
        }
        return cached.value;

      case CachePolicy.cacheFirst:
        final cached = await readSafe();
        if (cached != null && cached.isFresh(ttl, now: _clock())) {
          return cached.value;
        }
        try {
          return await fetchAndStore();
        } on Failure catch (e) {
          if (cached != null && _isOfflineError(e)) return cached.value;
          rethrow;
        }

      case CachePolicy.networkFirst:
        try {
          return await fetchAndStore();
        } on Failure catch (e) {
          if (!_isOfflineError(e)) rethrow;
          final cached = await readSafe();
          if (cached == null) rethrow;
          return cached.value;
        }
    }
  }

  /// Only fall back to cache for connectivity problems – never mask auth or
  /// validation errors with stale data.
  static bool _isOfflineError(Failure e) => switch (e) {
    NetworkFailure() || TimeoutFailure() => true,
    ServerFailure(:final statusCode?) => statusCode >= 500,
    _ => false,
  };
}
