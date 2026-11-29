import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/practice_playlist.dart';
import 'practice_stats_card.dart';

class PracticeDetailsContent extends StatelessWidget {
  final PracticePlaylist practice;
  final double scale;
  final bool canEdit;
  final VoidCallback onEdit;
  final Widget clipsSection;

  const PracticeDetailsContent({
    super.key,
    required this.practice,
    required this.scale,
    required this.canEdit,
    required this.onEdit,
    required this.clipsSection,
  });

  static const Color _photoBackgroundTextColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return IconTheme.merge(
      data: const IconThemeData(color: _photoBackgroundTextColor),
      child: DefaultTextStyle.merge(
        style: const TextStyle(color: _photoBackgroundTextColor),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _WhitePracticeHeader(
              practice: practice,
              scale: s,
              canEdit: canEdit,
              onEdit: onEdit,
            ),
            SizedBox(height: 40 * s),
            PracticeStatsCard(
              practice: practice,
              scale: s,
            ),
            SizedBox(height: 34 * s),
            clipsSection,
          ],
        ),
      ),
    );
  }
}

class _WhitePracticeHeader extends StatelessWidget {
  final PracticePlaylist practice;
  final double scale;
  final bool canEdit;
  final VoidCallback onEdit;

  const _WhitePracticeHeader({
    required this.practice,
    required this.scale,
    required this.canEdit,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final s = scale;

    return Stack(
      children: [
        Align(
          alignment: Alignment.center,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                practice.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppText.font(
                  theme.headingFontStyle,
                  size: 44 * s,
                  weight: FontWeight.w800,
                  color: Colors.white,
                  role: AppTextRole.screenTitle,
                ),
              ),
              SizedBox(height: 30 * s),
              Text(
                practice.description,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: AppText.font(
                  theme.bodyFontStyle,
                  size: 22 * s,
                  weight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.94),
                ),
              ),
            ],
          ),
        ),
        if (canEdit)
          Positioned(
            top: 0,
            right: 0,
            child: IconButton(
              onPressed: onEdit,
              icon: const Icon(Icons.edit_rounded),
              color: Colors.white,
              iconSize: 50 * s,
              tooltip: '${theme.practiceSingular} bearbeiten',
            ),
          ),
      ],
    );
  }
}
