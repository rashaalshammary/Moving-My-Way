import 'videoclip.dart';

class PracticePlaylist {
  final String id;
  final String title;
  final String description;
  final String? thumbnailAssetPath;
  final List<VideoClip> clips;
  final bool isDownloaded;
  final DateTime createdAt;

  const PracticePlaylist({
    required this.id,
    required this.title,
    required this.description,
    required this.clips,
    required this.createdAt,
    this.thumbnailAssetPath,
    this.isDownloaded = false,
  });

  Duration get totalDuration {
    return clips.fold(Duration.zero, (sum, clip) => sum + clip.duration);
  }

  int get clipCount => clips.length;

  PracticePlaylist copyWith({
    String? id,
    String? title,
    String? description,
    String? thumbnailAssetPath,
    List<VideoClip>? clips,
    bool? isDownloaded,
    DateTime? createdAt,
  }) {
    return PracticePlaylist(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      clips: clips ?? this.clips,
      createdAt: createdAt ?? this.createdAt,
      thumbnailAssetPath: thumbnailAssetPath ?? this.thumbnailAssetPath,
      isDownloaded: isDownloaded ?? this.isDownloaded,
    );
  }
}
