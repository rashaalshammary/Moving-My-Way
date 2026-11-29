import 'package:isar_community/isar.dart';

part 'local_practice_playlist.g.dart';

@collection
class LocalPracticePlaylist {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String playlistId;

  late String title;
  late String description;
  String? thumbnailPath;

  /// Stored as stable VideoClip ids. The domain model is rebuilt from these ids.
  List<String> clipIds = [];

  late bool isDownloaded;
  late DateTime createdAt;
  late DateTime updatedAt;

  /// Keeps the user's custom order stable after app restart.
  late int sortOrder;
}
