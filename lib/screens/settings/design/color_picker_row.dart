import 'package:flutter/material.dart';

import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';

class ColorPickerRow extends StatelessWidget {
  final double scale;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const ColorPickerRow({
    super.key,
    required this.scale,
    required this.label,
    required this.color,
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
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: 18 * s,
          vertical: 16 * s,
        ),
        decoration: BoxDecoration(
          color: theme.surfaceColor,
          borderRadius: BorderRadius.circular(24 * s),
          border: Border.all(color: theme.borderColor),
        ),
        child: Row(
          children: [
            Container(
              width: 26 * s,
              height: 26 * s,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.borderColor,
                ),
              ),
            ),
            SizedBox(width: 14 * s),
            Expanded(
              child: Text(
                label,
                style: AppText.font(
                  theme.bodyFontStyle,
                  size: 16 * s,
                  weight: FontWeight.w700,
                  color: theme.textColor,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: theme.themeColor,
              size: 24 * s,
            ),
          ],
        ),
      ),
    );
  }
}