import 'dart:async';

import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:flutter/widgets.dart';
import 'package:storage/storage.dart';

/// Keeps cached data from outliving the session that fetched it.
///
/// * Startup: drops leftover private files (e.g. a temporary file of a
///   viewer the app was killed in).
/// * Startup / app resume: drops expired JSON rows.
/// * Signed out (any reason): wipes user JSON (keeps `public.*`), private
///   files and the owner marker.
/// * Signed in: [claimFor] the account, wiping first if the cache was
///   written for someone else (e.g. a previous wipe failed half-way).
///
/// `AppBootstrap` registers it (`CacheModule`) and starts it after the
/// session is restored, before the first frame.
final class SessionCacheGuard {
  SessionCacheGuard({
    required JsonCache jsonCache,
    required CacheStore store,
    required Future<void> Function() clearPrivateFiles,
    required StorageService prefs,
    AppLogger? logger,
  }) : _jsonCache = jsonCache,
       _store = store,
       _clearPrivateFiles = clearPrivateFiles,
       _prefs = prefs,
       _logger = logger ?? log;

  final JsonCache _jsonCache;
  final CacheStore _store;
  final Future<void> Function() _clearPrivateFiles;
  final StorageService _prefs;
  final AppLogger _logger;

  StreamSubscription<AuthStatus>? _authSub;
  AppLifecycleListener? _lifecycle;
  String? Function()? _ownerId;
  AuthStatus? _lastStatus;
  Future<void> _queue = Future.value();

  /// Runs maintenance, handles [current] (awaited, so the cache is claimed
  /// or wiped before any screen reads it), then follows [status].
  ///
  /// [ownerId] returns the signed-in account id; `null` skips the claim.
  Future<void> start(
    Stream<AuthStatus> status, {
    AuthStatus? current,
    String? Function()? ownerId,
  }) async {
    _ownerId = ownerId;
    await _try('clear private files', _clearPrivateFiles);
    await runMaintenance();
    _lifecycle = AppLifecycleListener(
      onResume: () => unawaited(runMaintenance()),
    );
    _authSub = status.listen((s) => unawaited(_handle(s)));
    if (current != null) await _handle(current);
  }

  Future<void> dispose() async {
    _lifecycle?.dispose();
    await _authSub?.cancel();
  }

  // Serialised and de-duplicated: the stream replays the current status.
  // Errors are caught so one failure never breaks the queue (or startup).
  Future<void> _handle(AuthStatus status) => _queue = _queue.then(
    (_) => _try('handle $status', () async {
      if (status == _lastStatus) return;
      _lastStatus = status;
      switch (status) {
        case Unauthenticated():
          await clearUserData();
        case Authenticated():
          final id = _ownerId?.call();
          if (id != null) await claimFor(id);
        case AuthUnknown():
          break;
      }
    }),
  );

  Future<void> runMaintenance() =>
      _try('purge expired cache', _store.purgeExpired);

  /// Wipes everything that belongs to the user. Each step runs even if an
  /// earlier one failed.
  Future<void> clearUserData() async {
    _jsonCache.resetSession();
    await _try(
      'clear JSON cache',
      () => _store.clear(keepPrefix: CacheKeys.publicPrefix),
    );
    await _try('clear private files', _clearPrivateFiles);
    await _try('clear cache owner', () => _prefs.remove(PrefKeys.cacheOwner));
  }

  /// Marks the cache as belonging to [userId], wiping it first if it was
  /// written for anyone else.
  Future<void> claimFor(String userId) async {
    final owner = await _prefs.get<String>(PrefKeys.cacheOwner);
    if (owner == userId) return;
    await clearUserData();
    await _prefs.set(PrefKeys.cacheOwner, userId);
  }

  Future<void> _try(String what, Future<void> Function() body) async {
    try {
      await body();
    } catch (e, st) {
      _logger.e('[cache] $what failed', error: e, stackTrace: st);
    }
  }
}
