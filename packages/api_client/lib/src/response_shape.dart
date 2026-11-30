import 'package:core/core.dart';

import 'decoders.dart';

/// Where a backend puts things in its responses and page requests.
///
/// Repositories decode through a [ResponseShape] they receive, so an app on
/// a backend with another format passes its own shape instead of changing
/// the repositories:
///
/// ```dart
/// // { "result": {...} }, pages: { "result": { "items": [...], "meta": {...} } }
/// const shape = ResponseShape(dataKey: 'result', itemsKey: 'items');
/// FacilityRepositoryImpl(api, shape: shape);
/// ```
///
/// Errors are not part of it: their format is read by `ApiErrorMapper`.
final class ResponseShape {
  const ResponseShape({
    this.dataKey,
    this.itemsKey = 'data',
    this.metaKey = 'meta',
    this.pageKey = 'page',
    this.pageSizeKey = 'pageSize',
    this.totalKey = 'total',
    this.hasMoreKey = 'hasMore',
    this.pageParam = 'page',
    this.pageSizeParam = 'pageSize',
  });

  /// Key wrapping every body (`{ "data": ... }`); `null` = not wrapped.
  final String? dataKey;

  /// Page body keys, see [Decoders.paginated].
  final String itemsKey;
  final String? metaKey;
  final String pageKey;
  final String pageSizeKey;
  final String totalKey;
  final String hasMoreKey;

  /// Query parameter names of a page request.
  final String pageParam;
  final String pageSizeParam;

  /// Body → model.
  ResponseDecoder<T> object<T>(FromJson<T> fromJson) =>
      _unwrap(Decoders.object(fromJson));

  /// Body → model, `null` when the payload is `null` (nothing found).
  ResponseDecoder<T?> nullable<T>(FromJson<T> fromJson) =>
      _unwrap((data) => data == null ? null : fromJson(data as JsonMap));

  /// Body → list of models.
  ResponseDecoder<List<T>> list<T>(FromJson<T> fromJson) =>
      _unwrap(Decoders.list(fromJson));

  /// Body → page of models.
  ResponseDecoder<Paginated<T>> page<T>(FromJson<T> fromJson) =>
      pageOf((e) => fromJson(e! as JsonMap));

  /// Body → page of non-object items (dates, ids...).
  ResponseDecoder<Paginated<T>> pageOf<T>(T Function(Object? item) item) =>
      _unwrap(
        Decoders.paginatedOf(
          item,
          itemsKey: itemsKey,
          metaKey: metaKey,
          pageKey: pageKey,
          pageSizeKey: pageSizeKey,
          totalKey: totalKey,
          hasMoreKey: hasMoreKey,
        ),
      );

  /// Query parameters asking for page [page] (1-based) of [size] items.
  Map<String, dynamic> pageQuery({int page = 1, int size = 20}) => {
    pageParam: page,
    pageSizeParam: size,
  };

  ResponseDecoder<T> _unwrap<T>(ResponseDecoder<T> inner) {
    final key = dataKey;
    return key == null ? inner : Decoders.enveloped(inner, key: key);
  }
}
