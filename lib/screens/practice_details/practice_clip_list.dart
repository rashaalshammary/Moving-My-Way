import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/practice_playlist.dart';
import '../../models/videoclip.dart';
import '../../shared/widgets/glass_card.dart';
import '../videoclip_details/edit_video_sheet.dart';
import 'practice_clip_tile.dart';

class PracticeClipList extends StatelessWidget {
  final PracticePlaylist practice;
  final double scale;
  final bool canEditVideo;
  final ValueChanged<VideoClip>? onVideoChanged;
  final ValueChanged<List<VideoClip>>? onClipsReordered;
  final ValueChanged<VideoClip>? onClipRemoved;

  const PracticeClipList({
    super.key,
    required this.practice,
    required this.scale,
    this.canEditVideo = false,
    this.onVideoChanged,
    this.onClipsReordered,
    this.onClipRemoved,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final clips = practice.clips;

    if (clips.isEmpty) {
      return EmptyPracticeClipList(scale: s);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (canEditVideo) ...[
          PracticeClipListHint(scale: s),
          SizedBox(height: 12 * s),
        ],
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          buildDefaultDragHandles: false,
          proxyDecorator: (child, index, animation) {
            return Material(
              color: Colors.transparent,
              child: AnimatedBuilder(
                animation: animation,
                builder: (context, _) {
                  final t = Curves.easeOutCubic.transform(animation.value);
                  return Transform.scale(
                    scale: 1.0 + (0.018 * t),
                    child: Opacity(
                      opacity: 0.92,
                      child: child,
                    ),
                  );
                },
              ),
            );
          },
          onReorder: canEditVideo ? _handleReorder : (_, _) {},
          itemCount: clips.length,
          itemBuilder: (context, index) {
            final clip = clips[index];

            return Padding(
              key: ValueKey('practice-${practice.id}-clip-${clip.id}'),
              padding: EdgeInsets.only(bottom: 14 * s),
              child: PracticeClipTile(
                scale: s,
                index: index,
                clip: clip,
                canEdit: canEditVideo,
                onEdit: () => _openEditSheet(context, clip),
                onDelete: () => _confirmRemoveClip(context, clip),
              ),
            );
          },
        ),
        if (canEditVideo && clips.length > 1) ...[
          SizedBox(height: 4 * s),
          Text(
            'Die Reihenfolge wird in dieser Practice gespeichert. Die Videos bleiben weiterhin in deiner Library und im Explore-Katalog.',
            style: AppText.font(
              theme.bodyFontStyle,
              size: 12.5 * s,
              weight: FontWeight.w600,
              color: theme.backgroundPhotosEnabled
                  ? Colors.white.withValues(alpha: 0.74)
                  : theme.mutedTextColor,
              height: 1.24,
              minSize: 10,
            ),
          ),
        ],
      ],
    );
  }

  void _handleReorder(int oldIndex, int newIndex) {
    if (onClipsReordered == null) return;

    final reorderedClips = List<VideoClip>.of(practice.clips);

    if (newIndex > oldIndex) newIndex -= 1;
    if (oldIndex < 0 || oldIndex >= reorderedClips.length) return;
    if (newIndex < 0 || newIndex > reorderedClips.length) return;

    final item = reorderedClips.removeAt(oldIndex);
    reorderedClips.insert(newIndex, item);

    onClipsReordered!(List<VideoClip>.unmodifiable(reorderedClips));
  }

  Future<void> _openEditSheet(BuildContext context, VideoClip clip) async {
    if (!canEditVideo) return;

    final updatedClip = await showModalBottomSheet<VideoClip>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (_) => EditVideoSheet(clip: clip),
    );

    if (updatedClip == null) return;
    onVideoChanged?.call(updatedClip);
  }

  Future<void> _confirmRemoveClip(BuildContext context, VideoClip clip) async {
    if (!canEditVideo) return;

    final theme = ThemeScope.of(context);
    final s = scale;

    final confirmed = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.38),
      builder: (dialogContext) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 24 * s),
          backgroundColor: Colors.transparent,
          child: GlassCard(
            scale: s,
            radius: theme.isNinetiesCaliAesthetic ? 0 : 28,
            padding: EdgeInsets.all(22 * s),
            ninetiesCaliTitle: theme.isNinetiesCaliAesthetic
                ? 'Remove Clip'
                : null,
            ninetiesCaliOnClose: () => Navigator.pop(dialogContext, false),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Clip aus Practice entfernen?',
                  style: AppText.font(
                    theme.headingFontStyle,
                    size: 22 * s,
                    weight: FontWeight.w900,
                    color: theme.textColor,
                    minSize: 16,
                  ),
                ),
                SizedBox(height: 10 * s),
                Text(
                  '„${clip.title}“ wird nur aus dieser Playlist entfernt. Das Video bleibt in der Library und im Explore-Katalog erhalten.',
                  style: AppText.font(
                    theme.bodyFontStyle,
                    size: 14 * s,
                    weight: FontWeight.w600,
                    color: theme.mutedTextColor,
                    height: 1.32,
                    minSize: 11,
                  ),
                ),
                SizedBox(height: 22 * s),
                Row(
                  children: [
                    Expanded(
                      child: DialogActionButton(
                        scale: s,
                        label: 'Abbrechen',
                        filled: false,
                        onTap: () => Navigator.pop(dialogContext, false),
                      ),
                    ),
                    SizedBox(width: 12 * s),
                    Expanded(
                      child: DialogActionButton(
                        scale: s,
                        label: 'Entfernen',
                        filled: true,
                        onTap: () => Navigator.pop(dialogContext, true),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (confirmed == true) onClipRemoved?.call(clip);
  }
}
