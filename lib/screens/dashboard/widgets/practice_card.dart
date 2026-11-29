part of '../../dashboard_screen.dart';

class _PracticeCard extends StatelessWidget {
  final int index;
  final double scale;
  final PracticePlaylist practice;
  final VoidCallback onDelete;
  final VoidCallback onOpenDetails;
  final VoidCallback onPlay;

  const _PracticeCard({
    required this.index,
    required this.scale,
    required this.practice,
    required this.onDelete,
    required this.onOpenDetails,
    required this.onPlay,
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
          108,
          textGrowth: 38,
          tallFontGrowth: 38,
        ),
      ),
      child: GlassCard(
        scale: s,
        radius: 28,
        padding: EdgeInsets.fromLTRB(16 * s, 12 * s, 12 * s, 12 * s),
        color: _glassColor(theme, alpha: 0.20),
        borderColor: _glassBorder(theme, alpha: 0.32),
        child: Row(
          children: [
            ReorderableDragStartListener(
              index: index,
              child: Icon(CupertinoIcons.line_horizontal_3, color: _mutedText(theme), size: 22 * s),
            ),
            SizedBox(width: 12 * s),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onOpenDetails,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(practice.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: _sans(context, size: 15.5 * s, color: _primaryText(theme), weight: FontWeight.w800)),
                    SizedBox(height: _liquidCompactGap(theme, s, 5)),
                    Text('${practice.clipCount} Übungen • ${practice.totalDuration.inMinutes} min', maxLines: 1, overflow: TextOverflow.ellipsis, style: _sans(context, size: 12.5 * s, color: _mutedText(theme), weight: FontWeight.w500)),
                  ],
                ),
              ),
            ),
            _MiniAction(
              scale: s,
              icon: CupertinoIcons.trash,
              backgroundColor: _themedSoftActionColor(theme),
              iconColor: _themedSoftActionIconColor(theme),
              onTap: () => _confirmDelete(context),
            ),
            SizedBox(width: 8 * s),
            _MiniAction(scale: s, icon: CupertinoIcons.play_fill, backgroundColor: theme.themeColor, iconColor: Colors.white, onTap: onPlay),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    final theme = ThemeScope.of(context);

    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: _themedDialogBackground(theme),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(
            color: theme.glassEffectsEnabled
                ? Colors.white.withValues(alpha: 0.34)
                : theme.borderColor,
          ),
        ),
        title: Text(
          '${theme.practiceSingular} löschen?',
          style: _sans(context,
            size: 20,
            color: _themedDialogTextColor(theme),
            weight: FontWeight.w900,
          ),
        ),
        content: Text(
          practice.title,
          style: _sans(context,
            size: 16,
            color: theme.glassEffectsEnabled
                ? theme.themeColor.withValues(alpha: 0.86)
                : theme.textColor,
            weight: FontWeight.w600,
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: theme.themeColor,
              textStyle: _sans(context,
                size: 15,
                color: theme.themeColor,
                weight: FontWeight.w800,
              ),
            ),
            onPressed: () => Navigator.pop(context),
            child: const Text('Abbrechen'),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: theme.themeColor,
              textStyle: _sans(context,
                size: 15,
                color: theme.themeColor,
                weight: FontWeight.w800,
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
              onDelete();
            },
            child: const Text('Löschen'),
          ),
        ],
      ),
    );
  }
}
