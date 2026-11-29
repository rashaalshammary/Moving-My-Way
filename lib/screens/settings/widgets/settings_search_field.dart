part of '../settings_home_screen.dart';

class _SearchField extends StatelessWidget {
  final double scale;

  const _SearchField({required this.scale});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Container(
      height: 58 * s,
      padding: EdgeInsets.symmetric(horizontal: 18 * s),
      decoration: BoxDecoration(
        color: theme.glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.16)
            : theme.surfaceColor.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(theme.isNinetiesCaliAesthetic ? 4 * s : 24 * s),
        border: Border.all(
          color: theme.glassEffectsEnabled
              ? Colors.white.withValues(alpha: 0.32)
              : theme.borderColor,
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: theme.themeColor, size: 25 * s),
          SizedBox(width: 12 * s),
          Expanded(
            child: Text(
              'Einstellung suchen',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.font(
                theme.bodyFontStyle,
                size: 16 * s,
                weight: FontWeight.w800,
                color: theme.glassEffectsEnabled
                    ? Colors.white.withValues(alpha: 0.80)
                    : theme.mutedTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

