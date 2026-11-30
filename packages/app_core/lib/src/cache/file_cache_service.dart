import 'dart:typed_data';

import 'package:api_client/api_client.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import 'dio_file_service.dart';
import 'private_file_cache.dart';

/// Binary files (images, PDF, audio).
///
/// * Public files (doctor photos, banners): disk cache [publicFiles], shared
///   with `cached_network_image` through `AppNetworkImage`. Kept on logout,
///   never sends the token.
/// * Private files (prescriptions, results, invoices): **RAM only**
///   ([PrivateFileCache]); the token goes to the API origin only. Nothing is
///   written to disk except a temporary file while a viewer needs a path.
final class FileCacheService {
  FileCacheService({
    required Dio dio,
    required Uri apiBaseUri,
    Duration publicMaxAge = const Duration(days: 7),
    int publicMaxFiles = 300,
    int privateMaxBytes = 25 * 1024 * 1024,
  }) : _apiBaseUri = apiBaseUri,
       publicFiles = CacheManager(
         Config(
           'public_files',
           stalePeriod: publicMaxAge,
           maxNrOfCacheObjects: publicMaxFiles,
           fileService: DioFileService(
             dio,
             apiBaseUri: apiBaseUri,
             authenticate: false,
             validFor: publicMaxAge,
           ),
         ),
       ),
       privateFiles = PrivateFileCache(
         maxBytes: privateMaxBytes,
         maxAge: CacheTtl.privateFilesMaxAge,
         download: (uri) async {
           final response = await dio.getUri<List<int>>(
             uri,
             options: apiOptions(responseType: ResponseType.bytes),
           );
           return Uint8List.fromList(response.data ?? const []);
         },
       );

  final Uri _apiBaseUri;
  final CacheManager publicFiles;
  final PrivateFileCache privateFiles;

  /// Local path of a public [url], downloading it first if needed.
  Future<String> publicFilePath(String url, {String? key}) async =>
      (await publicFiles.getSingleFile(url, key: key)).path;

  /// Contents of a private [url] (relative to the API or absolute), from RAM
  /// or downloaded. For `Image.memory`, PDF viewers that take bytes...
  Future<Uint8List> privateBytes(String url, {String? key}) =>
      privateFiles.bytes(_apiBaseUri.resolve(url), key: key);

  /// Runs [use] with a temporary file of a private [url] and deletes it when
  /// [use] completes. For viewers that only accept a file path:
  ///
  /// ```dart
  /// await files.withPrivateFile(url, extension: '.pdf', (path) =>
  ///     Navigator.of(context).push(
  ///       MaterialPageRoute<void>(builder: (_) => PdfScreen(path: path)),
  ///     ));
  /// ```
  Future<T> withPrivateFile<T>(
    String url,
    Future<T> Function(String path) use, {
    String? key,
    String extension = '',
  }) => privateFiles.withTempFile(
    _apiBaseUri.resolve(url),
    use,
    key: key,
    extension: extension,
  );

  /// Drops every private file (sign-out, startup leftovers).
  Future<void> clearPrivate() => privateFiles.clear();
}
