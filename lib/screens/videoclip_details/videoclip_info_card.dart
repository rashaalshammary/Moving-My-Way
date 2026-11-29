import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/videoclip.dart';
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


class VideoclipInfoCard extends StatelessWidget {
  final VideoClip clip;
  final double scale;

  const VideoclipInfoCard({
    super.key,
    required this.clip,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 32,
      padding: EdgeInsets.all(24 * s),
      color: _detailCardColor(theme),
      borderColor: _detailBorderColor(theme),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoLine(label: 'Creator', value: clip.creatorName, scale: s),
          _InfoLine(label: 'Typ', value: clip.videoType.name, scale: s),
          _InfoLine(label: 'Rhythmus', value: clip.rythm.name, scale: s),
          _InfoLine(label: 'Umgebung', value: clip.environment.name, scale: s),
          _InfoLine(
            label: 'Körperregionen',
            value: clip.bodyRegions.map((region) => region.name).join(', '),
            scale: s,
          ),
          _InfoLine(
            label: 'Länge',
            value: '${clip.duration.inSeconds}s',
            scale: s,
          ),
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  final String label;
  final String value;
  final double scale;

  const _InfoLine({
    required this.label,
    required this.value,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final s = scale;

    return Padding(
      padding: EdgeInsets.only(bottom: 14 * s),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.font(
                theme.bodyFontStyle,
                size: 20 * s,
                weight: FontWeight.w600,
                color: theme.mutedTextColor,
              ),
            ),
          ),
          SizedBox(width: 16 * s),
          Expanded(
            child: Text(
              value,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
              style: AppText.font(
                theme.bodyFontStyle,
                size: 20 * s,
                weight: FontWeight.w700,
                color: theme.textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}