import 'package:flutter/material.dart';

import 'package:movingmyway/core/design/app_colors.dart';
import 'package:movingmyway/core/design/app_text.dart';
import 'package:movingmyway/core/theme/theme_scope.dart';


class FilterChipButton extends StatelessWidget {
  final String label;
  final bool selected;
  final double scale;
  final VoidCallback? onTap;

  const FilterChipButton({
    super.key,
    required this.label,
    required this.selected,
    required this.scale,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final s = scale;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 18 * s,
          vertical: 10 * s,
        ),
        decoration: BoxDecoration(
          color: selected
              ? theme.themeColor
              : AppColors.palePink,
          borderRadius: BorderRadius.circular(24 * s),
        ),
        child: Text(
          label,
          style: AppText.font(
            theme.fontStyle,
            size: 18 * s,
            weight: FontWeight.w600,
            color: selected
                ? Colors.white
                : theme.themeColor,
          ),
        ),
      ),
    );
  }
}