part of '../../dashboard_screen.dart';

class _NinetiesCaliSection extends StatelessWidget {
  final String title;
  final double scale;
  final Widget child;

  const _NinetiesCaliSection({
    required this.title,
    required this.scale,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    if (!theme.isNinetiesCaliAesthetic) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionTitle(text: title, scale: s),
          SizedBox(height: 10 * s),
          child,
        ],
      );
    }

    return NinetiesCaliWindow(
      title: title,
      icon: Icons.favorite_rounded,
      padding: EdgeInsets.all(12 * s),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  final double scale;

  const _SectionTitle({required this.text, required this.scale});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Text(
      text,
      style: _sans(context,
        size: 17 * s,
        color: _photoText(theme),
        weight: FontWeight.w800,
      ),
    );
  }
}

