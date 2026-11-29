import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:movingmyway/core/theme/theme_scope.dart';

import 'nineties_cali/nineties_cali_bottom_navigation.dart';

class AppBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const double _dockHeight = 76;
  static const double _topRadius = 32;
  static const double _centerButtonSize = 74;

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    // Keep every visual mode's own bottom-navigation design.
    // The visual label/icon swap is implemented inside each UI-specific nav,
    // while the functional indexes stay exactly the same.
    if (theme.isNinetiesCaliAesthetic) {
      return NinetiesCaliBottomNavigation(
        currentIndex: currentIndex,
        onTap: onTap,
        practicePlural: theme.practicePlural,
      );
    }

    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final useGlass = theme.glassEffectsEnabled;

    final nav = SizedBox(
      height: _dockHeight + bottomInset,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: useGlass
              ? Colors.white.withValues(alpha: 0.13)
              : theme.solidCardColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(_topRadius),
          ),
          border: Border(
            top: BorderSide(
              color: useGlass
                  ? Colors.white.withValues(alpha: 0.30)
                  : theme.borderColor,
              width: 1.0,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: useGlass ? 0.10 : 0.08),
              blurRadius: 26,
              offset: const Offset(0, -8),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 5, 12, 7),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: _NavItem(
                    icon: CupertinoIcons.house,
                    activeIcon: CupertinoIcons.house_fill,
                    label: theme.practicePlural,
                    selected: currentIndex == 0,
                    onTap: () => onTap(0),
                  ),
                ),
                Expanded(
                  child: _NavItem(
                    icon: CupertinoIcons.compass,
                    activeIcon: CupertinoIcons.compass_fill,
                    label: 'Entdecken',
                    selected: currentIndex == 1,
                    onTap: () => onTap(1),
                  ),
                ),
                SizedBox(
                  width: _centerButtonSize + 8,
                  child: _CenterButton(onTap: () => onTap(2)),
                ),
                Expanded(
                  child: _NavItem(
                    icon: CupertinoIcons.person,
                    activeIcon: CupertinoIcons.person_fill,
                    label: 'Profil',
                    selected: currentIndex == 3,
                    onTap: () => onTap(3),
                  ),
                ),
                Expanded(
                  child: _NavItem(
                    icon: CupertinoIcons.book,
                    activeIcon: CupertinoIcons.book_fill,
                    label: 'Library',
                    selected: currentIndex == 4,
                    onTap: () => onTap(4),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(1.0),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(_topRadius),
        ),
        child: useGlass
            ? BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                child: nav,
              )
            : nav,
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final useGlass = theme.glassEffectsEnabled;
    final color = useGlass
        ? Colors.white.withValues(alpha: selected ? 0.96 : 0.64)
        : selected
            ? theme.themeColor
            : theme.mutedTextColor;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        splashColor: theme.themeColor.withValues(alpha: 0.08),
        highlightColor: theme.themeColor.withValues(alpha: 0.05),
        onTap: onTap,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                selected ? activeIcon : icon,
                size: 22,
                color: color,
                shadows: useGlass
                    ? [
                        Shadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: 8,
                        ),
                      ]
                    : null,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  height: 1.0,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: color,
                  letterSpacing: -0.15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CenterButton extends StatelessWidget {
  final VoidCallback onTap;

  const _CenterButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final useGlass = theme.glassEffectsEnabled;

    return Center(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          width: AppBottomNavigation._centerButtonSize,
          height: AppBottomNavigation._centerButtonSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: theme.themeColor.withValues(alpha: useGlass ? 0.92 : 1),
            border: Border.all(
              color: Colors.white.withValues(alpha: useGlass ? 0.45 : 0.28),
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: theme.themeColor.withValues(alpha: 0.32),
                blurRadius: 18,
                spreadRadius: -2,
                offset: const Offset(0, 7),
              ),
              if (useGlass)
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.22),
                  blurRadius: 12,
                  offset: const Offset(-2, -2),
                ),
            ],
          ),
          child: const Icon(
            CupertinoIcons.add,
            color: Colors.white,
            size: 34,
          ),
        ),
      ),
    );
  }
}
