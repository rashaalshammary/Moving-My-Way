import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/practice_playlist.dart';
import '../../shared/widgets/glass_card.dart';

Color _detailCardColor(dynamic theme) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: 0.24)
      : theme.solidCardColor;
}

Color _detailBorderColor(dynamic theme) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: 0.42)
      : theme.borderColor;
}


class PracticeStatsCard extends StatelessWidget {
  final PracticePlaylist practice;
  final double scale;

  const PracticeStatsCard({
    super.key,
    required this.practice,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 36,
      padding: EdgeInsets.all(26 * s),
      color: _detailCardColor(theme),
      borderColor: _detailBorderColor(theme),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: _StatItem(
              label: 'Clips',
              value: '${practice.clipCount}',
              scale: s,
            ),
          ),
          Expanded(
            child: _StatItem(
              label: 'Minuten',
              value: '${practice.totalDuration.inMinutes}',
              scale: s,
            ),
          ),
          Expanded(
            child: _LockStatItem(
              scale: s,
              isDownloaded: practice.isDownloaded,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final double scale;

  const _StatItem({
    required this.label,
    required this.value,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final s = scale;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          softWrap: false,
          textAlign: TextAlign.center,
          style: AppText.font(
            theme.headingFontStyle,
            size: 28 * s,
            weight: FontWeight.w700,
            color: theme.textColor,
          ),
        ),
        SizedBox(height: 4 * s),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          softWrap: false,
          textAlign: TextAlign.center,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 18 * s,
            weight: FontWeight.w500,
            color: theme.mutedTextColor,
          ),
        ),
      ],
    );
  }
}

class _LockStatItem extends StatelessWidget {
  final double scale;
  final bool isDownloaded;

  const _LockStatItem({
    required this.scale,
    required this.isDownloaded,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final s = scale;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          isDownloaded ? Icons.lock_open_rounded : Icons.lock_outline_rounded,
          color: theme.themeColor,
          size: 31 * s,
        ),
        SizedBox(height: 4 * s),
        Text(
          'Offline',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          softWrap: false,
          textAlign: TextAlign.center,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 18 * s,
            weight: FontWeight.w500,
            color: theme.mutedTextColor,
          ),
        ),
      ],
    );
  }
}