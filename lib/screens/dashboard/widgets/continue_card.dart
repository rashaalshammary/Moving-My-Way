part of '../../dashboard_screen.dart';

class _ContinueCard extends StatelessWidget {
  final double scale;
  final PracticePlaylist practice;
  final VoidCallback onPlay;
  final VoidCallback onOpenDetails;

  const _ContinueCard({
    required this.scale,
    required this.practice,
    required this.onPlay,
    required this.onOpenDetails,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: _liquidSafeHeight(
          theme,
          s,
          134,
          textGrowth: 44,
          tallFontGrowth: 42,
        ),
      ),
      child: GlassCard(
        scale: s,
        radius: 28,
        padding: EdgeInsets.all(14 * s),
        color: _glassColor(theme),
        borderColor: _glassBorder(theme),
        onTap: onOpenDetails,
        child: Row(
          children: [
            _Thumbnail(scale: s, practice: practice, size: 84),
            SizedBox(width: 16 * s),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    practice.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _sans(context, size: 18.5 * s, color: _primaryText(theme), weight: FontWeight.w800),
                  ),
                  SizedBox(height: _liquidCompactGap(theme, s, 5)),
                  Text(
                    '${practice.totalDuration.inMinutes} Min • ${practice.clipCount} Übungen',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _sans(context, size: 13 * s, color: _mutedText(theme), weight: FontWeight.w500),
                  ),
                  SizedBox(height: _liquidCompactGap(theme, s, 15, minGap: 6)),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: LinearProgressIndicator(
                            value: 0.75,
                            minHeight: 6 * s,
                            backgroundColor: Colors.white.withValues(alpha: 0.36),
                            valueColor: AlwaysStoppedAnimation<Color>(theme.themeColor.withValues(alpha: 0.82)),
                          ),
                        ),
                      ),
                      SizedBox(width: 10 * s),
                      Text('75%', style: _sans(context, size: 13 * s, color: _mutedText(theme), weight: FontWeight.w700)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 12 * s),
            _CircleAction(scale: s, icon: CupertinoIcons.play_fill, onTap: onPlay),
          ],
        ),
      ),
    );
  }
}

