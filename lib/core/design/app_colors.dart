import 'package:flutter/material.dart';
import '../../models/app_theme.dart';

class AppColors {
  const AppColors._();

  static Color background =
      AppThemeConfig.defaultConfig.familyConfig.light.background;

  static Color surface =
      AppThemeConfig.defaultConfig.familyConfig.light.surface;

  static Color hotPink =
      AppThemeConfig.defaultConfig.familyConfig.light.primary;

  static Color softPink =
      AppThemeConfig.defaultConfig.familyConfig.light.secondary;

  static Color palePink =
      AppThemeConfig.defaultConfig.familyConfig.light.pale;

  static Color chipPink =
      AppThemeConfig.defaultConfig.familyConfig.light.chip;

  static Color borderPink =
      AppThemeConfig.defaultConfig.familyConfig.light.border;

  static Color mutedText =
      AppThemeConfig.defaultConfig.familyConfig.light.mutedText;

  static Color darkIcon =
      AppThemeConfig.defaultConfig.familyConfig.light.icon;

  static void updateFromScheme(AppColorScheme scheme) {
    background = scheme.background;
    surface = scheme.surface;
    hotPink = scheme.primary;
    softPink = scheme.secondary;
    palePink = scheme.pale;
    chipPink = scheme.chip;
    borderPink = scheme.border;
    mutedText = scheme.mutedText;

    // FIX:
    // In light themes the icon color should NEVER pull from dark palettes.
    // We derive a softer readable icon color from the active scheme instead.
    darkIcon = _resolvedIconColor(scheme);
  }

  static Color _resolvedIconColor(AppColorScheme scheme) {
    final brightness = ThemeData.estimateBrightnessForColor(
      scheme.background,
    );

    if (brightness == Brightness.dark) {
      return Colors.white.withValues(alpha: 0.92);
    }

    return scheme.primary.withValues(alpha: 0.78);
  }
}