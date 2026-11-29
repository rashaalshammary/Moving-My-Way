import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/videoclip.dart';
import '../../shared/widgets/glass_card.dart';

class PracticeClipTile extends StatelessWidget {
  final double scale;
  final int index;
  final VideoClip clip;
  final bool canEdit;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const PracticeClipTile({super.key, 
    required this.scale,
    required this.index,
    required this.clip,
    required this.canEdit,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final usePhotoText = theme.backgroundPhotosEnabled || theme.glassEffectsEnabled;
    final titleColor = usePhotoText ? Colors.white : theme.themeColor;
    final metaColor = usePhotoText
        ? Colors.white.withValues(alpha: 0.78)
        : theme.mutedTextColor;
    final chipColor = theme.isNinetiesCaliAesthetic
        ? theme.themeColor
        : theme.themeColor.withValues(alpha: 0.92);

    return GlassCard(
      scale: s,
      radius: theme.isNinetiesCaliAesthetic ? 0 : 24,
      padding: EdgeInsets.symmetric(horizontal: 12 * s, vertical: 10 * s),
      ninetiesCaliTitle: theme.isNinetiesCaliAesthetic
          ? '${index + 1}. ${clip.title}'
          : null,
      child: Row(
        children: [
          PracticeClipThumbnail(scale: s, clip: clip),
          SizedBox(width: 12 * s),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  clip.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.font(
                    theme.headingFontStyle,
                    size: 18 * s,
                    weight: FontWeight.w900,
                    color: titleColor,
                    minSize: 13,
                  ),
                ),
                SizedBox(height: 4 * s),
                Text(
                  'Creator: ${clip.creatorName}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.font(
                    theme.bodyFontStyle,
                    size: 13 * s,
                    weight: FontWeight.w700,
                    color: metaColor,
                    minSize: 10,
                  ),
                ),
                SizedBox(height: 5 * s),
                Text(
                  _bodyRegionLabels(clip),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.font(
                    theme.bodyFontStyle,
                    size: 12.5 * s,
                    weight: FontWeight.w700,
                    color: chipColor,
                    minSize: 10,
                  ),
                ),
              ],
            ),
          ),
          if (canEdit) ...[
            SizedBox(width: 8 * s),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ReorderableDragStartListener(
                  index: index,
                  child: PracticeClipActionButton(
                    scale: s,
                    icon: CupertinoIcons.line_horizontal_3,
                    tooltip: 'Reihenfolge ändern',
                    onTap: () {},
                  ),
                ),
                SizedBox(height: 8 * s),
                PracticeClipActionButton(
                  scale: s,
                  icon: CupertinoIcons.pencil,
                  tooltip: 'Clip bearbeiten',
                  onTap: onEdit,
                ),
                SizedBox(height: 8 * s),
                PracticeClipActionButton(
                  scale: s,
                  icon: CupertinoIcons.trash,
                  tooltip: 'Aus Practice entfernen',
                  destructive: true,
                  onTap: onDelete,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  String _bodyRegionLabels(VideoClip clip) {
    if (clip.bodyRegions.isEmpty) return 'Keine Körperbereiche';
    return clip.bodyRegions.map((region) => region.name).join(', ');
  }
}

class PracticeClipThumbnail extends StatelessWidget {
  final double scale;
  final VideoClip clip;

  const PracticeClipThumbnail({super.key, 
    required this.scale,
    required this.clip,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final path = clip.thumbnailAssetPath;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16 * s),
      child: SizedBox(
        width: 72 * s,
        height: 72 * s,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (path == null || path.trim().isEmpty)
              const ColoredBox(color: Color(0x22FFFFFF))
            else if (path.startsWith('assets/'))
              Image.asset(path, fit: BoxFit.cover)
            else
              Image.file(File(path), fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.08),
              ),
            ),
            Center(
              child: Container(
                width: 34 * s,
                height: 34 * s,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.86),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  CupertinoIcons.play_fill,
                  color: ThemeScope.of(context).themeColor,
                  size: 17 * s,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PracticeClipActionButton extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool destructive;

  const PracticeClipActionButton({super.key, 
    required this.scale,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.destructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final color = destructive ? const Color(0xFFFF3B5F) : theme.themeColor;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onTap,
          child: Container(
            width: 36 * s,
            height: 36 * s,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              shape: BoxShape.circle,
              border: Border.all(
                color: color.withValues(alpha: 0.42),
                width: 1.1,
              ),
            ),
            child: Icon(icon, color: color, size: 19 * s),
          ),
        ),
      ),
    );
  }
}

class PracticeClipListHint extends StatelessWidget {
  final double scale;

  const PracticeClipListHint({super.key, required this.scale});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Row(
      children: [
        Icon(
          CupertinoIcons.arrow_up_arrow_down,
          size: 16 * s,
          color: theme.backgroundPhotosEnabled
              ? Colors.white.withValues(alpha: 0.76)
              : theme.mutedTextColor,
        ),
        SizedBox(width: 8 * s),
        Expanded(
          child: Text(
            'Dragge die Griffe, um Videos neu zu sortieren. Löschen entfernt nur aus dieser Practice.',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppText.font(
              theme.bodyFontStyle,
              size: 12.5 * s,
              weight: FontWeight.w700,
              color: theme.backgroundPhotosEnabled
                  ? Colors.white.withValues(alpha: 0.76)
                  : theme.mutedTextColor,
              minSize: 10,
              height: 1.18,
            ),
          ),
        ),
      ],
    );
  }
}

class EmptyPracticeClipList extends StatelessWidget {
  final double scale;

  const EmptyPracticeClipList({super.key, required this.scale});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: theme.isNinetiesCaliAesthetic ? 0 : 24,
      padding: EdgeInsets.all(22 * s),
      child: Text(
        'Diese Practice enthält noch keine Clips.',
        textAlign: TextAlign.center,
        style: AppText.font(
          theme.bodyFontStyle,
          size: 15 * s,
          weight: FontWeight.w700,
          color: theme.backgroundPhotosEnabled
              ? Colors.white.withValues(alpha: 0.82)
              : theme.mutedTextColor,
          minSize: 12,
        ),
      ),
    );
  }
}

class DialogActionButton extends StatelessWidget {
  final double scale;
  final String label;
  final bool filled;
  final VoidCallback onTap;

  const DialogActionButton({super.key, 
    required this.scale,
    required this.label,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Material(
      color: filled ? theme.themeColor : Colors.transparent,
      borderRadius: BorderRadius.circular(theme.isNinetiesCaliAesthetic ? 6 * s : 999),
      child: InkWell(
        borderRadius: BorderRadius.circular(theme.isNinetiesCaliAesthetic ? 6 * s : 999),
        onTap: onTap,
        child: Container(
          height: 46 * s,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              theme.isNinetiesCaliAesthetic ? 6 * s : 999,
            ),
            border: Border.all(
              color: filled ? theme.themeColor : theme.borderColor,
              width: 1.2,
            ),
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.font(
              theme.bodyFontStyle,
              size: 14 * s,
              weight: FontWeight.w900,
              color: filled ? Colors.white : theme.themeColor,
              minSize: 11,
            ),
          ),
        ),
      ),
    );
  }
}
