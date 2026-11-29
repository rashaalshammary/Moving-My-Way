import 'package:flutter/widgets.dart';

Widget buildVideoThumbnailImage(String path) {
  if (path.startsWith('assets/')) {
    return Image.asset(path, fit: BoxFit.cover);
  }
  // User uploads currently persist video bytes, not separate thumbnail images.
  return const ColoredBox(color: Color(0xFF333333));
}
