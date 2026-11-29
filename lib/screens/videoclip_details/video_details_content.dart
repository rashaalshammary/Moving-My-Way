import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/videoclip.dart';
import 'videoclip_info_card.dart';

class VideoDetailsContent extends StatelessWidget {
  final VideoClip clip;
  final double scale;

  const VideoDetailsContent({
    super.key,
    required this.clip,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    const textOnDefaultPhoto = Colors.white;

    return DefaultTextStyle.merge(
      style: const TextStyle(color: textOnDefaultPhoto),
      child: IconTheme.merge(
        data: const IconThemeData(color: textOnDefaultPhoto),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              clip.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppText.font(
                theme.headingFontStyle,
                size: 40 * s,
                weight: FontWeight.w700,
                color: textOnDefaultPhoto,
                role: AppTextRole.screenTitle,
              ),
            ),
            SizedBox(height: 12 * s),
            Text(
              clip.description,
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
              style: AppText.font(
                theme.bodyFontStyle,
                size: 23 * s,
                weight: FontWeight.w500,
                color: textOnDefaultPhoto,
              ),
            ),
            SizedBox(height: 30 * s),
            VideoclipInfoCard(
              clip: clip,
              scale: s,
            ),
          ],
        ),
      ),
    );
  }
}
