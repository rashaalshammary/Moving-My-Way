part of '../dashboard_screen.dart';

abstract class _PracticeCategoryBase {
  String get id;
  String get title;
  IconData get icon;
  bool get isPersonal;

  List<PracticePlaylist> resolvePractices(List<PracticePlaylist> practices);
  List<VideoClip> resolveVideos(List<VideoClip> videos);
}

class _BuiltInPracticeCategory implements _PracticeCategoryBase {
  @override
  final String id;
  @override
  final String title;
  @override
  final IconData icon;
  final bool Function(VideoClip clip) videoMatcher;

  const _BuiltInPracticeCategory({
    required this.id,
    required this.title,
    required this.icon,
    required this.videoMatcher,
  });

  @override
  bool get isPersonal => false;

  @override
  List<VideoClip> resolveVideos(List<VideoClip> videos) {
    return videos.where(videoMatcher).toList();
  }

  @override
  List<PracticePlaylist> resolvePractices(List<PracticePlaylist> practices) {
    return practices.where((practice) {
      return practice.clips.any(videoMatcher);
    }).toList();
  }
}

class _PersonalPracticeCategory implements _PracticeCategoryBase {
  @override
  final String id;
  @override
  final String title;
  @override
  final IconData icon;

  /// Unique ids. The default Dart Set keeps insertion order, so this still
  /// supports stable category ordering after drag-and-drop while preventing
  /// duplicates by design.
  final Set<String> practiceIds;
  final Set<String> videoIds;

  const _PersonalPracticeCategory({
    required this.id,
    required this.title,
    required this.icon,
    required this.practiceIds,
    required this.videoIds,
  });

  factory _PersonalPracticeCategory.create({
    required String title,
    required IconData icon,
    required Iterable<String> practiceIds,
    required Iterable<String> videoIds,
  }) {
    return _PersonalPracticeCategory(
      id: 'custom:${DateTime.now().microsecondsSinceEpoch}',
      title: title,
      icon: icon,
      practiceIds: _uniqueIds(practiceIds),
      videoIds: _uniqueIds(videoIds),
    );
  }

  factory _PersonalPracticeCategory.fromCategory({
    required _PracticeCategoryBase category,
    required Iterable<PracticePlaylist> practices,
    required Iterable<VideoClip> videos,
  }) {
    return _PersonalPracticeCategory(
      id: category.id,
      title: category.title,
      icon: category.icon,
      practiceIds: _uniqueIds(practices.map((practice) => practice.id)),
      videoIds: _uniqueIds(videos.map((clip) => clip.id)),
    );
  }

  factory _PersonalPracticeCategory.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final title = json['title'];
    final iconCodePoint = json['iconCodePoint'];

    if (id is! String || title is! String || iconCodePoint is! int) {
      throw const FormatException('Invalid persisted category');
    }

    return _PersonalPracticeCategory(
      id: id,
      title: title,
      icon: IconData(
        iconCodePoint,
        fontFamily: json['iconFontFamily'] is String
            ? json['iconFontFamily'] as String
            : 'MaterialIcons',
        fontPackage: json['iconFontPackage'] is String
            ? json['iconFontPackage'] as String
            : null,
      ),
      practiceIds: _uniqueIds(json['practiceIds'] is List
          ? (json['practiceIds'] as List).whereType<String>()
          : const <String>[]),
      videoIds: _uniqueIds(json['videoIds'] is List
          ? (json['videoIds'] as List).whereType<String>()
          : const <String>[]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'iconCodePoint': icon.codePoint,
      'iconFontFamily': icon.fontFamily,
      'iconFontPackage': icon.fontPackage,
      'practiceIds': practiceIds.toList(growable: false),
      'videoIds': videoIds.toList(growable: false),
    };
  }

  _PersonalPracticeCategory copyWith({
    String? title,
    IconData? icon,
    Iterable<String>? practiceIds,
    Iterable<String>? videoIds,
  }) {
    return _PersonalPracticeCategory(
      id: id,
      title: title ?? this.title,
      icon: icon ?? this.icon,
      practiceIds: practiceIds == null ? this.practiceIds : _uniqueIds(practiceIds),
      videoIds: videoIds == null ? this.videoIds : _uniqueIds(videoIds),
    );
  }

  static Set<String> _uniqueIds(Iterable<String> ids) {
    final result = <String>{};
    for (final id in ids) {
      final cleanId = id.trim();
      if (cleanId.isEmpty) continue;
      result.add(cleanId);
    }
    return result;
  }

  @override
  bool get isPersonal => true;

  @override
  List<PracticePlaylist> resolvePractices(List<PracticePlaylist> practices) {
    final byId = {for (final practice in practices) practice.id: practice};
    return practiceIds.map((id) => byId[id]).whereType<PracticePlaylist>().toList();
  }

  @override
  List<VideoClip> resolveVideos(List<VideoClip> videos) {
    final byId = {for (final clip in videos) clip.id: clip};
    return videoIds.map((id) => byId[id]).whereType<VideoClip>().toList();
  }
}
