import 'package:flutter/material.dart';

import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../settings_models.dart';
import '../widgets/settings_shared_widgets.dart';

class DesignModeButtons extends StatelessWidget {
  final double scale;
  final SettingsDesignMode selectedMode;
  final ValueChanged<SettingsDesignMode> onChanged;

  const DesignModeButtons({
    super.key,
    required this.scale,
    required this.selectedMode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Row(
      children: [
        Expanded(
          child: DesignPill(
            scale: s,
            label: 'Automatisch',
            selected: selectedMode == SettingsDesignMode.automatic,
            onTap: () => onChanged(SettingsDesignMode.automatic),
          ),
        ),
        SizedBox(width: 10 * s),
        Expanded(
          child: DesignPill(
            scale: s,
            label: 'Light',
            selected: selectedMode == SettingsDesignMode.light,
            onTap: () => onChanged(SettingsDesignMode.light),
          ),
        ),
        SizedBox(width: 10 * s),
        Expanded(
          child: DesignPill(
            scale: s,
            label: 'Dark',
            selected: selectedMode == SettingsDesignMode.dark,
            onTap: () => onChanged(SettingsDesignMode.dark),
          ),
        ),
      ],
    );
  }
}

class DesignPill extends StatelessWidget {
  final double scale;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const DesignPill({
    super.key,
    required this.scale,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final glass = theme.glassEffectsEnabled;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: EdgeInsets.symmetric(horizontal: 14 * s, vertical: 14 * s),
        decoration: BoxDecoration(
          color: selected
              ? theme.themeColor.withValues(alpha: glass ? 0.88 : 1.0)
              : (glass ? Colors.white.withValues(alpha: 0.12) : theme.solidSoftSurfaceColor),
          borderRadius: BorderRadius.circular(22 * s),
          border: Border.all(
            color: selected
                ? glass ? Colors.white.withValues(alpha: 0.36) : theme.borderColor
                : settingsGlassBorderColor(theme, alpha: 0.28),
            width: selected ? 1.4 : 1.1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.font(
              theme.bodyFontStyle,
              size: 15 * s,
              weight: FontWeight.w800,
              color: selected ? Colors.white : settingsTitleColor(theme),
            ),
          ),
        ),
      ),
    );
  }
}

class DesignSubTitle extends StatelessWidget {
  final double scale;
  final String text;

  const DesignSubTitle({
    super.key,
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
        weight: FontWeight.w800,
        color: settingsTitleColor(theme),
      ),
    );
  }
}

class BackgroundPhotoToggle extends StatelessWidget {
  final double scale;

  const BackgroundPhotoToggle({
    super.key,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Row(
      children: [
        Expanded(
          child: DesignPill(
            scale: s,
            label: 'Ohne Fotos',
            selected: !theme.backgroundPhotosEnabled,
            onTap: () => theme.updateBackgroundPhotosEnabled(false),
          ),
        ),
        SizedBox(width: 10 * s),
        Expanded(
          child: DesignPill(
            scale: s,
            label: 'Mit Fotos',
            selected: theme.backgroundPhotosEnabled,
            onTap: () => theme.updateBackgroundPhotosEnabled(true),
          ),
        ),
      ],
    );
  }
}
