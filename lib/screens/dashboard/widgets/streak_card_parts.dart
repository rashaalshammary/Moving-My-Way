part of '../../dashboard_screen.dart';

class _StreakLevelPill extends StatelessWidget {
  final double scale;
  final int level;

  const _StreakLevelPill({required this.scale, required this.level});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9 * s, vertical: 5 * s),
      decoration: BoxDecoration(
        color: theme.themeColor.withValues(alpha: theme.glassEffectsEnabled ? 0.28 : 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: theme.themeColor.withValues(alpha: 0.46)),
      ),
      child: Text(
        'LVL $level',
        maxLines: 1,
        style: _sans(
          context,
          size: 10.5 * s,
          color: _primaryText(theme),
          weight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _MiniQuestDots extends StatelessWidget {
  final double scale;
  final int completed;
  final int total;

  const _MiniQuestDots({
    required this.scale,
    required this.completed,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Row(
      children: List.generate(total, (index) {
        final done = index < completed;
        return Expanded(
          child: Container(
            height: 6 * s,
            margin: EdgeInsets.only(right: index == total - 1 ? 0 : 5 * s),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(99),
              color: done
                  ? theme.themeColor.withValues(alpha: 0.92)
                  : Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.26 : 0.42),
            ),
          ),
        );
      }),
    );
  }
}

class _StreakXpPanel extends StatelessWidget {
  final double scale;
  final int xp;
  final int nextLevelXp;
  final double progress;

  const _StreakXpPanel({
    required this.scale,
    required this.xp,
    required this.nextLevelXp,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14 * s),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.16 : 0.72),
        borderRadius: BorderRadius.circular(24 * s),
        border: Border.all(color: _glassBorder(theme, alpha: 0.30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(CupertinoIcons.bolt_fill, color: theme.themeColor, size: 20 * s),
              SizedBox(width: 8 * s),
              Expanded(
                child: Text(
                  'Level-Fortschritt',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: _sans(
                    context,
                    size: 15 * s,
                    color: _primaryText(theme),
                    weight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                '$xp XP',
                style: _sans(
                  context,
                  size: 13 * s,
                  color: theme.themeColor,
                  weight: FontWeight.w900,
                ),
              ),
            ],
          ),
          SizedBox(height: 10 * s),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 9 * s,
              backgroundColor: Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.26 : 0.48),
              valueColor: AlwaysStoppedAnimation<Color>(theme.themeColor.withValues(alpha: 0.94)),
            ),
          ),
          SizedBox(height: 8 * s),
          Text(
            '${nextLevelXp - xp} XP bis zur nächsten Belohnung',
            style: _sans(
              context,
              size: 12.5 * s,
              color: _mutedText(theme),
              weight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _StreakQuestGrid extends StatelessWidget {
  final double scale;
  final bool rewardClaimed;

  const _StreakQuestGrid({
    required this.scale,
    required this.rewardClaimed,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Row(
      children: [
        Expanded(
          child: _StreakQuestCard(
            scale: s,
            icon: CupertinoIcons.check_mark_circled_solid,
            title: 'Heute erledigt',
            value: '1 / 1',
          ),
        ),
        SizedBox(width: 10 * s),
        Expanded(
          child: _StreakQuestCard(
            scale: s,
            icon: rewardClaimed ? CupertinoIcons.gift_fill : CupertinoIcons.gift,
            title: 'Tagesbonus',
            value: rewardClaimed ? 'Claimed' : '+180 XP',
          ),
        ),
      ],
    );
  }
}
