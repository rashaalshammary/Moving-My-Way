part of '../../dashboard_screen.dart';

class _CategoryManageButton extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  const _CategoryManageButton({
    required this.scale,
    required this.icon,
    required this.tooltip,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          width: 36 * s,
          height: 36 * s,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: theme.isPolishedPinkShojo
                ? theme.themeColor.withValues(alpha: 0.10)
                : theme.themeColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(18 * s),
            border: Border.all(
              color: theme.themeColor.withValues(alpha: 0.26),
            ),
          ),
          child: Icon(icon, color: theme.themeColor, size: 20 * s),
        ),
      ),
    );
  }
}

class _CategoryPracticeResult extends StatelessWidget {
  final double scale;
  final PracticePlaylist practice;
  final VoidCallback onOpen;
  final VoidCallback onPlay;
  final VoidCallback? onRemove;
  final Widget? dragHandle;

  const _CategoryPracticeResult({
    required this.scale,
    required this.practice,
    required this.onOpen,
    required this.onPlay,
    this.onRemove,
    this.dragHandle,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Container(
      padding: EdgeInsets.all(12 * s),
      decoration: BoxDecoration(
        color: _categorySheetCardColor(theme),
        borderRadius: BorderRadius.circular(20 * s),
        border: Border.all(color: _categorySheetCardBorder(theme)),
      ),
      child: Row(
        children: [
          _Thumbnail(scale: s, practice: practice, size: 58),
          SizedBox(width: 12 * s),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onOpen,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    practice.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _sans(
                      context,
                      size: 16 * s,
                      color: _categorySheetTitleText(theme),
                      weight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 4 * s),
                  Text(
                    '${practice.clipCount} Clips • ${practice.totalDuration.inMinutes} min',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _sans(
                      context,
                      size: 13 * s,
                      color: _categorySheetMutedText(theme),
                      weight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (onRemove != null) ...[
            SizedBox(width: 8 * s),
            _CategoryManageButton(
              scale: s,
              icon: CupertinoIcons.minus,
              tooltip: 'Nur aus Kategorie entfernen',
              onTap: onRemove,
            ),
          ] else ...[
            SizedBox(width: 8 * s),
            _MiniAction(
              scale: s,
              icon: CupertinoIcons.play_fill,
              backgroundColor: theme.themeColor,
              iconColor: Colors.white,
              onTap: onPlay,
            ),
          ],
          if (dragHandle != null) ...[
            SizedBox(width: 8 * s),
            dragHandle!,
          ],
        ],
      ),
    );
  }
}

class _CategoryVideoResult extends StatelessWidget {
  final double scale;
  final VideoClip clip;
  final VoidCallback onOpen;
  final VoidCallback? onRemove;
  final Widget? dragHandle;

  const _CategoryVideoResult({
    required this.scale,
    required this.clip,
    required this.onOpen,
    this.onRemove,
    this.dragHandle,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onOpen,
      child: Container(
        padding: EdgeInsets.all(12 * s),
        decoration: BoxDecoration(
          color: _categorySheetCardColor(theme),
          borderRadius: BorderRadius.circular(20 * s),
          border: Border.all(color: _categorySheetCardBorder(theme)),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14 * s),
              child: Container(
                width: 58 * s,
                height: 58 * s,
                color: Colors.white.withValues(alpha: 0.24),
                child: clip.thumbnailAssetPath == null
                    ? Icon(CupertinoIcons.play_rectangle, color: theme.themeColor)
                    : Image.asset(
                        clip.thumbnailAssetPath!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Icon(
                          CupertinoIcons.play_rectangle,
                          color: theme.themeColor,
                        ),
                      ),
              ),
            ),
            SizedBox(width: 12 * s),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    clip.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _sans(
                      context,
                      size: 16 * s,
                      color: _categorySheetTitleText(theme),
                      weight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 4 * s),
                  Text(
                    '${clip.creatorName} • ${clip.duration.inSeconds}s',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _sans(
                      context,
                      size: 13 * s,
                      color: _categorySheetMutedText(theme),
                      weight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            if (onRemove != null) ...[
              SizedBox(width: 8 * s),
              _CategoryManageButton(
                scale: s,
                icon: CupertinoIcons.minus,
                tooltip: 'Nur aus Kategorie entfernen',
                onTap: onRemove,
              ),
            ] else
              Icon(Icons.chevron_right_rounded, color: theme.themeColor, size: 26 * s),
            if (dragHandle != null) ...[
              SizedBox(width: 8 * s),
              dragHandle!,
            ],
          ],
        ),
      ),
    );
  }
}
