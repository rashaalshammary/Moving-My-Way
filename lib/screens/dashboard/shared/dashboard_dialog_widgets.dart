part of '../../dashboard_screen.dart';

Color _categorySheetBackground(ThemeService theme) {
  if (theme.isPolishedPinkShojo) {
    // Same base surface as the Category Editor Sheet.
    return const Color(0xFFFFD6E4).withValues(alpha: 0.96);
  }

  return _themedDialogBackground(theme);
}

Color _categorySheetCardColor(ThemeService theme) {
  if (theme.isPolishedPinkShojo) {
    // Same readable input/card surface used by the editor fields.
    return Colors.white.withValues(alpha: 0.88);
  }

  return Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.22 : 0.84);
}

Color _categorySheetSelectedCardColor(ThemeService theme) {
  if (theme.isPolishedPinkShojo) {
    return theme.themeColor.withValues(alpha: 0.12);
  }

  return theme.themeColor.withValues(alpha: theme.glassEffectsEnabled ? 0.20 : 0.12);
}

Color _categorySheetBorder(ThemeService theme) {
  if (theme.isPolishedPinkShojo) {
    // Same cyan outline as Category Editor Sheet.
    return const Color(0xFF82E7E7);
  }

  return _glassBorder(theme, alpha: 0.36);
}

Color _categorySheetCardBorder(ThemeService theme) {
  if (theme.isPolishedPinkShojo) {
    return const Color(0xFF82E7E7);
  }

  return _glassBorder(theme, alpha: 0.36);
}

Color _categorySheetPrimaryText(ThemeService theme) {
  if (theme.isPolishedPinkShojo) {
    return theme.themeColor;
  }

  return _primaryText(theme);
}

Color _categorySheetTitleText(ThemeService theme) {
  if (theme.isPolishedPinkShojo) {
    return theme.themeColor;
  }

  return theme.textColor;
}

Color _categorySheetMutedText(ThemeService theme) {
  if (theme.isPolishedPinkShojo) {
    return const Color(0xFF00A7A1);
  }

  return _mutedText(theme);
}

class _StreakQuestCard extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String title;
  final String value;

  const _StreakQuestCard({
    required this.scale,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Container(
      padding: EdgeInsets.all(12 * s),
      decoration: BoxDecoration(
        color: _categorySheetCardColor(theme),
        borderRadius: BorderRadius.circular(22 * s),
        border: Border.all(color: _categorySheetCardBorder(theme)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: theme.themeColor, size: 22 * s),
          SizedBox(height: 8 * s),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _sans(
              context,
              size: 12.5 * s,
              color: _categorySheetMutedText(theme),
              weight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 3 * s),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _sans(
              context,
              size: 15 * s,
              color: _categorySheetPrimaryText(theme),
              weight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
class _SheetTopBar extends StatelessWidget {
  final double scale;
  final String title;
  final bool showClose;
  final VoidCallback onBack;
  final VoidCallback? onClose;

  const _SheetTopBar({
    required this.scale,
    required this.title,
    required this.showClose,
    required this.onBack,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Row(
      children: [
        _SheetIconButton(
          scale: s,
          icon: Icons.arrow_back_rounded,
          tooltip: 'Zurück',
          onTap: onBack,
        ),
        SizedBox(width: 10 * s),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _sans(context,
              size: 18 * s,
              color: _categorySheetPrimaryText(theme),
              weight: FontWeight.w900,
            ),
          ),
        ),
        if (showClose) ...[
          SizedBox(width: 10 * s),
          _SheetIconButton(
            scale: s,
            icon: Icons.close_rounded,
            tooltip: 'Schließen',
            onTap: onClose ?? onBack,
          ),
        ],
      ],
    );
  }
}

class _SheetIconButton extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _SheetIconButton({
    required this.scale,
    required this.icon,
    required this.tooltip,
    required this.onTap,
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
          width: 38 * s,
          height: 38 * s,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: theme.isNinetiesCaliAesthetic
                ? Colors.white.withValues(alpha: 0.92)
                : theme.isPolishedPinkShojo
                    ? Colors.white.withValues(alpha: 0.88)
                    : theme.themeColor.withValues(alpha: theme.glassEffectsEnabled ? 0.18 : 0.10),
            borderRadius: BorderRadius.circular(theme.isNinetiesCaliAesthetic ? 6 * s : 19 * s),
            border: Border.all(
              color: theme.isNinetiesCaliAesthetic
                  ? theme.borderColor
                  : theme.isPolishedPinkShojo
                      ? const Color(0xFF82E7E7)
                      : theme.themeColor.withValues(alpha: 0.35),
              width: theme.isNinetiesCaliAesthetic || theme.isPolishedPinkShojo ? 1.4 : 1.0,
            ),
          ),
          child: Icon(
            icon,
            size: 22 * s,
            color: theme.themeColor,
          ),
        ),
      ),
    );
  }
}

class _SheetSectionTitle extends StatelessWidget {
  final double scale;
  final String text;

  const _SheetSectionTitle({required this.scale, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: _sans(context,
        size: 16 * scale,
        color: _categorySheetPrimaryText(theme),
        weight: FontWeight.w900,
      ),
    );
  }
}

class _SmallMutedText extends StatelessWidget {
  final double scale;
  final String text;

  const _SmallMutedText({required this.scale, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Text(
      text,
      style: _sans(context,
        size: 14 * scale,
        color: _categorySheetMutedText(theme),
        weight: FontWeight.w700,
      ),
    );
  }
}

class _SelectableContentRow extends StatelessWidget {
  final double scale;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  const _SelectableContentRow({
    required this.scale,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(13 * s),
        decoration: BoxDecoration(
          color: selected
              ? _categorySheetSelectedCardColor(theme)
              : _categorySheetCardColor(theme),
          borderRadius: BorderRadius.circular(18 * s),
          border: Border.all(
            color: selected ? theme.themeColor : _categorySheetCardBorder(theme),
            width: selected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.check_circle_rounded : Icons.circle_outlined,
              color: selected ? theme.themeColor : _categorySheetMutedText(theme),
              size: 23 * s,
            ),
            SizedBox(width: 10 * s),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _sans(context,
                      size: 15 * s,
                      color: _categorySheetTitleText(theme),
                      weight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 3 * s),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _sans(context,
                      size: 12.5 * s,
                      color: _categorySheetMutedText(theme),
                      weight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
