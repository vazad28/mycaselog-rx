import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';

import '../annotations.dart';
import 'media_cache.dart';

class CachedImage extends StatelessWidget {
  const CachedImage({
    required this.mediaModel,
    this.imageSize = ImageSize.thumb,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    super.key,
  });

  final MediaModel mediaModel;
  final double? height;
  final double? width;
  final ImageSize imageSize;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    final imageUrl = imageSize == ImageSize.thumb
        ? mediaModel.thumbUri
        : mediaModel.mediumUri;

    return FadeInImage(
      placeholder: MemoryImage(kTransparentImage),
      fit: fit,
      width: width,
      fadeInDuration: Durations.short1,
      // ignore: avoid_redundant_argument_values
      fadeOutDuration: Durations.short1,
      image: MediaCacheManager(
        imageUrl ?? mediaModel.fileUri ?? '',
      ),
    );
  }
}
