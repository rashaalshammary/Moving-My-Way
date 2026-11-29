part of '../../dashboard_screen.dart';

class _CategoryRow extends StatelessWidget {
  final double scale;
  final List<PracticePlaylist> practices;
  final List<VideoClip> videos;
  final List<_PersonalPracticeCategory> personalCategories;
  final Set<String> hiddenBuiltInCategoryIds;
  final VoidCallback onCreateCategory;
  final ValueChanged<_PracticeCategoryBase> onOpenCategory;

  const _CategoryRow({
    required this.scale,
    required this.practices,
    required this.videos,
    required this.personalCategories,
    required this.hiddenBuiltInCategoryIds,
    required this.onCreateCategory,
    required this.onOpenCategory,
  });

  static final List<_BuiltInPracticeCategory> _builtIns = [
    _BuiltInPracticeCategory(
      id: 'builtin:yoga',
      title: 'Yoga',
      icon: Icons.self_improvement_rounded,
      videoMatcher: (clip) {
        final regions = clip.bodyRegions.map((region) => region.name).toSet();
        return regions.contains('spine') ||
            regions.contains('hips') ||
            regions.contains('wholeBody') ||
            clip.videoType.name == 'followAlong';
      },
    ),
    _BuiltInPracticeCategory(
      id: 'builtin:meditation',
      title: 'Meditation',
      icon: Icons.spa_outlined,
      videoMatcher: (clip) {
        return clip.rythm.name == 'holding' ||
            clip.description.toLowerCase().contains('breath') ||
            clip.title.toLowerCase().contains('breath');
      },
    ),
    _BuiltInPracticeCategory(
      id: 'builtin:strength',
      title: 'Strength',
      icon: Icons.fitness_center_rounded,
      videoMatcher: (clip) {
        final regions = clip.bodyRegions.map((region) => region.name).toSet();
        return regions.contains('arms') ||
            regions.contains('upperThighs') ||
            regions.contains('knees') ||
            clip.title.toLowerCase().contains('core') ||
            clip.title.toLowerCase().contains('warrior');
      },
    ),
    _BuiltInPracticeCategory(
      id: 'builtin:relax',
      title: 'Relax',
      icon: CupertinoIcons.moon_stars,
      videoMatcher: (clip) {
        final text = '${clip.title} ${clip.description}'.toLowerCase();
        return clip.rythm.name == 'holding' ||
            text.contains('calm') ||
            text.contains('relax') ||
            text.contains('soft');
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final personalById = {
      for (final category in personalCategories) category.id: category,
    };
    final builtInCategories = _builtIns
        .where((category) => !hiddenBuiltInCategoryIds.contains(category.id))
        .map<_PracticeCategoryBase>((category) => personalById[category.id] ?? category)
        .toList();
    final customCategories = personalCategories
        .where((category) => !category.id.startsWith('builtin:'))
        .toList();
    final allCategories = <_PracticeCategoryBase>[
      ...builtInCategories,
      ...customCategories,
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          ...allCategories.map((category) {
            final count = category.resolvePractices(practices).length +
                category.resolveVideos(videos).length;

            return Padding(
              padding: EdgeInsets.only(right: 14 * s),
              child: _CategoryTile(
                scale: s,
                icon: category.icon,
                label: category.title,
                count: count,
                personal: category.isPersonal,
                onTap: () => onOpenCategory(category),
              ),
            );
          }),
          _AddCategoryTile(
            scale: s,
            onTap: onCreateCategory,
          ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String label;
  final int count;
  final bool personal;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.scale,
    required this.icon,
    required this.label,
    required this.count,
    required this.personal,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return SizedBox(
      width: 112 * s,
      height: _liquidSafeHeight(theme, s, 124, textGrowth: 26, tallFontGrowth: 28),
      child: GlassCard(
        scale: s,
        radius: 26,
        padding: EdgeInsets.symmetric(horizontal: 10 * s, vertical: 10 * s),
        color: _glassColor(theme, alpha: 0.18),
        borderColor: personal
            ? theme.themeColor.withValues(alpha: theme.glassEffectsEnabled ? 0.58 : 0.78)
            : _glassBorder(theme, alpha: 0.30),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _CategoryIconBadge(scale: s, icon: icon, personal: personal),
            SizedBox(height: 8 * s),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _sans(context,
                size: 12.5 * s,
                color: _primaryText(theme),
                weight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 3 * s),
            Text(
              '$count',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _sans(context,
                size: 10.5 * s,
                color: _mutedText(theme),
                weight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddCategoryTile extends StatelessWidget {
  final double scale;
  final VoidCallback onTap;

  const _AddCategoryTile({required this.scale, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return SizedBox(
      width: 112 * s,
      height: _liquidSafeHeight(theme, s, 124, textGrowth: 26, tallFontGrowth: 28),
      child: GlassCard(
        scale: s,
        radius: 26,
        padding: EdgeInsets.symmetric(horizontal: 10 * s, vertical: 10 * s),
        color: theme.glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.14)
            : theme.surfaceColor,
        borderColor: theme.themeColor.withValues(alpha: 0.55),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _CategoryIconBadge(
              scale: s,
              icon: CupertinoIcons.add,
              personal: true,
            ),
            SizedBox(height: 8 * s),
            Text(
              'New',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _sans(context,
                size: 12.5 * s,
                color: _primaryText(theme),
                weight: FontWeight.w900,
              ),
            ),
            SizedBox(height: 3 * s),
            Text(
              'Category',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _sans(context,
                size: 10.5 * s,
                color: _mutedText(theme),
                weight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryIconBadge extends StatelessWidget {
  final double scale;
  final IconData icon;
  final bool personal;

  const _CategoryIconBadge({
    required this.scale,
    required this.icon,
    required this.personal,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    if (theme.isNinetiesCaliAesthetic) {
      return Container(
        width: 42 * s,
        height: 42 * s,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: personal
              ? const Color(0xFFFFB8D8)
              : const Color(0xFFFFFBF6),
          border: Border.all(color: const Color(0xFF1B1826), width: 1.4),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF1B1826).withValues(alpha: 0.24),
              blurRadius: 0,
              offset: Offset(3 * s, 3 * s),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: theme.themeColor,
          size: 24 * s,
        ),
      );
    }

    return Container(
      width: 42 * s,
      height: 42 * s,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: theme.glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.18)
            : theme.solidSoftSurfaceColor,
        border: Border.all(
          color: personal
              ? theme.themeColor.withValues(alpha: 0.54)
              : _glassBorder(theme, alpha: 0.28),
        ),
      ),
      child: Icon(
        icon,
        color: _primaryText(theme),
        size: 25 * s,
      ),
    );
  }
}
