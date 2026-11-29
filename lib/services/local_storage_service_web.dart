import 'dart:convert';
import 'dart:typed_data';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/mock/mock_data.dart';
import '../models/enums.dart';
import '../models/practice_playlist.dart';
import '../models/videoclip.dart';
import 'web_video_storage.dart';

const _videosKey = 'mmw_web_videos_v1';
const _practicesKey = 'mmw_web_practices_v1';
const _favoritesKey = 'favorite_video_ids_v1';

Future<void> init() async {
  final prefs = await SharedPreferences.getInstance();
  if (prefs.containsKey(_videosKey) || prefs.containsKey(_practicesKey)) {
    return;
  }
  await _writeVideos(prefs, MockData.videos);
  await _writePractices(prefs, MockData.practices);
}

Future<List<VideoClip>> getVideos() async {
  await init();
  final prefs = await SharedPreferences.getInstance();
  final raw = prefs.getString(_videosKey);
  if (raw == null || raw.isEmpty) return <VideoClip>[];
  final decoded = jsonDecode(raw) as List<dynamic>;
  final videos = decoded
      .map((item) => _videoFromJson(item as Map<String, dynamic>))
      .toList();
  videos.sort((a, b) => b.id.compareTo(a.id));
  return videos;
}

Future<List<PracticePlaylist>> getPractices() async {
  await init();
  final prefs = await SharedPreferences.getInstance();
  final rawVideos = prefs.getString(_videosKey);
  final rawPractices = prefs.getString(_practicesKey);
  final videos = rawVideos == null
      ? <VideoClip>[]
      : (jsonDecode(rawVideos) as List<dynamic>)
          .map((item) => _videoFromJson(item as Map<String, dynamic>))
          .toList();
  final byId = <String, VideoClip>{for (final video in videos) video.id: video};
  if (rawPractices == null || rawPractices.isEmpty) {
    return <PracticePlaylist>[];
  }
  final rows = jsonDecode(rawPractices) as List<dynamic>;
  return rows.map((item) {
    final row = item as Map<String, dynamic>;
    final ids = (row['clipIds'] as List<dynamic>? ?? const <dynamic>[])
        .cast<String>();
    return PracticePlaylist(
      id: row['id'] as String,
      title: row['title'] as String,
      description: row['description'] as String,
      thumbnailAssetPath: row['thumbnailAssetPath'] as String?,
      clips: ids.map((id) => byId[id]).whereType<VideoClip>().toList(),
      isDownloaded: row['isDownloaded'] as bool? ?? false,
      createdAt: DateTime.tryParse(row['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }).toList();
}

Future<VideoClip> saveVideo(
  VideoClip video, {
  bool copyFileToAppStorage = true,
}) async {
  await init();
  var saved = video;
  if (video.videoBytes != null) {
    final mime = _mimeType(video.originalFileName ?? video.videoAssetPath);
    await WebVideoStorage.saveVideoBytes(video.id, video.videoBytes!, mimeType: mime);
    saved = video.copyWith(
      videoAssetPath: WebVideoStorage.pathForVideo(video.id),
      videoBytes: null,
    );
  } else if (WebVideoStorage.isWebVideoPath(video.videoAssetPath)) {
    // Already persisted in IndexedDB; keep the stable identifier path.
    saved = video;
  }
  final prefs = await SharedPreferences.getInstance();
  final videos = await _readVideos(prefs);
  final index = videos.indexWhere((item) => item.id == saved.id);
  if (index < 0) {
    videos.add(saved);
  } else {
    videos[index] = saved;
  }
  await _writeVideos(prefs, videos);
  return saved;
}

Future<PracticePlaylist> savePractice(PracticePlaylist practice) async {
  await init();
  final prefs = await SharedPreferences.getInstance();
  final practices = await _readPracticeRows(prefs);
  final row = _practiceToJson(practice);
  final index = practices.indexWhere((item) => item['id'] == practice.id);
  if (index < 0) {
    practices.add(row);
  } else {
    practices[index] = row;
  }
  await prefs.setString(_practicesKey, jsonEncode(practices));
  return practice;
}

Future<void> deletePractice(String practiceId) async {
  final prefs = await SharedPreferences.getInstance();
  final practices = await _readPracticeRows(prefs);
  practices.removeWhere((item) => item['id'] == practiceId);
  await prefs.setString(_practicesKey, jsonEncode(practices));
}

Future<void> savePracticeOrder(List<PracticePlaylist> practices) async {
  final prefs = await SharedPreferences.getInstance();
  final rows = await _readPracticeRows(prefs);
  final byId = {for (final row in rows) row['id'] as String: row};
  final ordered = <Map<String, dynamic>>[];
  for (final practice in practices) {
    final row = byId[practice.id];
    if (row != null) ordered.add(row);
  }
  for (final row in rows) {
    if (!ordered.any((item) => item['id'] == row['id'])) ordered.add(row);
  }
  await prefs.setString(_practicesKey, jsonEncode(ordered));
}

Future<Set<String>> getFavoriteVideoIds() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getStringList(_favoritesKey)?.toSet() ?? <String>{};
}

Future<void> saveFavoriteVideoIds(Set<String> favoriteVideoIds) async {
  final prefs = await SharedPreferences.getInstance();
  final sorted = favoriteVideoIds.toList()..sort();
  await prefs.setStringList(_favoritesKey, sorted);
}

Future<void> resetAllLocalData({bool reseedMockData = true}) async {
  final prefs = await SharedPreferences.getInstance();
  await WebVideoStorage.clear();
  await prefs.clear();
  if (reseedMockData) {
    await _writeVideos(prefs, MockData.videos);
    await _writePractices(prefs, MockData.practices);
  }
}

Future<String> importVideoFile(String sourcePath, String stableId) async =>
    sourcePath;

Future<List<VideoClip>> _readVideos(SharedPreferences prefs) async {
  final raw = prefs.getString(_videosKey);
  if (raw == null || raw.isEmpty) return <VideoClip>[];
  return (jsonDecode(raw) as List<dynamic>)
      .map((item) => _videoFromJson(item as Map<String, dynamic>))
      .toList();
}

Future<List<Map<String, dynamic>>> _readPracticeRows(
    SharedPreferences prefs) async {
  final raw = prefs.getString(_practicesKey);
  if (raw == null || raw.isEmpty) return <Map<String, dynamic>>[];
  return (jsonDecode(raw) as List<dynamic>)
      .map((item) => Map<String, dynamic>.from(item as Map))
      .toList();
}

Future<void> _writeVideos(
  SharedPreferences prefs,
  List<VideoClip> videos,
) async {
  await prefs.setString(
    _videosKey,
    jsonEncode(videos.map(_videoToJson).toList()),
  );
}

Future<void> _writePractices(
  SharedPreferences prefs,
  List<PracticePlaylist> practices,
) async {
  await prefs.setString(
    _practicesKey,
    jsonEncode(practices.map(_practiceToJson).toList()),
  );
}

Map<String, dynamic> _videoToJson(VideoClip video) => <String, dynamic>{
      'id': video.id,
      'title': video.title,
      'description': video.description,
      'creatorId': video.creatorId,
      'creatorName': video.creatorName,
      'videoAssetPath': video.videoAssetPath,
      'thumbnailAssetPath': video.thumbnailAssetPath,
      'durationSeconds': video.duration.inSeconds,
      'bodyRegions': video.bodyRegions.map((item) => item.name).toList(),
      'rythm': video.rythm.name,
      'videoType': video.videoType.name,
      'environment': video.environment.name,
      'visibility': video.visibility.name,
      'isDownloaded': video.isDownloaded,
    };

VideoClip _videoFromJson(Map<String, dynamic> row) => VideoClip(
      id: row['id'] as String,
      title: row['title'] as String? ?? '',
      description: row['description'] as String? ?? '',
      creatorId: row['creatorId'] as String? ?? '',
      creatorName: row['creatorName'] as String? ?? '',
      videoAssetPath: row['videoAssetPath'] as String? ?? '',
      thumbnailAssetPath: row['thumbnailAssetPath'] as String?,
      duration: Duration(seconds: row['durationSeconds'] as int? ?? 0),
      bodyRegions: (row['bodyRegions'] as List<dynamic>? ?? const <dynamic>[])
          .map((value) => BodyRegion.values.firstWhere(
                (item) => item.name == value,
                orElse: () => BodyRegion.wholeBody,
              ))
          .toList(),
      rythm: Rythm.values.firstWhere(
        (item) => item.name == row['rythm'],
        orElse: () => Rythm.holding,
      ),
      videoType: VideoType.values.firstWhere(
        (item) => item.name == row['videoType'],
        orElse: () => VideoType.followAlong,
      ),
      environment: VideoEnvironment.values.firstWhere(
        (item) => item.name == row['environment'],
        orElse: () => VideoEnvironment.minimalistic,
      ),
      visibility: VisibilityStatus.values.firstWhere(
        (item) => item.name == row['visibility'],
        orElse: () => VisibilityStatus.private,
      ),
      isDownloaded: row['isDownloaded'] as bool? ?? false,
    );

Map<String, dynamic> _practiceToJson(PracticePlaylist practice) =>
    <String, dynamic>{
      'id': practice.id,
      'title': practice.title,
      'description': practice.description,
      'thumbnailAssetPath': practice.thumbnailAssetPath,
      'clipIds': practice.clips.map((clip) => clip.id).toList(),
      'isDownloaded': practice.isDownloaded,
      'createdAt': practice.createdAt.toIso8601String(),
    };

String _mimeType(String name) {
  final lower = name.toLowerCase();
  if (lower.endsWith('.webm')) return 'video/webm';
  if (lower.endsWith('.mov')) return 'video/quicktime';
  if (lower.endsWith('.m4v')) return 'video/x-m4v';
  return 'video/mp4';
}
