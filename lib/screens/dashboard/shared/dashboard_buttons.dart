part of '../../dashboard_screen.dart';

class _SheetButton extends StatelessWidget {
  final double scale;
  final String label;
  final bool filled;
  final VoidCallback onTap;

  const _SheetButton({
    required this.scale,
    required this.label,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 48 * scale,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: filled ? theme.themeColor : Colors.white.withValues(alpha: 0.78),
          borderRadius: BorderRadius.circular(24 * scale),
          border: Border.all(color: filled ? theme.themeColor : theme.borderColor.withValues(alpha: 0.45)),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: _sans(context,
            size: 14 * scale,
            color: filled ? Colors.white : theme.textColor,
            weight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
class _CircleAction extends StatelessWidget {
  final double scale;
  final IconData icon;
  final VoidCallback onTap;

  const _CircleAction({required this.scale, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    if (theme.isNinetiesCaliAesthetic && icon == CupertinoIcons.play_fill) {
      return NinetiesCaliRetroIcon(
        kind: NinetiesCaliIconKind.play,
        size: 58 * s,
        onTap: onTap,
      );
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 58 * s,
        height: 58 * s,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            center: const Alignment(-0.36, -0.42),
            radius: 1.05,
            colors: [
              Colors.white.withValues(alpha: 0.62),
              theme.colors.secondary.withValues(alpha: 0.78),
              theme.themeColor,
            ],
            stops: const [0.0, 0.42, 1.0],
          ),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.36),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: theme.themeColor.withValues(alpha: 0.34),
              blurRadius: 18 * s,
              offset: Offset(0, 8 * s),
            ),
            BoxShadow(
              color: Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.24 : 0.08),
              blurRadius: 9 * s,
              offset: Offset(-3 * s, -3 * s),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 27 * s,
          shadows: [
            Shadow(
              color: Colors.black.withValues(alpha: 0.14),
              blurRadius: 6 * s,
              offset: Offset(0, 2 * s),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniAction extends StatelessWidget {
  final double scale;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final VoidCallback onTap;

  const _MiniAction({
    required this.scale,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    if (theme.isNinetiesCaliAesthetic) {
      if (icon == CupertinoIcons.play_fill) {
        return NinetiesCaliRetroIcon(
          kind: NinetiesCaliIconKind.play,
          size: 48 * s,
          compact: true,
          onTap: onTap,
        );
      }

      if (icon == CupertinoIcons.trash) {
        return NinetiesCaliRetroIcon(
          kind: NinetiesCaliIconKind.delete,
          size: 48 * s,
          compact: true,
          onTap: onTap,
        );
      }
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 48 * s,
        height: 48 * s,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            center: const Alignment(-0.34, -0.42),
            radius: 1.05,
            colors: [
              Colors.white.withValues(alpha: 0.66),
              Color.lerp(backgroundColor, Colors.white, 0.10)!,
              backgroundColor,
            ],
            stops: const [0.0, 0.44, 1.0],
          ),
          border: Border.all(
            color: Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.42 : 0.24),
            width: 1.15,
          ),
          boxShadow: [
            BoxShadow(
              color: backgroundColor.withValues(alpha: 0.30),
              blurRadius: 14 * s,
              offset: Offset(0, 7 * s),
            ),
            BoxShadow(
              color: Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.20 : 0.08),
              blurRadius: 8 * s,
              offset: Offset(-2 * s, -2 * s),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: iconColor,
          size: 22 * s,
          shadows: [
            Shadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 5 * s,
              offset: Offset(0, 2 * s),
            ),
          ],
        ),
      ),
    );
  }
}
