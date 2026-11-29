part of '../dashboard_screen.dart';

Color _photoText(ThemeService theme) {
  return theme.backgroundPhotosEnabled ? Colors.white : theme.textColor;
}

Color _photoMutedText(ThemeService theme) {
  return theme.backgroundPhotosEnabled
      ? Colors.white.withValues(alpha: 0.84)
      : theme.mutedTextColor;
}

Color _primaryText(ThemeService theme) {
  return theme.glassEffectsEnabled ? Colors.white : theme.textColor;
}

Color _mutedText(ThemeService theme) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: 0.84)
      : theme.mutedTextColor;
}

Color _glassColor(ThemeService theme, {double alpha = 0.22}) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: alpha)
      : theme.solidCardColor;
}

Color _glassBorder(ThemeService theme, {double alpha = 0.35}) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: alpha)
      : theme.borderColor;
}

Color _themedSoftActionColor(ThemeService theme) {
  if (theme.glassEffectsEnabled) {
    return theme.themeColor.withValues(alpha: 0.86);
  }

  return Color.lerp(theme.colors.pale, theme.themeColor, 0.16)!
      .withValues(alpha: 0.96);
}

Color _themedSoftActionIconColor(ThemeService theme) {
  return theme.glassEffectsEnabled ? Colors.white : theme.themeColor;
}

Color _themedDialogBackground(ThemeService theme) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: 0.92)
      : theme.solidCardColor;
}

Color _themedDialogTextColor(ThemeService theme) {
  return theme.glassEffectsEnabled ? theme.themeColor : theme.textColor;
}

TextStyle _serif(
  BuildContext context, {
  required double size,
  required Color color,
  FontWeight weight = FontWeight.w700,
  double height = 1.05,
}) {
  final theme = ThemeScope.of(context);

  if (theme.isNinetiesCaliAesthetic) {
    return GoogleFonts.playfairDisplay(
      fontSize: size,
      color: color,
      fontWeight: weight,
      height: height,
    );
  }

  // Polished Pink Shōjo is fixed to Great Vibes headings. Classic Themes
  // continue to respect the user's selected heading font.
  return AppText.font(
    theme.headingFontStyle,
    size: size,
    weight: weight,
    color: color,
    height: height,
  );
}

TextStyle _sans(
  BuildContext context, {
  required double size,
  required Color color,
  FontWeight weight = FontWeight.w500,
  double height = 1.18,
  double letterSpacing = 0,
}) {
  final theme = ThemeScope.of(context);

  if (theme.isNinetiesCaliAesthetic) {
    return GoogleFonts.inter(
      fontSize: size,
      color: color,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  // Polished Pink Shōjo uses Cardo for readable UI/body text. This prevents
  // Great Vibes from being used inside compact dashboard cards/buttons.
  return AppText.font(
    theme.bodyFontStyle,
    size: size,
    weight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}


bool _usesTallLiquidFont(ThemeService theme) {
  if (theme.isNinetiesCaliAesthetic) return false;

  const tallFonts = <String>{
    'ballet',
    'greatVibes',
    'dancingScript',
    'pacifico',
    'satisfy',
  };

  // Body text drives card height. Polished Pink Shōjo intentionally uses
  // Great Vibes only for headings and Cardo for compact UI/body text, so it
  // should not inherit the huge tall-font growth from the heading face.
  return tallFonts.contains(theme.bodyFontStyle.name) ||
      tallFonts.contains(theme.fontStyle.name) ||
      tallFonts.contains(theme.customBodyFont.name);
}

double _liquidSafeHeight(
  ThemeService theme,
  double scale,
  double baseHeight, {
  double textGrowth = 26,
  double tallFontGrowth = 30,
}) {
  if (theme.isNinetiesCaliAesthetic) return baseHeight * scale;

  final scaleGrowth =
      ((theme.textScaleFactor - 1.0).clamp(0.0, 0.35) / 0.30) * textGrowth;
  final fontGrowth = _usesTallLiquidFont(theme) ? tallFontGrowth : 0.0;
  final polishedGrowth = theme.isPolishedPinkShojo ? 12.0 : 0.0;
  return ((baseHeight + scaleGrowth + fontGrowth + polishedGrowth) * scale)
      .ceilToDouble();
}

double _liquidCompactGap(
  ThemeService theme,
  double scale,
  double baseGap, {
  double minGap = 2,
}) {
  if (theme.isNinetiesCaliAesthetic) return baseGap * scale;
  final pressure = ((theme.textScaleFactor - 1.0).clamp(0.0, 0.35) / 0.30);
  final next = baseGap - (pressure * 2.5);
  return next.clamp(minGap, baseGap).toDouble() * scale;
}
