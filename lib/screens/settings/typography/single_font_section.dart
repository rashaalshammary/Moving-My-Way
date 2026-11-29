import 'package:flutter/material.dart';

import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../models/app_theme.dart';
import '../widgets/settings_shared_widgets.dart';

class SingleFontSection extends StatelessWidget {
  final double scale;

  const SingleFontSection({
    super.key,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return SettingsSectionCard(
      scale: s,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Einzelne Schriftarten',
            style: AppText.font(
              theme.headingFontStyle,
              size: 24 * s,
              weight: FontWeight.w800,
              color: theme.textColor,
            ),
          ),
          SizedBox(height: 18 * s),
          ...AppFontStyle.values.map((font) {
            final selected = theme.fontStyle == font;

            return Padding(
              padding: EdgeInsets.only(bottom: 14 * s),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => theme.updateFontStyle(font),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20 * s,
                    vertical: 18 * s,
                  ),
                  decoration: BoxDecoration(
                    color: theme.surfaceColor,
                    borderRadius: BorderRadius.circular(28 * s),
                    border: Border.all(
                      color: selected ? theme.themeColor : theme.borderColor,
                      width: selected ? 2.2 : 1.2,
                    ),
                  ),
                  child: Text(
                    font.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.font(
                      font,
                      size: 22 * s,
                      weight: FontWeight.w600,
                      color: theme.textColor,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}