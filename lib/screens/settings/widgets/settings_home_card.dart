part of '../settings_home_screen.dart';

class _ModeSurface extends StatelessWidget {
  final double scale;
  final String title;
  final String subtitle;
  final Widget child;

  const _ModeSurface({
    required this.scale,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Container(
      padding: EdgeInsets.all(18 * s),
      decoration: BoxDecoration(
        color: theme.glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.18)
            : theme.cardColor.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(theme.isNinetiesCaliAesthetic ? 0 : 28 * s),
        border: Border.all(
          color: theme.glassEffectsEnabled
              ? Colors.white.withValues(alpha: 0.35)
              : theme.borderColor,
          width: theme.isNinetiesCaliAesthetic ? 2 : 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppText.font(
              theme.headingFontStyle,
              size: 24 * s,
              weight: FontWeight.w900,
              color: theme.glassEffectsEnabled ? Colors.white : theme.textColor,
            ),
          ),
          SizedBox(height: 8 * s),
          Text(
            subtitle,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: AppText.font(
              theme.bodyFontStyle,
              size: 14.5 * s,
              weight: FontWeight.w700,
              height: 1.28,
              color: theme.glassEffectsEnabled
                  ? Colors.white.withValues(alpha: 0.84)
                  : theme.mutedTextColor,
            ),
          ),
          SizedBox(height: 16 * s),
          child,
        ],
      ),
    );
  }
}

class _UiModeButton extends StatelessWidget {
  final double scale;
  final String label;
  final bool selected;
  final bool fullWidth;
  final VoidCallback onTap;

  const _UiModeButton({
    required this.scale,
    required this.label,
    required this.selected,
    required this.onTap,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: fullWidth ? double.infinity : null,
        constraints: BoxConstraints(minHeight: 54 * s),
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 12 * s, vertical: 10 * s),
        decoration: BoxDecoration(
          color: selected
              ? theme.themeColor
              : theme.glassEffectsEnabled
                  ? Colors.white.withValues(alpha: 0.17)
                  : theme.softSurfaceColor.withValues(alpha: 0.74),
          borderRadius: BorderRadius.circular(theme.isNinetiesCaliAesthetic ? 4 * s : 24 * s),
          border: Border.all(
            color: selected
                ? theme.themeColor
                : theme.glassEffectsEnabled
                    ? Colors.white.withValues(alpha: 0.38)
                    : theme.borderColor,
            width: theme.isNinetiesCaliAesthetic ? 2 : 1.2,
          ),
        ),
        child: Text(
          label,
          maxLines: 2,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 14.5 * s,
            weight: FontWeight.w900,
            color: selected
                ? Colors.white
                : theme.glassEffectsEnabled
                    ? Colors.white
                    : theme.textColor,
          ),
        ),
      ),
    );
  }
}

class _LockedHint extends StatelessWidget {
  final double scale;
  final String text;

  const _LockedHint({required this.scale, required this.text});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.lock_rounded, color: theme.themeColor, size: 16 * s),
        SizedBox(width: 8 * s),
        Expanded(
          child: Text(
            text,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: AppText.font(
              theme.bodyFontStyle,
              size: 12.5 * s,
              weight: FontWeight.w800,
              color: theme.glassEffectsEnabled
                  ? Colors.white.withValues(alpha: 0.78)
                  : theme.mutedTextColor,
              height: 1.25,
            ),
          ),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool locked;

  const _SettingsTile({
    required this.scale,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.locked = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final enabled = onTap != null;

    return Opacity(
      opacity: enabled ? 1 : 0.62,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(16 * s),
          decoration: BoxDecoration(
            color: theme.glassEffectsEnabled
                ? Colors.white.withValues(alpha: 0.16)
                : theme.cardColor.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(theme.isNinetiesCaliAesthetic ? 4 * s : 26 * s),
            border: Border.all(
              color: theme.glassEffectsEnabled
                  ? Colors.white.withValues(alpha: 0.32)
                  : theme.borderColor,
              width: theme.isNinetiesCaliAesthetic ? 2 : 1.1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 52 * s,
                height: 52 * s,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: theme.themeColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(theme.isNinetiesCaliAesthetic ? 4 * s : 18 * s),
                  border: Border.all(color: theme.themeColor.withValues(alpha: 0.35)),
                ),
                child: Icon(
                  locked ? Icons.lock_rounded : icon,
                  color: theme.themeColor,
                  size: 25 * s,
                ),
              ),
              SizedBox(width: 16 * s),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.font(
                        theme.headingFontStyle,
                        size: 20 * s,
                        weight: FontWeight.w900,
                        color: theme.glassEffectsEnabled
                            ? Colors.white
                            : theme.textColor,
                      ),
                    ),
                    SizedBox(height: 4 * s),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.font(
                        theme.bodyFontStyle,
                        size: 14.5 * s,
                        weight: FontWeight.w700,
                        color: theme.glassEffectsEnabled
                            ? Colors.white.withValues(alpha: 0.78)
                            : theme.mutedTextColor,
                        height: 1.22,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10 * s),
              Icon(
                enabled ? Icons.chevron_right_rounded : Icons.lock_rounded,
                color: theme.themeColor,
                size: 30 * s,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
