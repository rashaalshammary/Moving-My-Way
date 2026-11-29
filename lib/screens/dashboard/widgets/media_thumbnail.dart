part of '../../dashboard_screen.dart';

class _SmallDimensionalAddIcon extends StatelessWidget {
  final double scale;

  const _SmallDimensionalAddIcon({required this.scale});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Container(
      width: 28 * s,
      height: 28 * s,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: const Alignment(-0.35, -0.45),
          radius: 1.0,
          colors: [
            Colors.white.withValues(alpha: 0.82),
            theme.colors.pale.withValues(alpha: 0.82),
            theme.themeColor.withValues(alpha: 0.86),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: theme.themeColor.withValues(alpha: 0.24),
            blurRadius: 10 * s,
            offset: Offset(0, 4 * s),
          ),
        ],
      ),
      child: Icon(
        CupertinoIcons.add,
        color: Colors.white,
        size: 18 * s,
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  final double scale;
  final PracticePlaylist practice;
  final double size;

  const _Thumbnail({required this.scale, required this.practice, required this.size});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final path = practice.thumbnailAssetPath ??
        (practice.clips.isNotEmpty ? practice.clips.first.thumbnailAssetPath : null);

    return ClipRRect(
      borderRadius: BorderRadius.circular(16 * s),
      child: Container(
        width: size * s,
        height: size * s,
        color: Colors.white.withValues(alpha: 0.24),
        child: path == null
            ? Icon(CupertinoIcons.play_rectangle, color: _primaryText(theme), size: 30 * s)
            : Image.asset(
                path,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Icon(CupertinoIcons.play_rectangle, color: _primaryText(theme), size: 30 * s),
              ),
      ),
    );
  }
}

class _DimensionalFireIcon extends StatelessWidget {
  final double scale;
  final double size;

  const _DimensionalFireIcon({required this.scale, this.size = 54});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    if (theme.isNinetiesCaliAesthetic) {
      return NinetiesCaliRetroIcon(
        kind: NinetiesCaliIconKind.flame,
        size: size * s,
      );
    }

    return Container(
      width: size * s,
      height: size * s,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: const Alignment(-0.35, -0.45),
          radius: 1.05,
          colors: [
            Colors.white.withValues(alpha: 0.88),
            theme.colors.pale.withValues(alpha: 0.94),
            theme.themeColor.withValues(alpha: 0.70),
          ],
          stops: const [0.0, 0.48, 1.0],
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.48 : 0.22),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.themeColor.withValues(alpha: 0.26),
            blurRadius: 18 * s,
            offset: Offset(0, 8 * s),
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.32),
            blurRadius: 10 * s,
            offset: Offset(-3 * s, -3 * s),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 9 * s,
            left: 13 * s,
            child: Container(
              width: 15 * s,
              height: 15 * s,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.36),
              ),
            ),
          ),
          Icon(
            CupertinoIcons.flame_fill,
            color: Colors.white,
            size: (size * 0.52) * s,
            shadows: [
              Shadow(
                color: theme.themeColor.withValues(alpha: 0.44),
                blurRadius: 10 * s,
                offset: Offset(0, 3 * s),
              ),
            ],
          ),
          Icon(
            CupertinoIcons.flame,
            color: theme.themeColor.withValues(alpha: 0.94),
            size: (size * 0.52) * s,
          ),
        ],
      ),
    );
  }
}

class _MilestoneRow extends StatelessWidget {
  final double scale;
  final int activeDays;

  const _MilestoneRow({required this.scale, required this.activeDays});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final milestones = const [3, 7, 14, 30];

    return Row(
      children: milestones.map((day) {
        final unlocked = activeDays >= day;

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: day == milestones.last ? 0 : 8 * s),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 12 * s),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20 * s),
                color: unlocked
                    ? theme.themeColor.withValues(alpha: theme.glassEffectsEnabled ? 0.28 : 0.12)
                    : Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.12 : 0.04),
                border: Border.all(
                  color: unlocked
                      ? theme.themeColor.withValues(alpha: 0.54)
                      : _glassBorder(theme, alpha: 0.24),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    unlocked ? CupertinoIcons.sparkles : CupertinoIcons.circle,
                    color: unlocked ? theme.themeColor : _mutedText(theme),
                    size: 18 * s,
                  ),
                  SizedBox(height: _liquidCompactGap(theme, s, 5)),
                  Text(
                    '$day T',
                    style: _sans(context,
                      size: 12 * s,
                      color: unlocked ? _primaryText(theme) : _mutedText(theme),
                      weight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
