import 'dart:io';

import 'package:video_player/video_player.dart';

import 'video_source_resolver_stub.dart';

Future<PlatformVideoController> createVideoController(String source) async {
  final path = source.trim();
  if (path.isEmpty) throw ArgumentError.value(source, 'source', 'Video path is empty.');

  final controller = path.startsWith('assets/')
      ? VideoPlayerController.asset(path)
      : VideoPlayerController.file(File(path));

  return PlatformVideoController(controller, () async {});
}
