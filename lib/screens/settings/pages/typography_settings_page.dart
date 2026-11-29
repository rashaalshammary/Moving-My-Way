import 'package:flutter/material.dart';

import '../../../core/design/app_scale.dart';
import '../../../core/design/app_screen_layout.dart';
import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../models/app_theme.dart';
import '../../../shared/widgets/app_gradient_background.dart';
import '../../../shared/widgets/glass_card.dart';
import '../typography/custom_font_pair_section.dart';
import '../typography/font_pair_section.dart';
import '../typography/single_font_section.dart';
import '../widgets/settings_shared_widgets.dart';

class TypographySettingsPage extends StatelessWidget {
  final VoidCallback onBack;

  const TypographySettingsPage({
    super.key,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppGradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppScreenLayout.horizontalPadding(context, s),
              34 * s,
              AppScreenLayout.horizontalPadding(context, s),
              140 * s,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                maxWidth: AppScreenLayout.maxContentWidth(context),
              ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SettingsPageHeader(
                      scale: s,
                      title: 'Typografie',
                      description:
                          'Wähle, wie Schrift in deiner App aufgebaut sein soll.',
                      onBack: onBack,
                    ),
                    SizedBox(height: 30 * s),
                    SettingsSectionCard(
                      scale: s,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Modus',
                            style: AppText.font(
                              theme.bodyFontStyle,
                              size: 16 * s,
                              weight: FontWeight.w800,
                              color: theme.glassEffectsEnabled
                                  ? Colors.white.withValues(alpha: 0.82)
                                  : theme.mutedTextColor,
                            ),
                          ),
                          SizedBox(height: 14 * s),
                          Row(
                            children: [
                              Expanded(
                                child: _TypographyModeCard(
                                  scale: s,
                                  title: 'Eine Schrift',
                                  description: 'Eine Schrift für alles',
                                  icon: Icons.text_fields_rounded,
                                  selected: theme.typographyMode ==
                                      AppTypographyMode.singleFont,
                                  onTap: () => theme.updateTypographyMode(
                                    AppTypographyMode.singleFont,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8 * s),
                              Expanded(
                                child: _TypographyModeCard(
                                  scale: s,
                                  title: 'Schriften-Kombis',
                                  description: 'Fertige Kombinationen',
                                  icon: Icons.view_agenda_rounded,
                                  selected: theme.typographyMode ==
                                      AppTypographyMode.fontPair,
                                  onTap: () => theme.updateTypographyMode(
                                    AppTypographyMode.fontPair,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8 * s),
                              Expanded(
                                child: _TypographyModeCard(
                                  scale: s,
                                  title: 'Personalisieren',
                                  description:
                                      'Eigene Schriften-Kombi erstellen',
                                  icon: Icons.tune_rounded,
                                  selected: theme.typographyMode ==
                                      AppTypographyMode.customFontPair,
                                  onTap: () => theme.updateTypographyMode(
                                    AppTypographyMode.customFontPair,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 28 * s),
                    if (theme.typographyMode == AppTypographyMode.singleFont)
                      SingleFontSection(scale: s)
                    else if (theme.typographyMode == AppTypographyMode.fontPair)
                      FontPairSection(scale: s)
                    else
                      CustomFontPairSection(scale: s),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TypographyModeCard extends StatelessWidget {
  final double scale;
  final String title;
  final String description;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _TypographyModeCard({
    required this.scale,
    required this.title,
    required this.description,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final useGlass = theme.glassEffectsEnabled;

    final titleColor = selected || useGlass ? Colors.white : theme.textColor;
    final descriptionColor = selected || useGlass
        ? Colors.white.withValues(alpha: 0.82)
        : theme.mutedTextColor;

    return GlassCard(
      scale: s,
      radius: 26,
      padding: EdgeInsets.all(12 * s),
      color: selected
          ? theme.themeColor.withValues(alpha: useGlass ? 0.72 : 0.88)
          : Colors.white.withValues(alpha: useGlass ? 0.18 : 0.0),
      borderColor: selected
          ? Colors.white.withValues(alpha: 0.44)
          : Colors.white.withValues(alpha: useGlass ? 0.30 : 0.0),
      onTap: onTap,
      child: SizedBox(
        // Strong fix: this card lives inside a 3-column row. On smaller
        // screens AppScale can shrink the available height below the natural
        // height of the icon + two text blocks + check icon. A plain Column
        // then overflows. The Center + FittedBox keeps the full content visible
        // and scales it down only when the parent gives the card a tight height.
        height: 138 * s,
        width: double.infinity,
        child: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final contentWidth = constraints.maxWidth.isFinite
                  ? constraints.maxWidth
                  : 120 * s;

              return FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.center,
                child: SizedBox(
                  width: contentWidth,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 32 * s,
                        height: 32 * s,
                        decoration: BoxDecoration(
                          color: selected
                              ? Colors.white.withValues(alpha: 0.22)
                              : (useGlass
                                  ? Colors.white.withValues(alpha: 0.16)
                                  : theme.colors.chip.withValues(alpha: 0.56)),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          icon,
                          color: selected || useGlass
                              ? Colors.white
                              : theme.themeColor,
                          size: 18 * s,
                        ),
                      ),
                      SizedBox(height: 7 * s),
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: AppText.font(
                          theme.headingFontStyle,
                          size: 14.5 * s,
                          weight: FontWeight.w800,
                          color: titleColor,
                          minSize: 10,
                        ),
                      ),
                      SizedBox(height: 4 * s),
                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: AppText.font(
                          theme.bodyFontStyle,
                          size: 11.5 * s,
                          weight: FontWeight.w600,
                          color: descriptionColor,
                          minSize: 9,
                        ),
                      ),
                      SizedBox(height: 5 * s),
                      SizedBox(
                        height: 18 * s,
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 140),
                          opacity: selected ? 1 : 0,
                          child: Icon(
                            Icons.check_circle_rounded,
                            color: Colors.white,
                            size: 17 * s,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
