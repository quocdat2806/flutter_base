import 'package:core/core.dart';

/// Converts a decoded response body into `T`.
typedef ResponseDecoder<T> = T Function(Object? data);

/// Decoder helpers for the common response shapes.
abstract final class Decoders {
  /// Body is a JSON object → model.
  static ResponseDecoder<T> object<T>(FromJson<T> fromJson) =>
      (data) => fromJson(data! as JsonMap);

  /// Body is a JSON array → list of models.
  static ResponseDecoder<List<T>> list<T>(FromJson<T> fromJson) =>
      (data) => (data! as List<dynamic>)
          .map((e) => fromJson(e as JsonMap))
          .toList(growable: false);

  /// Body is wrapped in an envelope, e.g. `{ "data": {...} }`.
  static ResponseDecoder<T> enveloped<T>(
    ResponseDecoder<T> inner, {
    String key = 'data',
  }) =>
      (data) => inner((data! as JsonMap)[key]);

  /// Paginated envelope:
  /// `{ "data": [...], "meta": { "page": 1, "pageSize": 20, "total": 95,
  /// "hasMore": true } }` (`total` and `hasMore` optional). Adjust key names
  /// to match the backend; [metaKey] `null` reads the page fields next to
  /// the items (`{ "content": [...], "page": 1, "size": 20 }`).
  static ResponseDecoder<Paginated<T>> paginated<T>(
    FromJson<T> fromJson, {
    String itemsKey = 'data',
    String? metaKey = 'meta',
    String pageKey = 'page',
    String pageSizeKey = 'pageSize',
    String totalKey = 'total',
    String hasMoreKey = 'hasMore',
  }) => paginatedOf(
    (e) => fromJson(e! as JsonMap),
    itemsKey: itemsKey,
    metaKey: metaKey,
    pageKey: pageKey,
    pageSizeKey: pageSizeKey,
    totalKey: totalKey,
    hasMoreKey: hasMoreKey,
  );

  /// [paginated] for items that are not JSON objects (dates, ids...).
  static ResponseDecoder<Paginated<T>> paginatedOf<T>(
    T Function(Object? item) item, {
    String itemsKey = 'data',
    String? metaKey = 'meta',
    String pageKey = 'page',
    String pageSizeKey = 'pageSize',
    String totalKey = 'total',
    String hasMoreKey = 'hasMore',
  }) => (data) {
    final json = data! as JsonMap;
    final meta = metaKey == null
        ? json
        : (json[metaKey] as JsonMap?) ?? const {};
    final items = (json[itemsKey] as List<dynamic>)
        .map(item)
        .toList(growable: false);
    return Paginated(
      items: items,
      page: (meta[pageKey] as num?)?.toInt() ?? 1,
      pageSize: (meta[pageSizeKey] as num?)?.toInt() ?? items.length,
      total: (meta[totalKey] as num?)?.toInt(),
      knownHasMore: meta[hasMoreKey] as bool?,
    );
  };

  /// Ignore the body (204 / fire-and-forget endpoints).
  static void none(Object? _) {}
}
