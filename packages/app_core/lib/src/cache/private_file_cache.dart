import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

/// Files that need the user's token (prescription PDF, results, invoices),
/// kept **in RAM only**: reopening one in the same session is instant, and
/// nothing reaches the disk or OS backups. Gone on sign-out ([clear]) and
/// when the app is killed.
///
/// Least recently used files are dropped beyond [maxBytes]; a file older
/// than [maxAge] is downloaded again.
final class PrivateFileCache {
  PrivateFileCache({
    required Future<Uint8List> Function(Uri uri) download,
    this.maxBytes = 25 * 1024 * 1024,
    this.maxAge = const Duration(hours: 24),
    DateTime Function()? clock,
    Directory? tempRoot,
  }) : _download = download,
       _clock = clock ?? DateTime.now,
       _tempRoot = tempRoot;

  final Future<Uint8List> Function(Uri uri) _download;
  final DateTime Function() _clock;
  final Directory? _tempRoot;

  /// RAM budget for all cached files.
  final int maxBytes;

  /// A file older than this is downloaded again.
  final Duration maxAge;

  // Insertion order = recency order (most recent last).
  final _entries = <String, _Entry>{};
  final _inFlight = <String, Future<Uint8List>>{};
  int _bytes = 0;
  int _generation = 0;
  Directory? _tempDir;

  /// Bytes currently held.
  int get sizeInBytes => _bytes;

  /// Contents of [uri], from RAM or downloaded. [key] identifies the file
  /// when its URL changes on every request (e.g. S3 presigned links).
  Future<Uint8List> bytes(Uri uri, {String? key}) {
    final k = key ?? uri.toString();
    final hit = _entries.remove(k);
    if (hit != null && _clock().difference(hit.savedAt) < maxAge) {
      _entries[k] = hit; // mark as most recently used
      return Future.value(hit.data);
    }
    if (hit != null) _bytes -= hit.data.length;

    final running = _inFlight[k];
    if (running != null) return running;
    final generation = _generation;
    late final Future<Uint8List> future;
    future = _download(uri)
        .then((data) {
          // Signed out while downloading: never keep it for the next user.
          if (generation == _generation) _put(k, data);
          return data;
        })
        .whenComplete(() {
          // Only remove our own entry: clear() may have replaced it.
          if (identical(_inFlight[k], future)) _inFlight.remove(k);
        });
    return _inFlight[k] = future;
  }

  /// Runs [use] with a temporary file holding [uri] (for viewers that only
  /// take a path) and deletes the file when [use] completes (see
  /// `FileCacheService.withPrivateFile`).
  Future<T> withTempFile<T>(
    Uri uri,
    Future<T> Function(String path) use, {
    String? key,
    String extension = '',
  }) async {
    final data = await bytes(uri, key: key);
    final dir = await _temp();
    final file = File(
      '${dir.path}/${DateTime.now().microsecondsSinceEpoch}$extension',
    );
    await file.writeAsBytes(data, flush: true);
    try {
      return await use(file.path);
    } finally {
      if (file.existsSync()) await file.delete();
    }
  }

  /// Drops every cached file and leftover temporary file (sign-out, start).
  Future<void> clear() async {
    _generation++;
    _inFlight.clear();
    _entries.clear();
    _bytes = 0;
    final dir = _tempDir ?? _rootDir();
    _tempDir = null;
    if (dir.existsSync()) await dir.delete(recursive: true);
  }

  void _put(String key, Uint8List data) {
    if (data.length > maxBytes) return; // too big to keep: served once
    _entries[key] = _Entry(data, _clock());
    _bytes += data.length;
    while (_bytes > maxBytes && _entries.isNotEmpty) {
      final oldest = _entries.keys.first;
      _bytes -= _entries.remove(oldest)!.data.length;
    }
  }

  // Under the OS temp / cache dir, which is excluded from backups.
  Directory _rootDir() =>
      Directory('${(_tempRoot ?? Directory.systemTemp).path}/private_files');

  Future<Directory> _temp() async =>
      _tempDir ??= await _rootDir().create(recursive: true);
}

final class _Entry {
  _Entry(this.data, this.savedAt);
  final Uint8List data;
  final DateTime savedAt;
}
