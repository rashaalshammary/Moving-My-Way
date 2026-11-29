import 'dart:io';



import 'package:isar_community/isar.dart';

import 'package:path_provider/path_provider.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter/foundation.dart';



import '../data/mock/mock_data.dart';

import '../models/enums.dart';

import '../models/local/local_practice_playlist.dart';

import '../models/local/local_video_clip.dart';

import '../models/practice_playlist.dart';

import '../models/videoclip.dart';



class LocalStorageServiceNative {

const LocalStorageServiceNative._();



static late final Isar _isar;

static bool _initialized = false;



static Isar get isar => _isar;





static const String _favoriteVideoIdsKey = 'favorite_video_ids_v1';



static Future<Set<String>> getFavoriteVideoIds() async {

final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(_favoriteVideoIdsKey)?.toSet() ?? <String>{};

  }



static Future<void> saveFavoriteVideoIds(Set<String> favoriteVideoIds) async {

final prefs = await SharedPreferences.getInstance();

final sortedIds = favoriteVideoIds.toList()..sort();

    await prefs.setStringList(_favoriteVideoIdsKey, sortedIds);

  }





/// Permanently removes all user-created local app data from this device.*

///*

/// This intentionally clears the local database, app-managed files and*

/// SharedPreferences so settings, favorites, custom categories, custom*

/// themes, app terms and first-start setup state are reset together.*

/// Seed/mock library data is restored afterwards so the app has a clean*

/// starting catalog again.*

static Future<void> resetAllLocalData({bool reseedMockData = true}) async {

    await init();



    await _isar.writeTxn(() async {

      await _isar.localPracticePlaylists.clear();

      await _isar.localVideoClips.clear();

    });



    await _deleteAppManagedFiles();



final prefs = await SharedPreferences.getInstance();

    await prefs.clear();



    if (reseedMockData) {

      await _seedMockDataIfDatabaseIsEmpty();

    }

  }



static Future<void> _deleteAppManagedFiles() async {

final documentsDir = await getApplicationDocumentsDirectory();

final appManagedDirs = <Directory>[

      Directory('${documentsDir.path}/videos'),

      Directory('${documentsDir.path}/backgrounds'),

      Directory('${documentsDir.path}/custom_backgrounds'),

    ];



    for (final dir in appManagedDirs) {

      if (await dir.exists()) {

        await dir.delete(recursive: true);

      }

    }

  }



static Future<void> init() async {

    if (_initialized) return;



final dir = await getApplicationDocumentsDirectory();



    _isar = await Isar.open(

      [

        LocalVideoClipSchema,

        LocalPracticePlaylistSchema,

      ],

      directory: dir.path,

      inspector: kDebugMode,

    );



    _initialized = true;

    await _seedMockDataIfDatabaseIsEmpty();

  }



static Future<void> _seedMockDataIfDatabaseIsEmpty() async {

final videoCount = await _isar.localVideoClips.count();

final practiceCount = await _isar.localPracticePlaylists.count();



    if (videoCount > 0 || practiceCount > 0) return;



    await _isar.writeTxn(() async {

      await _isar.localVideoClips.putAll(

        MockData.videos.map(_localVideoFromDomain).toList(),

      );



      await _isar.localPracticePlaylists.putAll(

        MockData.practices.asMap().entries.map((entry) {

          return _localPracticeFromDomain(

            entry.value,

            sortOrder: entry.key,

          );

        }).toList(),

      );

    });

  }



static Future<List<VideoClip>> getVideos() async {

final localVideos = await _isar.localVideoClips.where().findAll();



    localVideos.sort((a, b) => b.createdAt.compareTo(a.createdAt));



    return localVideos.map(_domainVideoFromLocal).toList();

  }



static Future<List<PracticePlaylist>> getPractices() async {

final localVideos = await _isar.localVideoClips.where().findAll();

final videoMap = {

      for (final video in localVideos) video.clipId: _domainVideoFromLocal(video),

    };



final localPractices =

        await _isar.localPracticePlaylists.where().sortBySortOrder().findAll();



    return localPractices.map((practice) {

      return _domainPracticeFromLocal(practice, videoMap);

    }).toList();

  }



static Future<VideoClip> saveVideo(

    VideoClip video, {

    bool copyFileToAppStorage = true,

  }) async {

final safeVideo = copyFileToAppStorage

        ? video.copyWith(videoAssetPath: await importVideoFile(video.videoAssetPath, video.id))

        : video;



    await _isar.writeTxn(() async {

      await _isar.localVideoClips.put(_localVideoFromDomain(safeVideo));

    });



    return safeVideo;

  }



static Future<PracticePlaylist> savePractice(PracticePlaylist practice) async {

final existing = await _isar.localPracticePlaylists

        .filter()

        .playlistIdEqualTo(practice.id)

        .findFirst();



final sortOrder = existing?.sortOrder ??

        await _isar.localPracticePlaylists.count();



    await _isar.writeTxn(() async {

      await _isar.localPracticePlaylists.put(

        _localPracticeFromDomain(practice, sortOrder: sortOrder),

      );

    });



    return practice;

  }



static Future<void> deletePractice(String practiceId) async {

final existing = await _isar.localPracticePlaylists

        .filter()

        .playlistIdEqualTo(practiceId)

        .findFirst();



    if (existing == null) return;



    await _isar.writeTxn(() async {

      await _isar.localPracticePlaylists.delete(existing.id);

    });

  }



static Future<void> savePracticeOrder(List<PracticePlaylist> practices) async {

final existingPractices =

        await _isar.localPracticePlaylists.where().findAll();



final byPlaylistId = {

      for (final practice in existingPractices) practice.playlistId: practice,

    };



    await _isar.writeTxn(() async {

      for (var i = 0; i < practices.length; i++) {

final existing = byPlaylistId[practices[i].id];

        if (existing == null) continue;



        existing.sortOrder = i;

        existing.updatedAt = DateTime.now();

        await _isar.localPracticePlaylists.put(existing);

      }

    });

  }



/// Copies an imported user video into the app's private documents directory.*

/// Asset videos and already-imported app files are left untouched.*

static Future<String> importVideoFile(String sourcePath, String stableId) async {

    if (sourcePath.startsWith('assets/')) return sourcePath;



final sourceFile = File(sourcePath);

    if (!await sourceFile.exists()) return sourcePath;



final documentsDir = await getApplicationDocumentsDirectory();

final videosDir = Directory('${documentsDir.path}/videos');



    if (!await videosDir.exists()) {

      await videosDir.create(recursive: true);

    }



final normalizedVideosDir = videosDir.absolute.path;

final normalizedSource = sourceFile.absolute.path;



    if (normalizedSource.startsWith(normalizedVideosDir)) {

      return normalizedSource;

    }



final extension = _extensionFor(sourcePath);

final safeFileName = '${_safeFileName(stableId)}$extension';

final destinationFile = File('${videosDir.path}/$safeFileName');



var targetFile = destinationFile;

var counter = 1;



    while (await targetFile.exists()) {

      targetFile = File(

        '${videosDir.path}/${_safeFileName(stableId)}_$counter$extension',

      );

      counter++;

    }



final copiedFile = await sourceFile.copy(targetFile.path);

    return copiedFile.path;

  }



static String _extensionFor(String path) {

final cleanPath = path.split('?').first;

final lastSlash = cleanPath.lastIndexOf(Platform.pathSeparator);

final fileName = lastSlash >= 0 ? cleanPath.substring(lastSlash + 1) : cleanPath;

final dot = fileName.lastIndexOf('.');



    if (dot <= 0 || dot == fileName.length - 1) return '.mp4';



final extension = fileName.substring(dot).toLowerCase();

const allowed = {'.mp4', '.mov', '.m4v', '.webm'};



    return allowed.contains(extension) ? extension : '.mp4';

  }



static String _safeFileName(String value) {

final safe = value

        .trim()

        .toLowerCase()

        .replaceAll(RegExp(r'[^a-z0-9_-]+'), '_')

        .replaceAll(RegExp(r'_+'), '_')

        .replaceAll(RegExp(r'^_|_$'), '');



    return safe.isEmpty ? 'video_${DateTime.now().millisecondsSinceEpoch}' : safe;

  }



static LocalVideoClip _localVideoFromDomain(VideoClip video) {

final now = DateTime.now();



    return LocalVideoClip()

      ..clipId = video.id

      ..title = video.title

      ..description = video.description

      ..creatorId = video.creatorId

      ..creatorName = video.creatorName

      ..videoPath = video.videoAssetPath

      ..thumbnailPath = video.thumbnailAssetPath

      ..durationSeconds = video.duration.inSeconds

      ..bodyRegions = video.bodyRegions.map((region) => region.name).toList()

      ..rythm = video.rythm.name

      ..videoType = video.videoType.name

      ..environment = video.environment.name

      ..visibility = video.visibility.name

      ..isDownloaded = video.isDownloaded || !video.videoAssetPath.startsWith('assets/')

      ..createdAt = now

      ..updatedAt = now;

  }



static LocalPracticePlaylist _localPracticeFromDomain(

    PracticePlaylist practice, {

required int sortOrder,

  }) {

final now = DateTime.now();



    return LocalPracticePlaylist()

      ..playlistId = practice.id

      ..title = practice.title

      ..description = practice.description

      ..thumbnailPath = practice.thumbnailAssetPath

      ..clipIds = practice.clips.map((clip) => clip.id).toList()

      ..isDownloaded = practice.isDownloaded

      ..createdAt = practice.createdAt

      ..updatedAt = now

      ..sortOrder = sortOrder;

  }



static VideoClip _domainVideoFromLocal(LocalVideoClip video) {

    return VideoClip(

      id: video.clipId,

      title: video.title,

      description: video.description,

      creatorId: video.creatorId,

      creatorName: video.creatorName,

      videoAssetPath: video.videoPath,

      thumbnailAssetPath: video.thumbnailPath,

      duration: Duration(seconds: video.durationSeconds),

      bodyRegions: video.bodyRegions.map(_bodyRegionFromString).toList(),

      rythm: _rythmFromString(video.rythm),

      videoType: _videoTypeFromString(video.videoType),

      environment: _environmentFromString(video.environment),

      visibility: _visibilityFromString(video.visibility),

      isDownloaded: video.isDownloaded,

    );

  }



static PracticePlaylist _domainPracticeFromLocal(

    LocalPracticePlaylist practice,

    Map<String, VideoClip> videosById,

  ) {

final clips = practice.clipIds

        .map((clipId) => videosById[clipId])

        .whereType<VideoClip>()

        .toList();



    return PracticePlaylist(

      id: practice.playlistId,

      title: practice.title,

      description: practice.description,

      thumbnailAssetPath: practice.thumbnailPath,

      clips: clips,

      createdAt: practice.createdAt,

      isDownloaded: practice.isDownloaded,

    );

  }



static BodyRegion _bodyRegionFromString(String value) {

    return BodyRegion.values.firstWhere(

      (item) => item.name == value,

      orElse: () => BodyRegion.wholeBody,

    );

  }



static Rythm _rythmFromString(String value) {

    return Rythm.values.firstWhere(

      (item) => item.name == value,

      orElse: () => Rythm.holding,

    );

  }



static VideoType _videoTypeFromString(String value) {

    return VideoType.values.firstWhere(

      (item) => item.name == value,

      orElse: () => VideoType.followAlong,

    );

  }



static VideoEnvironment _environmentFromString(String value) {

    return VideoEnvironment.values.firstWhere(

      (item) => item.name == value,

      orElse: () => VideoEnvironment.minimalistic,

    );

  }



static VisibilityStatus _visibilityFromString(String value) {

    return VisibilityStatus.values.firstWhere(

      (item) => item.name == value,

      orElse: () => VisibilityStatus.private,

    );

  }

}


