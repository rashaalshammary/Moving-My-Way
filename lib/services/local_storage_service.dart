import 'local_storage_service_stub.dart'
    if (dart.library.io) 'local_storage_service_native.dart'
    if (dart.library.js_interop) 'local_storage_service_web.dart' as platform;

import '../models/practice_playlist.dart';
import '../models/videoclip.dart';

/// Shared storage API. Native platforms use Isar + app-private files;
/// Flutter Web uses browser persistence + IndexedDB for uploaded video bytes.
class LocalStorageService {
  LocalStorageService._();

  static Future<void> init() => platform.init();

  static Future<List<VideoClip>> getVideos() => platform.getVideos();

  static Future<List<PracticePlaylist>> getPractices() =>
      platform.getPractices();

  static Future<VideoClip> saveVideo(
    VideoClip video, {
    bool copyFileToAppStorage = true,
  }) =>
      platform.saveVideo(video, copyFileToAppStorage: copyFileToAppStorage);

  static Future<PracticePlaylist> savePractice(PracticePlaylist practice) =>
      platform.savePractice(practice);

  static Future<void> deletePractice(String practiceId) =>
      platform.deletePractice(practiceId);

  static Future<void> savePracticeOrder(List<PracticePlaylist> practices) =>
      platform.savePracticeOrder(practices);

  static Future<Set<String>> getFavoriteVideoIds() =>
      platform.getFavoriteVideoIds();

  static Future<void> saveFavoriteVideoIds(Set<String> favoriteVideoIds) =>
      platform.saveFavoriteVideoIds(favoriteVideoIds);

  static Future<void> resetAllLocalData({bool reseedMockData = true}) =>
      platform.resetAllLocalData(reseedMockData: reseedMockData);

  static Future<String> importVideoFile(String sourcePath, String stableId) =>
      platform.importVideoFile(sourcePath, stableId);
}
