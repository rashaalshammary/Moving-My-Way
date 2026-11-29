import 'dart:typed_data';

import 'enums.dart';

class VideoClip {
  final String id;
  final String title;
  final String description;
  final String creatorId;
  final String creatorName;
  final String videoAssetPath;
  final String? thumbnailAssetPath;
  /// Present only for a newly picked browser upload until the web storage
  /// backend persists it in IndexedDB. Native uploads continue to use paths.
  final Uint8List? videoBytes;
  final String? originalFileName;
  final Duration duration;
  final List<BodyRegion> bodyRegions;
  final Rythm rythm;
  final VideoType videoType;
  final VideoEnvironment environment;
  final VisibilityStatus visibility;
  final bool isDownloaded;

  const VideoClip({
    required this.id,
    required this.title,
    required this.description,
    required this.creatorId,
    required this.creatorName,
    required this.videoAssetPath,
    required this.duration,
    required this.bodyRegions,
    required this.rythm,
    required this.videoType,
    required this.environment,
    required this.visibility,
    this.thumbnailAssetPath,
    this.videoBytes,
    this.originalFileName,
    this.isDownloaded = false,
  });

  VideoClip copyWith({
    String? id,
    String? title,
    String? description,
    String? creatorId,
    String? creatorName,
    String? videoAssetPath,
    String? thumbnailAssetPath,
    Uint8List? videoBytes,
    String? originalFileName,
    Duration? duration,
    List<BodyRegion>? bodyRegions,
    Rythm? rythm,
    VideoType? videoType,
    VideoEnvironment? environment,
    VisibilityStatus? visibility,
    bool? isDownloaded,
  }) {
    return VideoClip(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      creatorId: creatorId ?? this.creatorId,
      creatorName: creatorName ?? this.creatorName,
      videoAssetPath: videoAssetPath ?? this.videoAssetPath,
      thumbnailAssetPath: thumbnailAssetPath ?? this.thumbnailAssetPath,
      videoBytes: videoBytes ?? this.videoBytes,
      originalFileName: originalFileName ?? this.originalFileName,
      duration: duration ?? this.duration,
      bodyRegions: bodyRegions ?? this.bodyRegions,
      rythm: rythm ?? this.rythm,
      videoType: videoType ?? this.videoType,
      environment: environment ?? this.environment,
      visibility: visibility ?? this.visibility,
      isDownloaded: isDownloaded ?? this.isDownloaded,
    );
  }
}