// Top-level functions used by local_storage_service.dart.
// Native persistence continues to use Isar through LocalStorageServiceNative.

Future<void> init() => LocalStorageServiceNative.init();

Future<List<VideoClip>> getVideos() =>
    LocalStorageServiceNative.getVideos();

Future<List<PracticePlaylist>> getPractices() =>
    LocalStorageServiceNative.getPractices();

Future<VideoClip> saveVideo(
  VideoClip video, {
  bool copyFileToAppStorage = true,
}) =>
    LocalStorageServiceNative.saveVideo(
      video,
      copyFileToAppStorage: copyFileToAppStorage,
    );

Future<PracticePlaylist> savePractice(PracticePlaylist practice) =>
    LocalStorageServiceNative.savePractice(practice);

Future<void> deletePractice(String practiceId) =>
    LocalStorageServiceNative.deletePractice(practiceId);

Future<void> savePracticeOrder(List<PracticePlaylist> practices) =>
    LocalStorageServiceNative.savePracticeOrder(practices);

Future<Set<String>> getFavoriteVideoIds() =>
    LocalStorageServiceNative.getFavoriteVideoIds();

Future<void> saveFavoriteVideoIds(Set<String> favoriteVideoIds) =>
    LocalStorageServiceNative.saveFavoriteVideoIds(favoriteVideoIds);

Future<void> resetAllLocalData({bool reseedMockData = true}) =>
    LocalStorageServiceNative.resetAllLocalData(
      reseedMockData: reseedMockData,
    );

Future<String> importVideoFile(String sourcePath, String stableId) =>
    LocalStorageServiceNative.importVideoFile(sourcePath, stableId);
