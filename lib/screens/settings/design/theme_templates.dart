import 'package:flutter/material.dart';

import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../models/app_theme.dart';
import '../../../shared/widgets/glass_card.dart';
import '../settings_models.dart';
import '../widgets/settings_shared_widgets.dart';
import 'design_widgets.dart';
import 'theme_preview.dart';

class ThemeTemplates extends StatelessWidget {
  final double scale;
  final SettingsDesignMode filterMode;
  final ValueChanged<SettingsDesignMode> onModeChanged;

  const ThemeTemplates({
    super.key,
    required this.scale,
    required this.filterMode,
    required this.onModeChanged,
  });

  static const List<AppThemeFamily> signatureThemes = [
    AppThemeFamily.kawaiiPink,
    AppThemeFamily.freshMint,
    AppThemeFamily.oceanBlue,
    AppThemeFamily.lavenderDream,
    AppThemeFamily.warmSand,
    AppThemeFamily.classicRose,
  ];

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DesignModeButtons(
          scale: s,
          selectedMode: filterMode,
          onChanged: onModeChanged,
        ),
        SizedBox(height: 28 * s),
        Text(
          'CURATED THEMES',
          style: AppText.font(
            theme.bodyFontStyle,
            size: 12 * s,
            weight: FontWeight.w800,
            color: theme.glassEffectsEnabled
                ? Colors.white.withValues(alpha: 0.70)
                : theme.themeColor,
            minSize: 10,
          ),
        ),
        SizedBox(height: 7 * s),
        Text(
          'Themes',
          style: AppText.font(
            theme.headingFontStyle,
            size: 28 * s,
            weight: FontWeight.w800,
            color: settingsTitleColor(theme),
          ),
        ),
        SizedBox(height: 8 * s),
        Text(
          'Curated themes designed for calm, elegant and expressive app experiences.',
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 15 * s,
            weight: FontWeight.w500,
            color: settingsMutedColor(theme),
          ),
        ),
        SizedBox(height: 18 * s),
        ...signatureThemes.map(
          (family) => Padding(
            padding: EdgeInsets.only(bottom: 16 * s),
            child: ThemeFamilyCard(
              scale: s,
              family: family,
              config: AppThemeConfig.families[family]!,
              previewMode: filterMode,
            ),
          ),
        ),
      ],
    );
  }
}

class ThemeFamilyCard extends StatelessWidget {
  final double scale;
  final AppThemeFamily family;
  final AppThemeFamilyConfig config;
  final SettingsDesignMode previewMode;

  const ThemeFamilyCard({
    super.key,
    required this.scale,
    required this.family,
    required this.config,
    required this.previewMode,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final selected = theme.config.family == family;

    final previewScheme = previewMode == SettingsDesignMode.dark
        ? config.dark
        : config.light;

    return GlassCard(
      scale: s,
      radius: 30,
      padding: EdgeInsets.all(18 * s),
      onTap: () => theme.updateThemeFamily(family),
      color: selected
          ? theme.themeColor.withValues(
              alpha: theme.glassEffectsEnabled ? 0.42 : 0.10,
            )
          : settingsGlassCardColor(theme),
      borderColor: selected
          ? (theme.glassEffectsEnabled
              ? Colors.white.withValues(alpha: 0.48)
              : theme.themeColor)
          : settingsGlassBorderColor(theme),
      blur: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _ThemeTextBlock(
                  scale: s,
                  config: config,
                  selected: selected,
                ),
              ),
              if (selected)
                Padding(
                  padding: EdgeInsets.only(left: 12 * s, top: 2 * s),
                  child: Icon(
                    Icons.check_circle_rounded,
                    color: theme.glassEffectsEnabled
                        ? Colors.white
                        : theme.themeColor,
                    size: 28 * s,
                  ),
                ),
            ],
          ),
          SizedBox(height: 18 * s),
          if (previewMode == SettingsDesignMode.automatic)
            AutomaticThemeColorRows(
              scale: s,
              light: config.light,
              dark: config.dark,
            )
          else
            ThemeColorRows(
              scale: s,
              scheme: previewScheme,
              label: previewMode == SettingsDesignMode.dark
                  ? 'Dark mode'
                  : 'Light mode',
            ),
        ],
      ),
    );
  }
}

class _ThemeTextBlock extends StatelessWidget {
  final double scale;
  final AppThemeFamilyConfig config;
  final bool selected;

  const _ThemeTextBlock({
    required this.scale,
    required this.config,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          config.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.font(
            theme.headingFontStyle,
            size: 23 * s,
            weight: FontWeight.w800,
            color: settingsTitleColor(theme),
          ),
        ),
        SizedBox(height: 6 * s),
        Text(
          config.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 15 * s,
            weight: FontWeight.w500,
            color: settingsMutedColor(theme),
          ),
        ),
      ],
    );
  }
}
