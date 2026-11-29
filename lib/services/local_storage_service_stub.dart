import '../models/practice_playlist.dart';
import '../models/videoclip.dart';

Future<void> init() async {}
Future<List<VideoClip>> getVideos() async => <VideoClip>[];
Future<List<PracticePlaylist>> getPractices() async => <PracticePlaylist>[];

Future<VideoClip> saveVideo(
  VideoClip video, {
  bool copyFileToAppStorage = true,
}) async => video;

Future<PracticePlaylist> savePractice(PracticePlaylist practice) async =>
    practice;

Future<void> deletePractice(String practiceId) async {}

Future<void> savePracticeOrder(List<PracticePlaylist> practices) async {}

Future<Set<String>> getFavoriteVideoIds() async => <String>{};

Future<void> saveFavoriteVideoIds(Set<String> favoriteVideoIds) async {}

Future<void> resetAllLocalData({bool reseedMockData = true}) async {}

Future<String> importVideoFile(String sourcePath, String stableId) async =>
    sourcePath;
