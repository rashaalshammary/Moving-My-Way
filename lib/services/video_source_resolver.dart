import 'package:video_player/video_player.dart';

import 'video_source_resolver_stub.dart'
    if (dart.library.io) 'video_source_resolver_native.dart'
    if (dart.library.js_interop) 'video_source_resolver_web.dart' as platform;

/// Owns a controller and any temporary resources required by its source.
class VideoSourceHandle {
  VideoSourceHandle._(this.controller, this._release);

  final VideoPlayerController controller;
  final Future<void> Function() _release;
  bool _disposed = false;

  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    try {
      await controller.dispose();
    } finally {
      await _release();
    }
  }

  static Future<VideoSourceHandle> create(String source) async {
    final resolved = await platform.createVideoController(source);
    return VideoSourceHandle._(resolved.controller, resolved.release);
  }
}
