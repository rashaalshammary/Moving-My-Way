import 'dart:typed_data';

/// Non-web fallback. Browser storage is only available on Flutter Web.
Future<void> saveVideoBytes(
  String videoId,
  Uint8List bytes, {
  String mimeType = 'video/mp4',
}) async {
  throw UnsupportedError('IndexedDB video storage is only available on web.');
}

Future<String?> createPlaybackUrl(String videoId) async => null;

void releasePlaybackUrl(String videoId) {}

Future<void> deleteVideo(String videoId) async {}

Future<void> clear() async {}
