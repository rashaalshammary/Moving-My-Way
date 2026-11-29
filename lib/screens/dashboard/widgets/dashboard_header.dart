part of '../../dashboard_screen.dart';

class _Header extends StatelessWidget {
  final double scale;

  const _Header({required this.scale});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                theme.hasUserDisplayName ? 'Guten Morgen,' : 'Guten Morgen 💞',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _serif(context, size: 38 * s, color: _photoText(theme), weight: FontWeight.w700),
              ),
              if (theme.hasUserDisplayName) ...[
                SizedBox(height: 2 * s),
                Text(
                  '${theme.greetingName} 💞',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: _serif(context, size: 38 * s, color: _photoText(theme), weight: FontWeight.w700),
                ),
              ],
              SizedBox(height: 10 * s),
              Text(
                'Zeit für dich. Atme, bewege, fühle.',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: _sans(context, size: 24 * s, color: _photoMutedText(theme), weight: FontWeight.w700),
              ),
            ],
          ),
        ),
        SizedBox(width: 14 * s),
        SizedBox(
          width: 54 * s,
          height: 54 * s,
          child: GlassCard(
            scale: s,
            radius: 27,
            padding: EdgeInsets.zero,
            color: _glassColor(theme, alpha: 0.20),
            borderColor: _glassBorder(theme, alpha: 0.24),
            child: Center(
              child: Icon(
                CupertinoIcons.bell,
                size: 21 * s,
                color: theme.themeColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

