import 'package:flutter/material.dart';

import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../models/app_theme.dart';
import '../../../shared/widgets/glass_card.dart';
import '../widgets/settings_shared_widgets.dart';
import 'theme_preview.dart';

class SavedDesignsSection extends StatelessWidget {
  final double scale;

  const SavedDesignsSection({
    super.key,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final designs = theme.personalDesigns;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Gespeicherte Designs',
          style: AppText.font(
            theme.headingFontStyle,
            size: 24 * s,
            weight: FontWeight.w800,
            color: settingsTitleColor(theme),
          ),
        ),
        SizedBox(height: 16 * s),
        if (designs.isEmpty)
          GlassCard(
            scale: s,
            radius: 24,
            padding: EdgeInsets.all(18 * s),
            color: settingsGlassCardColor(theme),
            borderColor: settingsGlassBorderColor(theme),
            child: Text(
              'Noch keine persönlichen Designs gespeichert.',
              style: AppText.font(
                theme.bodyFontStyle,
                size: 16 * s,
                weight: FontWeight.w600,
                color: settingsMutedColor(theme),
              ),
            ),
          )
        else
          ...designs.map(
            (design) => Padding(
              padding: EdgeInsets.only(bottom: 14 * s),
              child: _SavedDesignCard(scale: s, design: design),
            ),
          ),
      ],
    );
  }
}

class _SavedDesignCard extends StatelessWidget {
  final double scale;
  final PersonalThemeDesign design;

  const _SavedDesignCard({
    required this.scale,
    required this.design,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 28,
      padding: EdgeInsets.all(18 * s),
      color: settingsGlassCardColor(theme),
      borderColor: settingsGlassBorderColor(theme),
      child: Row(
        children: [
          SizedBox(
            width: 92 * s,
            child: ThemeUsagePreview(
              scale: s,
              scheme: design.light,
              label: 'Saved',
            ),
          ),
          SizedBox(width: 16 * s),
          Expanded(
            child: Text(
              design.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.font(
                theme.headingFontStyle,
                size: 20 * s,
                weight: FontWeight.w700,
                color: settingsTitleColor(theme),
              ),
            ),
          ),
          SizedBox(width: 10 * s),
          IconButton(
            onPressed: () => theme.applyPersonalDesign(design),
            icon: Icon(
              Icons.check_circle_rounded,
              color: settingsIconColor(theme),
            ),
          ),
          IconButton(
            onPressed: () => theme.deletePersonalDesign(design.id),
            icon: Icon(
              Icons.delete_outline_rounded,
              color: settingsIconColor(theme),
            ),
          ),
        ],
      ),
    );
  }
}
