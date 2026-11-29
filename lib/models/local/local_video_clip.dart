import 'package:isar_community/isar.dart';

part 'local_video_clip.g.dart';

@collection
class LocalVideoClip {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String clipId;

  late String title;
  late String description;
  late String creatorId;
  late String creatorName;

  /// Can be an asset path (`assets/videos/...`) or a local file path.
  late String videoPath;

  String? thumbnailPath;
  late int durationSeconds;

  List<String> bodyRegions = [];
  late String rythm;
  late String videoType;
  late String environment;
  late String visibility;

  late bool isDownloaded;
  late DateTime createdAt;
  late DateTime updatedAt;
}
