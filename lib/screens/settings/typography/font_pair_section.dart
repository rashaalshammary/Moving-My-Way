import 'package:flutter/material.dart';

import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../models/app_theme.dart';
import '../widgets/settings_shared_widgets.dart';
import 'font_picker_widgets.dart';

class FontPairSection extends StatelessWidget {
  final double scale;

  const FontPairSection({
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
            'Font-Pairs',
            style: AppText.font(
              theme.headingFontStyle,
              size: 24 * s,
              weight: FontWeight.w800,
              color: theme.textColor,
            ),
          ),
          SizedBox(height: 18 * s),
          ...AppThemeConfig.fontPairs.entries.map((entry) {
            final preset = entry.key;
            final pair = entry.value;
            final selected = theme.fontPairPreset == preset;

            return Padding(
              padding: EdgeInsets.only(bottom: 16 * s),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => theme.updateFontPair(preset),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: double.infinity,
                  padding: EdgeInsets.all(20 * s),
                  decoration: BoxDecoration(
                    color: theme.surfaceColor,
                    borderRadius: BorderRadius.circular(30 * s),
                    border: Border.all(
                      color: selected ? theme.themeColor : theme.borderColor,
                      width: selected ? 2.2 : 1.2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pair.name,
                              style: AppText.font(
                                theme.bodyFontStyle,
                                size: 16 * s,
                                weight: FontWeight.w700,
                                color: theme.mutedTextColor,
                              ),
                            ),
                            SizedBox(height: 8 * s),
                            FontPairPreview(
                              scale: s,
                              headingFont: pair.headingFont,
                              bodyFont: pair.bodyFont,
                              headingLabel: pair.headingFont.label,
                              bodyLabel: pair.bodyFont.label,
                            ),
                            SizedBox(height: 10 * s),
                            Text(
                              pair.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.font(
                                pair.bodyFont,
                                size: 16 * s,
                                weight: FontWeight.w500,
                                color: theme.mutedTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (selected) ...[
                        SizedBox(width: 12 * s),
                        Icon(
                          Icons.check_circle_rounded,
                          color: theme.themeColor,
                          size: 28 * s,
                        ),
                      ],
                    ],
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