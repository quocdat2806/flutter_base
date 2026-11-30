import 'package:api_client/api_client.dart';

/// Response format of this backend: every body is wrapped as
/// `{code, success, message, data, errorCode}`, lists are Spring pages
/// `{content: [...], page, size, totalElements, totalPages}` (1-based) and
/// page requests use `?page=&size=`.
///
/// Default of every repository here; an app on another backend passes its
/// own [ResponseShape] to the repository constructors.
const backendShape = ResponseShape(
  dataKey: 'data',
  itemsKey: 'content',
  metaKey: null,
  pageSizeKey: 'size',
  totalKey: 'totalElements',
  pageSizeParam: 'size',
);
