import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class AppCachedImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;
  final double? width;
  final double? height;
  final Widget? errorWidget;

  static final Map<String, File> _memoryFileCache = {};

  const AppCachedImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.contain,
    this.width,
    this.height,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    final trimmedUrl = imageUrl.trim();
    if (trimmedUrl.isEmpty) {
      return errorWidget ?? const Icon(Icons.image_not_supported, size: 20);
    }

    // 1. If file was already loaded in memory during this session, show immediately without spinner
    if (_memoryFileCache.containsKey(trimmedUrl)) {
      final cachedFile = _memoryFileCache[trimmedUrl]!;
      if (cachedFile.existsSync()) {
        return Image.file(
          cachedFile,
          fit: fit,
          width: width,
          height: height,
          errorBuilder: (context, error, stackTrace) =>
              errorWidget ?? const Icon(Icons.image_not_supported, size: 20),
        );
      } else {
        _memoryFileCache.remove(trimmedUrl);
      }
    }

    // 2. Check local disk cache (from previous visits / sessions)
    return FutureBuilder<FileInfo?>(
      future: DefaultCacheManager().getFileFromCache(trimmedUrl),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data != null && snapshot.data!.file.existsSync()) {
          _memoryFileCache[trimmedUrl] = snapshot.data!.file;
          return Image.file(
            snapshot.data!.file,
            fit: fit,
            width: width,
            height: height,
            errorBuilder: (context, error, stackTrace) =>
                errorWidget ?? const Icon(Icons.image_not_supported, size: 20),
          );
        }

        // 3. First time download from network: show loading indicator
        return CachedNetworkImage(
          imageUrl: trimmedUrl,
          fit: fit,
          width: width,
          height: height,
          imageBuilder: (context, imageProvider) {
            // Save to memory cache for instant future loads
            DefaultCacheManager().getFileFromCache(trimmedUrl).then((info) {
              if (info != null && info.file.existsSync()) {
                _memoryFileCache[trimmedUrl] = info.file;
              }
            });
            return Image(
              image: imageProvider,
              fit: fit,
              width: width,
              height: height,
            );
          },
          placeholder: (context, url) => const Center(
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          errorWidget: (context, url, error) =>
              errorWidget ?? const Icon(Icons.image_not_supported, size: 20),
        );
      },
    );
  }
}