part of '../../dashboard_screen.dart';

class _EmptyState extends StatelessWidget {
  final double scale;
  final VoidCallback onCreatePractice;

  const _EmptyState({required this.scale, required this.onCreatePractice});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 28,
      padding: EdgeInsets.all(20 * s),
      color: _glassColor(theme),
      borderColor: _glassBorder(theme),
      child: Column(
        children: [
          Text('Noch keine ${theme.practicePlural} erstellt.', textAlign: TextAlign.center, style: _sans(context, size: 15 * s, color: _primaryText(theme), weight: FontWeight.w700)),
          SizedBox(height: 14 * s),
          _CreatePracticeButton(scale: s, onTap: onCreatePractice),
        ],
      ),
    );
  }
}

class _CreatePracticeButton extends StatelessWidget {
  final double scale;
  final VoidCallback onTap;

  const _CreatePracticeButton({required this.scale, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 28,
      height: 58 * s,
      padding: EdgeInsets.zero,
      color: theme.glassEffectsEnabled
          ? Colors.white.withValues(alpha: 0.18)
          : theme.surfaceColor,
      borderColor: theme.glassEffectsEnabled
          ? Colors.white.withValues(alpha: 0.42)
          : theme.borderColor,
      onTap: onTap,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SmallDimensionalAddIcon(scale: s),
            SizedBox(width: 10 * s),
            Flexible(
              child: Text(
                'Neue ${theme.practiceSingular} erstellen',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _sans(context,
                  size: 14 * s,
                  color: theme.glassEffectsEnabled ? Colors.white : theme.themeColor,
                  weight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
