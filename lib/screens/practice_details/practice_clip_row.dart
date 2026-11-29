import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/videoclip.dart';
import '../videoclip_details_screen.dart';

class PracticeClipRow extends StatelessWidget {
  final VideoClip clip;
  final double scale;
  final bool canEditVideo;
  final ValueChanged<VideoClip> onVideoChanged;

  const PracticeClipRow({
    super.key,
    required this.clip,
    required this.scale,
    required this.canEditVideo,
    required this.onVideoChanged,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () async {
        final updatedClip = await Navigator.push<VideoClip>(
          context,
          MaterialPageRoute(
            builder: (_) => VideoclipDetailsScreen(
              clip: clip,
              canEdit: canEditVideo,
              onVideoChanged: onVideoChanged,
            ),
          ),
        );

        if (updatedClip != null) {
          onVideoChanged(updatedClip);
        }
      },
      child: Container(
        padding: EdgeInsets.all(14 * s),
        decoration: BoxDecoration(
          // The surrounding PracticeClipList shell owns the glass/solid surface.
          // Keeping this inner row transparent prevents the selected theme's pink
          // card color from tinting the white glass background.
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(26 * s),
        ),
        child: Row(
          children: [
            _ClipThumbnail(
              clip: clip,
              scale: s,
            ),
            SizedBox(width: 16 * s),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    clip.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.font(
                      theme.headingFontStyle,
                      size: 20 * s,
                      weight: FontWeight.w700,
                      color: theme.textColor,
                    ),
                  ),
                  SizedBox(height: 4 * s),
                  Text(
                    'Creator: ${clip.creatorName}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.font(
                      theme.bodyFontStyle,
                      size: 16 * s,
                      weight: FontWeight.w500,
                      color: theme.mutedTextColor,
                    ),
                  ),
                  SizedBox(height: 5 * s),
                  Text(
                    clip.bodyRegions.map((region) => region.name).join(', '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.font(
                      theme.bodyFontStyle,
                      size: 15 * s,
                      weight: FontWeight.w600,
                      color: theme.themeColor,
                    ),
                  ),
                ],
              ),
            ),
            if (canEditVideo)
              Icon(
                Icons.edit_rounded,
                color: theme.themeColor,
                size: 24 * s,
              ),
          ],
        ),
      ),
    );
  }
}

class _ClipThumbnail extends StatelessWidget {
  final VideoClip clip;
  final double scale;

  const _ClipThumbnail({
    required this.clip,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final thumbnail = clip.thumbnailAssetPath;

    return Container(
      width: 74 * s,
      height: 74 * s,
      decoration: BoxDecoration(
        color: theme.colors.chip,
        borderRadius: BorderRadius.circular(18 * s),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (thumbnail != null)
            Image.asset(
              thumbnail,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            )
          else
            Icon(
              Icons.self_improvement_rounded,
              color: theme.themeColor,
              size: 30 * s,
            ),
          Container(
            width: 28 * s,
            height: 28 * s,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.82),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.play_arrow_rounded,
              color: theme.themeColor,
              size: 20 * s,
            ),
          ),
        ],
      ),
    );
  }
}