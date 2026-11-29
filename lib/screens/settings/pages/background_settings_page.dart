import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../../core/design/app_scale.dart';
import '../../../core/design/app_screen_layout.dart';
import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../shared/widgets/app_gradient_background.dart';
import '../../../shared/widgets/glass_card.dart';
import '../design/design_widgets.dart';
import '../widgets/settings_shared_widgets.dart';

class BackgroundSettingsPage extends StatelessWidget {
  final VoidCallback onBack;

  const BackgroundSettingsPage({
    super.key,
    required this.onBack,
  });

  static const List<_BackgroundPreset> _backgroundPresets = [
    _BackgroundPreset(
      id: 'default_per_screen',
      title: 'Screen Defaults',
      description: 'Jeder Screen nutzt sein eigenes Default-Bild.',
      assetPath: 'assets/backgrounds/default_bg.png',
    ),
    _BackgroundPreset(
      id: 'liquid_pink',
      title: 'Liquid Pink',
      description: 'Weiches pinkes App-Wallpaper.',
      assetPath: 'assets/backgrounds/default_bg.png',
    ),
    _BackgroundPreset(
      id: 'my_practices',
      title: 'Practice Glow',
      description: 'Sanfter Practice-Hintergrund.',
      assetPath: 'assets/backgrounds/my_practices_bg.webp',
    ),
    _BackgroundPreset(
      id: 'explore',
      title: 'Explore Air',
      description: 'Leichter Hintergrund für Discovery.',
      assetPath: 'assets/backgrounds/explore_bg.webp',
    ),
    _BackgroundPreset(
      id: 'my_profile',
      title: 'Profile Soft',
      description: 'Ruhiger Profil-Hintergrund.',
      assetPath: 'assets/backgrounds/my_profile_bg.webp',
    ),
    _BackgroundPreset(
      id: 'following',
      title: 'Following Dream',
      description: 'Dreamy Creator-Hintergrund.',
      assetPath: 'assets/backgrounds/following_bg.webp',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppGradientBackground(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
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
                      title: 'Effekte & Hintergrund',
                      description:
                          'Steuere Glassmorphism und Background-Fotos getrennt von deinen Themes.',
                      onBack: onBack,
                    ),
                    SizedBox(height: 28 * s),
                    _OutsideTitle(
                      scale: s,
                      text: 'Glassmorphism',
                    ),
                    SizedBox(height: 10 * s),
                    _GlassSection(scale: s),
                    SizedBox(height: 26 * s),
                    _OutsideTitle(
                      scale: s,
                      text: 'Background',
                    ),
                    SizedBox(height: 10 * s),
                    _BackgroundSection(
                      scale: s,
                      presets: _backgroundPresets,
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

class _OutsideTitle extends StatelessWidget {
  final double scale;
  final String text;

  const _OutsideTitle({
    required this.scale,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Text(
      text,
      style: AppText.font(
        theme.headingFontStyle,
        size: 29 * scale,
        weight: FontWeight.w900,
        color: theme.backgroundPhotosEnabled
            ? Colors.white
            : theme.textColor,
      ),
    );
  }
}

class _CardTitle extends StatelessWidget {
  final double scale;
  final String text;

  const _CardTitle({
    required this.scale,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Text(
      text,
      style: AppText.font(
        theme.headingFontStyle,
        size: 22 * scale,
        weight: FontWeight.w900,
        color: theme.glassEffectsEnabled
            ? Colors.white
            : theme.textColor,
      ),
    );
  }
}

class _CardText extends StatelessWidget {
  final double scale;
  final String text;
  final FontWeight weight;
  final int maxLines;

  const _CardText({
  required this.scale,
  required this.text,
  this.weight = FontWeight.w600,
  this.maxLines = 3,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Text(
      text,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: AppText.font(
        theme.bodyFontStyle,
        size: 15 * scale,
        weight: weight,
        color: theme.glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.82)
            : theme.mutedTextColor,
        height: 1.25,
      ),
    );
  }
}

class _GlassSection extends StatelessWidget {
  final double scale;

  const _GlassSection({
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    final glassPreference = theme.glassEffectsPreferenceEnabled;
    final glassActive = theme.glassEffectsEnabled;

    return SettingsSectionCard(
      scale: s,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardTitle(
            scale: s,
            text: 'Glassmorphism',
          ),
          SizedBox(height: 8 * s),
          _CardText(
            scale: s,
            text: glassActive
                ? 'Glassmorphism ist aktiv.'
                : theme.backgroundPhotosEnabled
                    ? 'Glassmorphism ist aus. Cards nutzen deckende Theme-Farben.'
                    : 'Glassmorphism braucht Background-Fotos. Ohne Fotos bleiben Cards deckend.',
          ),
          SizedBox(height: 16 * s),
          Row(
            children: [
              Expanded(
                child: DesignPill(
                  scale: s,
                  label: 'Aus',
                  selected: !glassPreference,
                  onTap: () {
                    theme.updateGlassEffectsEnabled(false);
                  },
                ),
              ),
              SizedBox(width: 10 * s),
              Expanded(
                child: DesignPill(
                  scale: s,
                  label: 'An',
                  selected: glassPreference,
                  onTap: () {
                    theme.updateGlassEffectsEnabled(true);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BackgroundSection extends StatelessWidget {
  final double scale;
  final List<_BackgroundPreset> presets;

  const _BackgroundSection({
    required this.scale,
    required this.presets,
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
          _CardTitle(
            scale: s,
            text: 'Background Fotos',
          ),
          SizedBox(height: 8 * s),
          _CardText(
            scale: s,
            text: theme.backgroundPhotosEnabled
                ? 'Background-Fotos sind aktiv. Du kannst ein Preset oder ein eigenes Bild nutzen.'
                : 'Background-Fotos sind aus. Die App nutzt den Theme-Hintergrund.',
          ),
          SizedBox(height: 16 * s),
          Row(
            children: [
              Expanded(
                child: DesignPill(
                  scale: s,
                  label: 'Aus',
                  selected: !theme.backgroundPhotosEnabled,
                  onTap: () {
                    theme.updateBackgroundPhotosEnabled(false);
                  },
                ),
              ),
              SizedBox(width: 10 * s),
              Expanded(
                child: DesignPill(
                  scale: s,
                  label: 'An',
                  selected: theme.backgroundPhotosEnabled,
                  onTap: () {
                    theme.updateBackgroundPhotosEnabled(true);
                  },
                ),
              ),
            ],
          ),
          if (theme.backgroundPhotosEnabled) ...[
            SizedBox(height: 18 * s),
            SettingsPrimaryButton(
              scale: s,
              label: 'Eigenes Background hochladen',
              icon: Icons.cloud_upload_outlined,
              onTap: () => _pickBackground(context),
            ),
            if (theme.customBackgroundImagePath != null) ...[
              SizedBox(height: 10 * s),
              TextButton.icon(
                onPressed: theme.clearCustomBackgroundImage,
                icon: Icon(
                  Icons.close_rounded,
                  color: theme.themeColor,
                ),
                label: Text(
                  'Eigenes Background entfernen',
                  style: AppText.font(
                    theme.bodyFontStyle,
                    size: 14 * s,
                    weight: FontWeight.w800,
                    color: theme.themeColor,
                  ),
                ),
              ),
            ],
            SizedBox(height: 18 * s),
            ...presets.map(
              (preset) => Padding(
                padding: EdgeInsets.only(bottom: 12 * s),
                child: _BackgroundPresetCard(
                  scale: s,
                  preset: preset,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _pickBackground(BuildContext context) async {
    final theme = ThemeScope.of(context);

    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );

    if (result == null || result.files.single.path == null) {
      return;
    }

    theme.updateCustomBackgroundImagePath(
      result.files.single.path,
    );

    theme.updateBackgroundPhotosEnabled(true);
  }
}

class _BackgroundPresetCard extends StatelessWidget {
  final double scale;
  final _BackgroundPreset preset;

  const _BackgroundPresetCard({
    required this.scale,
    required this.preset,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    final selected = theme.customBackgroundImagePath == null &&
        theme.backgroundPresetId == preset.id;

    return GlassCard(
      scale: s,
      radius: 24,
      padding: EdgeInsets.all(12 * s),
      onTap: () {
        theme.clearCustomBackgroundImage();
        theme.updateBackgroundPresetId(preset.id);
        theme.updateBackgroundPhotosEnabled(true);
      },
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18 * s),
            child: Image.asset(
              preset.assetPath,
              width: 78 * s,
              height: 58 * s,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 14 * s),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  preset.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.font(
                    theme.headingFontStyle,
                    size: 18 * s,
                    weight: FontWeight.w900,
                    color: theme.glassEffectsEnabled
                        ? Colors.white
                        : theme.textColor,
                  ),
                ),
                SizedBox(height: 4 * s),
                Text(
                  preset.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.font(
                    theme.bodyFontStyle,
                    size: 13 * s,
                    weight: FontWeight.w600,
                    color: theme.glassEffectsEnabled
                        ? Colors.white.withValues(alpha: 0.76)
                        : theme.mutedTextColor,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            selected
                ? Icons.check_circle_rounded
                : Icons.circle_outlined,
            color: selected
                ? theme.themeColor
                : theme.adaptiveBorderColor,
            size: 26 * s,
          ),
        ],
      ),
    );
  }
}

class _BackgroundPreset {
  final String id;
  final String title;
  final String description;
  final String assetPath;

  const _BackgroundPreset({
    required this.id,
    required this.title,
    required this.description,
    required this.assetPath,
  });
}
