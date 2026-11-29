import 'package:flutter/material.dart';

import '../core/design/app_scale.dart';
import '../core/design/app_screen_layout.dart';
import '../core/theme/theme_scope.dart';
import '../models/practice_playlist.dart';
import '../models/videoclip.dart';
import '../shared/widgets/app_gradient_background.dart';
import 'practice_details/edit_practice_sheet.dart';
import 'practice_details/practice_clip_list.dart';
import 'practice_details/practice_details_content.dart';

class PracticeDetailsScreen extends StatefulWidget {
  final PracticePlaylist practice;
  final List<VideoClip> availableVideos;
  final bool canEdit;
  final ValueChanged<PracticePlaylist>? onPracticeChanged;
  final ValueChanged<VideoClip>? onVideoChanged;

  const PracticeDetailsScreen({
    super.key,
    required this.practice,
    this.availableVideos = const [],
    this.canEdit = false,
    this.onPracticeChanged,
    this.onVideoChanged,
  });

  @override
  State<PracticeDetailsScreen> createState() => _PracticeDetailsScreenState();
}

class _PracticeDetailsScreenState extends State<PracticeDetailsScreen> {
  late PracticePlaylist practice;

  @override
  void initState() {
    super.initState();
    practice = widget.practice;
  }

  @override
  void didUpdateWidget(covariant PracticeDetailsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.practice.id != widget.practice.id ||
        oldWidget.practice != widget.practice) {
      practice = widget.practice;
    }
  }

  Future<void> _openEditSheet() async {
    final updatedPractice = await showModalBottomSheet<PracticePlaylist>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (_) => EditPracticeSheet(
        practice: practice,
        availableVideos: widget.availableVideos,
      ),
    );

    if (updatedPractice == null) return;

    _persistPractice(updatedPractice);
  }

  void _persistPractice(PracticePlaylist updatedPractice) {
    setState(() => practice = updatedPractice);
    widget.onPracticeChanged?.call(updatedPractice);
  }

  void _handlePracticeClipChanged(VideoClip updatedClip) {
    final updatedPractice = practice.copyWith(
      clips: practice.clips.map((clip) {
        return clip.id == updatedClip.id ? updatedClip : clip;
      }).toList(growable: false),
    );

    _persistPractice(updatedPractice);

    // Important: this screen edits the playlist composition only. It does not
    // delete or mutate the global Explore/video library unless the parent
    // explicitly chooses to do that through its own onVideoChanged handler.
  }

  void _handlePracticeClipsReordered(List<VideoClip> reorderedClips) {
    final updatedPractice = practice.copyWith(
      clips: List<VideoClip>.unmodifiable(reorderedClips),
    );

    // This persists the new clip order through MainNavigationScreen ->
    // LocalStorageService.savePractice(). Isar stores only clip ids for the
    // playlist, so the global video library remains untouched.
    _persistPractice(updatedPractice);
  }

  void _handlePracticeClipRemoved(VideoClip removedClip) {
    final updatedPractice = practice.copyWith(
      clips: practice.clips
          .where((clip) => clip.id != removedClip.id)
          .toList(growable: false),
    );

    // Removing a clip here only removes its id from this playlist. The VideoClip
    // itself stays saved in the video library / Explore catalogue.
    _persistPractice(updatedPractice);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);
    final media = MediaQuery.of(context);
    final horizontalPadding = AppScreenLayout.horizontalPadding(context, s);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppGradientBackground(
        child: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  34 * s,
                  horizontalPadding,
                  140 * s,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: AppScreenLayout.maxContentWidth(
                        context,
                        nineties: 680,
                        liquid: 760,
                      ),
                    ),
                    child: PracticeDetailsContent(
                      practice: practice,
                      scale: s,
                      canEdit: widget.canEdit,
                      onEdit: _openEditSheet,
                      clipsSection: PracticeClipList(
                        practice: practice,
                        scale: s,
                        canEditVideo: widget.canEdit,
                        onVideoChanged: _handlePracticeClipChanged,
                        onClipsReordered: _handlePracticeClipsReordered,
                        onClipRemoved: _handlePracticeClipRemoved,
                      ),
                    ),
                  ),
                ),
              ),

              Positioned(
                left: horizontalPadding - (12 * s),
                top: media.orientation == Orientation.landscape ? 10 * s : 18 * s,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(100),
                    onTap: () => Navigator.of(context).maybePop(),
                    child: Container(
                      width: 44 * s,
                      height: 44 * s,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: theme.backgroundPhotosEnabled
                            ? Colors.white.withValues(alpha: 0.18)
                            : theme.cardColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: theme.backgroundPhotosEnabled
                              ? Colors.white.withValues(alpha: 0.42)
                              : theme.borderColor,
                          width: 1.2,
                        ),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: theme.backgroundPhotosEnabled
                            ? Colors.white
                            : theme.themeColor,
                        size: 20 * s,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
