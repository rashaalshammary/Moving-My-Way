import 'package:video_player/video_player.dart';

class PlatformVideoController {
  PlatformVideoController(this.controller, this.release);
  final VideoPlayerController controller;
  final Future<void> Function() release;
}

Future<PlatformVideoController> createVideoController(String source) async {
  throw UnsupportedError('Video playback is not supported on this platform.');
}
