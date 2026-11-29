import 'package:video_player/video_player.dart';

import 'web_video_storage.dart';
import 'video_source_resolver_stub.dart';

Future<PlatformVideoController> createVideoController(String source) async {
  final path = source.trim();
  if (path.isEmpty) throw ArgumentError.value(source, 'source', 'Video path is empty.');

  if (path.startsWith('assets/')) {
    return PlatformVideoController(
      VideoPlayerController.asset(path),
      () async {},
    );
  }

  final videoId = WebVideoStorage.videoIdFromPath(path);
  if (videoId == null) {
    throw StateError(
      'Im Browser sind nur App-Assets und lokal gespeicherte web-video://-Videos verfügbar. '
      'Ungültige Videoquelle: $path',
    );
  }

  final blobUrl = await WebVideoStorage.createPlaybackUrl(videoId);
  if (blobUrl == null) {
    throw StateError('Das lokal gespeicherte Video wurde in IndexedDB nicht gefunden.');
  }

  return PlatformVideoController(
    VideoPlayerController.networkUrl(Uri.parse(blobUrl)),
    () async => WebVideoStorage.releasePlaybackUrl(videoId),
  );
}
