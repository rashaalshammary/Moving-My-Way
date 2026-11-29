import 'package:flutter/material.dart';

import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../shared/widgets/glass_card.dart';


Color settingsPhotoTitleColor(dynamic theme) {
  return theme.backgroundPhotosEnabled ? Colors.white : theme.textColor;
}

Color settingsPhotoMutedColor(dynamic theme) {
  return theme.backgroundPhotosEnabled
      ? Colors.white.withValues(alpha: 0.82)
      : theme.mutedTextColor;
}

Color settingsPhotoIconColor(dynamic theme) {
  return theme.backgroundPhotosEnabled
      ? Colors.white.withValues(alpha: 0.92)
      : theme.themeColor;
}

Color settingsTitleColor(dynamic theme) {
  return theme.glassEffectsEnabled ? Colors.white : theme.textColor;
}

Color settingsMutedColor(dynamic theme) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: 0.82)
      : theme.mutedTextColor;
}

Color settingsSoftMutedColor(dynamic theme) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: 0.68)
      : theme.mutedTextColor;
}

Color settingsIconColor(dynamic theme) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: 0.92)
      : theme.themeColor;
}

Color settingsGlassCardColor(dynamic theme, {double alpha = 0.22}) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: alpha)
      : theme.solidCardColor;
}

Color settingsGlassBorderColor(dynamic theme, {double alpha = 0.35}) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: alpha)
      : theme.borderColor;
}

class SettingsPageHeader extends StatelessWidget {
  final double scale;
  final String title;
  final String description;
  final VoidCallback onBack;

  const SettingsPageHeader({
    super.key,
    required this.scale,
    required this.title,
    required this.description,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          alignment: Alignment.topLeft,
          icon: Icon(
            Icons.arrow_back_rounded,
            color: settingsPhotoIconColor(theme),
            size: 30 * s,
          ),
          onPressed: onBack,
        ),
        SizedBox(width: 8 * s),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppText.font(
                  theme.headingFontStyle,
                  size: 32 * s,
                  weight: FontWeight.w800,
                  color: settingsPhotoTitleColor(theme),
                  role: AppTextRole.screenTitle,
                  maxSize: 42,
                ),
              ),
              SizedBox(height: 8 * s),
              Text(
                description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: AppText.font(
                  theme.bodyFontStyle,
                  size: 15 * s,
                  weight: FontWeight.w600,
                  color: settingsPhotoMutedColor(theme),
                  height: 1.28,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SettingsSectionCard extends StatelessWidget {
  final double scale;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final VoidCallback? onTap;

  const SettingsSectionCard({
    super.key,
    required this.scale,
    required this.child,
    this.padding,
    this.radius = 28,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: scale,
      radius: radius,
      padding: padding ?? EdgeInsets.all(20 * scale),
      color: settingsGlassCardColor(theme),
      borderColor: settingsGlassBorderColor(theme),
      blur: 18,
      onTap: onTap,
      child: child,
    );
  }
}

class SettingsPrimaryButton extends StatelessWidget {
  final double scale;
  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  const SettingsPrimaryButton({
    super.key,
    required this.scale,
    required this.label,
    required this.onTap,
    this.icon,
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
        height: 54 * s,
        decoration: BoxDecoration(
          color: theme.themeColor.withValues(alpha: theme.glassEffectsEnabled ? 0.88 : 1.0),
          borderRadius: BorderRadius.circular(27 * s),
          border: Border.all(
            color: Colors.white.withValues(alpha: theme.glassEffectsEnabled ? 0.32 : 0),
            width: theme.glassEffectsEnabled ? 1.2 : 0,
          ),
          boxShadow: [
            BoxShadow(
              color: theme.themeColor.withValues(alpha: 0.26),
              blurRadius: 20 * s,
              offset: Offset(0, 10 * s),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white, size: 20 * s),
              SizedBox(width: 8 * s),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.font(
                  theme.bodyFontStyle,
                  size: 15 * s,
                  weight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
