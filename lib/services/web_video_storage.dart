import 'dart:typed_data';

import 'web_video_storage_stub.dart'
    if (dart.library.js_interop) 'web_video_storage_web.dart' as platform;

/// Browser-only persistence for user-uploaded video bytes.
///
/// Videos are stored as Blob values in IndexedDB. The native implementation
/// intentionally does not use IndexedDB; native file storage is handled by
/// the platform-specific storage batch.
class WebVideoStorage {
  WebVideoStorage._();

  static const String _pathPrefix = 'web-video://';

  static String pathForVideo(String videoId) => '$_pathPrefix$videoId';

  static bool isWebVideoPath(String path) => path.startsWith(_pathPrefix);

  static String? videoIdFromPath(String path) {
    if (!isWebVideoPath(path)) return null;
    final id = path.substring(_pathPrefix.length);
    return id.isEmpty ? null : id;
  }

  /// Stores the picked file bytes persistently in the browser's IndexedDB.
  static Future<void> saveVideoBytes(
    String videoId,
    Uint8List bytes, {
    String mimeType = 'video/mp4',
  }) {
    return platform.saveVideoBytes(videoId, bytes, mimeType: mimeType);
  }

  /// Returns a browser Blob URL that can be passed to VideoPlayerController
  /// through VideoPlayerController.networkUrl(Uri.parse(url)).
  ///
  /// The URL remains valid until [releasePlaybackUrl] is called or the page
  /// is closed. It is not itself the persistent storage location.
  static Future<String?> createPlaybackUrl(String videoId) {
    return platform.createPlaybackUrl(videoId);
  }

  static Future<String?> createPlaybackUrlForPath(String path) {
    final id = videoIdFromPath(path);
    if (id == null) return Future<String?>.value(null);
    return createPlaybackUrl(id);
  }

  static void releasePlaybackUrl(String videoId) {
    platform.releasePlaybackUrl(videoId);
  }

  static Future<void> deleteVideo(String videoId) {
    return platform.deleteVideo(videoId);
  }

  static Future<void> clear() => platform.clear();
}
