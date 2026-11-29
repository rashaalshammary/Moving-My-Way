import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/visual_modes/nineties_cali_tokens.dart';

class NinetiesCaliBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final String practicePlural;

  const NinetiesCaliBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.practicePlural,
  });

  static const double _height = 90;
  static const double _center = 64;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
        child: SizedBox(
          height: _height,
          child: Container(
            decoration: BoxDecoration(
              color: NinetiesCaliTokens.windowPink.withValues(alpha: 0.96),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: NinetiesCaliTokens.line, width: 1.7),
              boxShadow: [NinetiesCaliTokens.crispShadow],
            ),
            child: Padding(
              padding: EdgeInsets.only(bottom: bottom > 0 ? 0 : 2),
              child: Row(
                children: [
                  Expanded(
                    child: _Item(
                      icon: CupertinoIcons.house,
                      activeIcon: CupertinoIcons.house_fill,
                      label: practicePlural,
                      selected: currentIndex == 0,
                      onTap: () => onTap(0),
                    ),
                  ),
                  Expanded(
                    child: _Item(
                      icon: CupertinoIcons.compass,
                      activeIcon: CupertinoIcons.compass_fill,
                      label: 'Entdecken',
                      selected: currentIndex == 1,
                      onTap: () => onTap(1),
                    ),
                  ),
                  SizedBox(
                    width: _center + 8,
                    child: Center(
                      child: GestureDetector(
                        onTap: () => onTap(2),
                        child: Container(
                          width: _center,
                          height: _center,
                          decoration: BoxDecoration(
                            color: NinetiesCaliTokens.hotPink,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: NinetiesCaliTokens.line,
                              width: 1.8,
                            ),
                            boxShadow: [NinetiesCaliTokens.crispShadow],
                          ),
                          child: const Icon(
                            CupertinoIcons.add,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: _Item(
                      icon: CupertinoIcons.person,
                      activeIcon: CupertinoIcons.person_fill,
                      label: 'Profil',
                      selected: currentIndex == 3,
                      onTap: () => onTap(3),
                    ),
                  ),
                  Expanded(
                    child: _Item(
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
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Item({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? NinetiesCaliTokens.hotPink : NinetiesCaliTokens.ink;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(selected ? activeIcon : icon, color: color, size: 22),
                const SizedBox(height: 5),
                SizedBox(
                  width: 62,
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: NinetiesCaliTokens.soft(
                      size: 15,
                      color: color,
                      weight: selected ? FontWeight.w900 : FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
