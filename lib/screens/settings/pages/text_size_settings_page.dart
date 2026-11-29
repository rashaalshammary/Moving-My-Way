import 'package:flutter/material.dart';

import '../../../core/design/app_scale.dart';
import '../../../core/design/app_screen_layout.dart';
import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../models/app_theme.dart';
import '../../../shared/widgets/app_gradient_background.dart';
import '../widgets/settings_shared_widgets.dart';

class TextSizeSettingsPage extends StatelessWidget {
  final VoidCallback onBack;

  const TextSizeSettingsPage({
    super.key,
    required this.onBack,
  });

  static const int _steps = 9;

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);
    final minScale = AppThemeConfig.minTextScaleFactor;
    final maxScale = AppThemeConfig.maxTextScaleFactor;
    final value = theme.textScaleFactor.clamp(minScale, maxScale).toDouble();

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
                      title: 'Schriftgröße',
                      description: 'Passe die globale Textgröße der App an.',
                      onBack: onBack,
                    ),
                    SizedBox(height: 30 * s),
                    SettingsSectionCard(
                      scale: s,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Textgröße',
                            style: AppText.font(
                              theme.bodyFontStyle,
                              size: 18 * s,
                              weight: FontWeight.w700,
                              color: settingsTitleColor(theme),
                            ),
                          ),
                          SizedBox(height: 18 * s),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              trackHeight: 5 * s,
                              thumbShape: RoundSliderThumbShape(
                                enabledThumbRadius: 12 * s,
                              ),
                              overlayShape: RoundSliderOverlayShape(
                                overlayRadius: 22 * s,
                              ),
                              tickMarkShape: const RoundSliderTickMarkShape(),
                              activeTickMarkColor: Colors.white.withValues(alpha: 0.65),
                              inactiveTickMarkColor: theme.glassEffectsEnabled
                                  ? Colors.white.withValues(alpha: 0.32)
                                  : theme.borderColor.withValues(alpha: 0.72),
                            ),
                            child: Slider(
                              value: value,
                              min: minScale,
                              max: maxScale,
                              divisions: _steps,
                              activeColor: theme.themeColor,
                              inactiveColor: theme.glassEffectsEnabled
                                  ? Colors.white.withValues(alpha: 0.28)
                                  : theme.borderColor,
                              label: '${(value * 100).round()}%',
                              onChanged: theme.updateTextScaleFactor,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 2 * s),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _ScaleEndpointLabel(scale: s, label: 'Kleiner'),
                                _ScaleEndpointLabel(scale: s, label: 'Größer'),
                              ],
                            ),
                          ),
                          SizedBox(height: 14 * s),
                          Text(
                            'Vorschaugröße ${(value * 100).round()}%',
                            style: AppText.font(
                              theme.bodyFontStyle,
                              size: 16 * s,
                              weight: FontWeight.w600,
                              color: settingsMutedColor(theme),
                            ),
                          ),
                          SizedBox(height: 18 * s),
                          _TextScalePreview(scale: s),
                        ],
                      ),
                    ),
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

class _ScaleEndpointLabel extends StatelessWidget {
  final double scale;
  final String label;

  const _ScaleEndpointLabel({required this.scale, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Text(
      label,
      style: AppText.font(
        theme.bodyFontStyle,
        size: 12 * scale,
        weight: FontWeight.w700,
        color: settingsSoftMutedColor(theme),
        minSize: 10,
        maxSize: 13,
      ),
    );
  }
}

class _TextScalePreview extends StatelessWidget {
  final double scale;

  const _TextScalePreview({required this.scale});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16 * s),
      decoration: BoxDecoration(
        color: theme.glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.12)
            : theme.surfaceColor,
        borderRadius: BorderRadius.circular(22 * s),
        border: Border.all(
          color: theme.glassEffectsEnabled
              ? Colors.white.withValues(alpha: 0.22)
              : theme.borderColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'So wirkt ein Titel',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.font(
              theme.headingFontStyle,
              size: 22 * s,
              weight: FontWeight.w800,
              color: settingsTitleColor(theme),
              role: AppTextRole.screenTitle,
              maxSize: 30,
            ),
          ),
          SizedBox(height: 8 * s),
          Text(
            'Und so sieht normaler App-Text aus, ohne unlesbar zu werden oder Karten zu sprengen.',
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: AppText.font(
              theme.bodyFontStyle,
              size: 15 * s,
              weight: FontWeight.w600,
              color: settingsMutedColor(theme),
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }
}
