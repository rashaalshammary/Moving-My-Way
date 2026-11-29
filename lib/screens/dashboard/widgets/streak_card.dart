part of '../../dashboard_screen.dart';

class _StreakCard extends StatefulWidget {
  final double scale;

  const _StreakCard({required this.scale});

  @override
  State<_StreakCard> createState() => _StreakCardState();
}

class _StreakCardState extends State<_StreakCard> {
  static const int _activeDays = 12;
  static const int _xp = 820;
  static const int _nextLevelXp = 1000;
  static const int _weeklyGoal = 14;

  bool _rewardClaimed = false;

  double get scale => widget.scale;
  double get _progress => (_xp / _nextLevelXp).clamp(0.0, 1.0).toDouble();
  double get _weeklyProgress => (_activeDays / _weeklyGoal).clamp(0.0, 1.0).toDouble();

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: _liquidSafeHeight(
          theme,
          s,
          156,
          textGrowth: 40,
          tallFontGrowth: 46,
        ),
      ),
      child: GlassCard(
        scale: s,
        radius: 30,
        padding: EdgeInsets.fromLTRB(16 * s, 14 * s, 16 * s, 14 * s),
        color: _glassColor(theme, alpha: theme.isNinetiesCaliAesthetic ? 0.22 : 0.24),
        borderColor: _glassBorder(theme, alpha: 0.38),
        onTap: () => _showStreakCelebration(context),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 74 * s,
                  height: 74 * s,
                  child: CircularProgressIndicator(
                    value: _weeklyProgress,
                    strokeWidth: 5.5 * s,
                    backgroundColor: Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.24 : 0.42),
                    valueColor: AlwaysStoppedAnimation<Color>(theme.themeColor),
                  ),
                ),
                _DimensionalFireIcon(scale: s, size: 58),
              ],
            ),
            SizedBox(width: 16 * s),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Daily Streak',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: _sans(
                            context,
                            size: 14 * s,
                            color: _mutedText(theme),
                            weight: FontWeight.w800,
                          ),
                        ),
                      ),
                      _StreakLevelPill(scale: s, level: 4),
                    ],
                  ),
                  SizedBox(height: _liquidCompactGap(theme, s, 5, minGap: 2)),
                  Text(
                    '12 Tage Flow',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _sans(
                      context,
                      size: 22 * s,
                      color: _primaryText(theme),
                      weight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: _liquidCompactGap(theme, s, 8, minGap: 4)),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: _progress,
                      minHeight: 7 * s,
                      backgroundColor: Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.28 : 0.42),
                      valueColor: AlwaysStoppedAnimation<Color>(theme.themeColor.withValues(alpha: 0.92)),
                    ),
                  ),
                  SizedBox(height: _liquidCompactGap(theme, s, 7, minGap: 3)),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '$_xp / $_nextLevelXp XP bis Level 5',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: _sans(
                            context,
                            size: 12.5 * s,
                            color: _mutedText(theme),
                            weight: FontWeight.w800,
                          ),
                        ),
                      ),
                      SizedBox(width: 8 * s),
                      Icon(
                        _rewardClaimed ? CupertinoIcons.check_mark_circled_solid : CupertinoIcons.gift_fill,
                        color: theme.themeColor,
                        size: 17 * s,
                      ),
                    ],
                  ),
                  SizedBox(height: _liquidCompactGap(theme, s, 8, minGap: 4)),
                  _MiniQuestDots(scale: s, completed: 5, total: 7),
                ],
              ),
            ),
            SizedBox(width: 10 * s),
            Icon(
              CupertinoIcons.chevron_right,
              color: _primaryText(theme),
              size: 22 * s,
            ),
          ],
        ),
      ),
    );
  }

  void _showStreakCelebration(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Streak',
      barrierColor: Colors.black.withValues(alpha: 0.45),
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (dialogContext, _, _) {
        return SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16 * s),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: theme.isNinetiesCaliAesthetic
                      ? 760 * s
                      : 620 * s,
                  maxHeight:
                      MediaQuery.of(dialogContext).size.height * 0.72,
                ),
                child: GlassCard(
                  scale: s,
                  radius: 34,
                  padding: EdgeInsets.fromLTRB(
                    20 * s,
                    20 * s,
                    20 * s,
                    22 * s,
                  ),
                  color: theme.glassEffectsEnabled
                      ? Colors.white.withValues(alpha: 0.24)
                      : theme.solidCardColor,
                  borderColor: theme.glassEffectsEnabled
                      ? Colors.white.withValues(alpha: 0.38)
                      : theme.borderColor,
                  ninetiesCaliTitle: 'Daily Streak',
                  ninetiesCaliOnClose: () {
                    if (Navigator.of(dialogContext).canPop()) {
                      Navigator.of(dialogContext).pop();
                    }
                  },
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 104 * s,
                                height: 104 * s,
                                child: CircularProgressIndicator(
                                  value: _weeklyProgress,
                                  strokeWidth: 7 * s,
                                  backgroundColor:
                                      Colors.white.withValues(
                                    alpha: theme.glassEffectsEnabled
                                        ? 0.24
                                        : 0.40,
                                  ),
                                  valueColor:
                                      AlwaysStoppedAnimation<Color>(
                                    theme.themeColor,
                                  ),
                                ),
                              ),
                              _DimensionalFireIcon(
                                scale: s,
                                size: 80,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 18 * s),

                        Center(
                          child: Text(
                            '12 Tage Flow 🔥',
                            textAlign: TextAlign.center,
                            style: _sans(
                              context,
                              size: 25 * s,
                              color: _primaryText(theme),
                              weight: FontWeight.w900,
                            ),
                          ),
                        ),

                        SizedBox(height: 8 * s),

                        Center(
                          child: Text(
                            _rewardClaimed
                                ? 'Reward ist eingesammelt. Morgen wartet der nächste Glow-Punkt.'
                                : 'Du bist kurz vor Level 5. Sammle deinen heutigen Glow-Bonus ein.',
                            textAlign: TextAlign.center,
                            style: _sans(
                              context,
                              size: 15 * s,
                              color: _mutedText(theme),
                              weight: FontWeight.w700,
                              height: 1.30,
                            ),
                          ),
                        ),

                        SizedBox(height: 20 * s),

                        _StreakXpPanel(
                          scale: s,
                          xp: _xp,
                          nextLevelXp: _nextLevelXp,
                          progress: _progress,
                        ),

                        SizedBox(height: 16 * s),

                        _StreakQuestGrid(
                          scale: s,
                          rewardClaimed: _rewardClaimed,
                        ),

                        SizedBox(height: 18 * s),

                        _MilestoneRow(
                          scale: s,
                          activeDays: _activeDays,
                        ),

                        SizedBox(height: 22 * s),

                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            if (!_rewardClaimed) {
                              setState(() {
                                _rewardClaimed = true;
                              });
                            }

                            Navigator.of(dialogContext).pop();
                          },
                          child: Container(
                            height: 52 * s,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: theme.themeColor,
                              borderRadius:
                                  BorderRadius.circular(26 * s),
                              boxShadow: [
                                BoxShadow(
                                  color: theme.themeColor
                                      .withValues(alpha: 0.26),
                                  blurRadius: 20 * s,
                                  offset: Offset(0, 10 * s),
                                ),
                              ],
                            ),
                            child: Text(
                              _rewardClaimed
                                  ? 'Weiter glühen'
                                  : '+180 XP einsammeln',
                              style: _sans(
                                context,
                                size: 15 * s,
                                color: Colors.white,
                                weight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}