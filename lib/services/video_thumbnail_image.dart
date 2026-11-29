import 'package:flutter/widgets.dart';

import 'video_thumbnail_image_stub.dart'
    if (dart.library.io) 'video_thumbnail_image_native.dart'
    if (dart.library.js_interop) 'video_thumbnail_image_web.dart' as platform;

class VideoThumbnailImage extends StatelessWidget {
  const VideoThumbnailImage({super.key, required this.path});

  final String path;

  @override
  Widget build(BuildContext context) => platform.buildVideoThumbnailImage(path);
}
