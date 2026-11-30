/// Key convention for the JSON cache (`CacheStore` / `JsonCache`).
///
/// Format: `<domain>.<name>[.<id>]`, so a whole domain can be dropped with
/// `invalidatePrefix('<domain>.')`. Data that does not belong to the user
/// starts with [publicPrefix] and survives logout; everything else is wiped.
///
/// Concrete keys live with their domain (repository), not here.
abstract final class CacheKeys {
  static const publicPrefix = 'public.';

  /// `public.<key>`: kept on logout.
  static String public(String key) => '$publicPrefix$key';
}

/// How long cached data stays fresh (`ttl`) and when it must be dropped
/// (`maxAge`). Health data is never kept longer than [sensitiveMaxAge].
abstract final class CacheTtl {
  static const sensitive = Duration(minutes: 5);
  static const sensitiveMaxAge = Duration(hours: 12);

  static const publicList = Duration(hours: 6);
  static const publicMaxAge = Duration(days: 7);

  /// Max age of a private file (PDF, images that need a token) kept in RAM.
  static const privateFilesMaxAge = Duration(hours: 24);
}

/// SharedPreferences keys used by shared packages (settings and flags only,
/// never JSON blobs). App-specific keys live in the app.
abstract final class PrefKeys {
  /// Id of the user whose data is currently cached.
  static const cacheOwner = 'cache.owner';
}
