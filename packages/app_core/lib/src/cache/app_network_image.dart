import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';

import '../di/di.dart';
import 'file_cache_service.dart';

/// Network image backed by [FileCacheService] (registered by `CacheModule`).
/// Use instead of `CachedNetworkImage`:
///
/// * public images go through the shared disk cache;
/// * `private: true` images (results, documents) get the token and stay in
///   RAM only.
class AppNetworkImage extends StatefulWidget {
  const AppNetworkImage(
    this.url, {
    super.key,
    this.private = false,
    this.width,
    this.height,
    this.fit,
    this.placeholder,
    this.error,
  });

  final String url;

  /// `true` for images that need the user's token (RAM only, wiped on
  /// logout).
  final bool private;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final Widget? placeholder;
  final Widget? error;

  @override
  State<AppNetworkImage> createState() => _AppNetworkImageState();
}

class _AppNetworkImageState extends State<AppNetworkImage> {
  Future<Uint8List>? _bytes;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(AppNetworkImage old) {
    super.didUpdateWidget(old);
    if (old.url != widget.url || old.private != widget.private) _load();
  }

  void _load() => _bytes = widget.private
      ? getIt<FileCacheService>().privateBytes(widget.url)
      : null;

  @override
  Widget build(BuildContext context) {
    final w = widget;
    final bytes = _bytes;
    if (bytes == null) {
      return CachedNetworkImage(
        imageUrl: w.url,
        cacheManager: getIt<FileCacheService>().publicFiles,
        width: w.width,
        height: w.height,
        fit: w.fit,
        placeholder: w.placeholder == null ? null : (_, _) => w.placeholder!,
        errorWidget: w.error == null ? null : (_, _, _) => w.error!,
      );
    }
    return FutureBuilder<Uint8List>(
      future: bytes,
      builder: (context, snap) => switch (snap) {
        AsyncSnapshot(hasData: true, :final data?) => Image.memory(
          data,
          width: w.width,
          height: w.height,
          fit: w.fit,
        ),
        AsyncSnapshot(hasError: true) =>
          w.error ?? SizedBox(width: w.width, height: w.height),
        _ => w.placeholder ?? SizedBox(width: w.width, height: w.height),
      },
    );
  }
}
