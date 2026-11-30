import 'dart:convert';

import '../../error/failure.dart';
import '../../typedefs/json.dart';

/// Key-value storage contract, implemented in `storage` by:
/// * `SharedPreferencesStorageService` – settings, flags, small cache.
/// * `SecureStorageService` – tokens, PINs, PII (Keychain / Keystore).
///
/// For structured / queryable data use `DatabaseService` instead.
/// Pick the implementation at the composition root; anything sensitive must
/// get a [SecureStorage].
///
/// Typed getters return `null` when the key is missing or holds a value of
/// another type. Backend failures surface as [CacheFailure].
abstract interface class StorageService {
  /// Reads [key] as [T]. Returns `null` when the key is missing or holds a
  /// value that isn't a [T].
  ///
  /// ```dart
  /// final count = await storage.get<int>('launch_count');
  /// ```
  Future<T?> get<T>(String key);

  /// Writes [value] under [key]. Supported types: `String`, `bool`, `int`,
  /// `double`, `List<String>`. Anything else throws [ArgumentError]; store
  /// objects with `setJson` instead.
  Future<void> set<T extends Object>(String key, T value);

  Future<bool> containsKey(String key);
  Future<void> remove(String key);

  /// Clears every key owned by this service. When [allowList] is given only
  /// those keys are removed.
  Future<void> clear({Set<String>? allowList});
}

/// A [StorageService] that encrypts at rest (Keychain / Keystore).
///
/// Code that persists secrets should require this type instead of
/// [StorageService], so passing a plain-text store doesn't compile.
abstract interface class SecureStorage implements StorageService {}

/// JSON helpers available on every [StorageService].
extension StorageServiceJson on StorageService {
  Future<JsonMap?> getJson(String key) async {
    final raw = await get<String>(key);
    if (raw == null) return null;
    Object? cause;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is JsonMap) return decoded;
      cause = 'expected a JSON object, got ${decoded.runtimeType}';
    } on FormatException catch (e) {
      cause = e.message;
    }
    // Corrupted entry: drop it so the app can recover.
    await remove(key);
    throw CacheFailure('Corrupted JSON at "$key": $cause');
  }

  Future<void> setJson(String key, JsonMap value) =>
      set(key, jsonEncode(value));

  Future<T?> getObject<T>(String key, FromJson<T> fromJson) async {
    final json = await getJson(key);
    return json == null ? null : fromJson(json);
  }
}
