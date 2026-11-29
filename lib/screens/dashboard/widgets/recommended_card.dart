part of '../../dashboard_screen.dart';

class _RecommendedCard extends StatelessWidget {
  final double scale;
  final PracticePlaylist practice;
  final VoidCallback onStart;
  final VoidCallback onOpenDetails;

  const _RecommendedCard({
    required this.scale,
    required this.practice,
    required this.onStart,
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
          142,
          textGrowth: 46,
          tallFontGrowth: 46,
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
            _Thumbnail(scale: s, practice: practice, size: 88),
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
                    style: _sans(context, size: 17 * s, color: _primaryText(theme), weight: FontWeight.w800),
                  ),
                  SizedBox(height: _liquidCompactGap(theme, s, 6)),
                  Text(
                    '${practice.totalDuration.inMinutes} Min • ${practice.clipCount} Übungen',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _sans(context, size: 12.5 * s, color: _mutedText(theme), weight: FontWeight.w500),
                  ),
                  SizedBox(height: _liquidCompactGap(theme, s, 12, minGap: 5)),
                  GestureDetector(
                    onTap: onStart,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 20 * s, vertical: 9 * s),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.88),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text('Starten', style: _sans(context, size: 12.5 * s, color: theme.themeColor, weight: FontWeight.w800)),
                    ),
                  ),
                ],
              ),
            ),
            Icon(CupertinoIcons.bookmark, color: _primaryText(theme), size: 26 * s),
          ],
        ),
      ),
    );
  }
}
