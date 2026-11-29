import 'package:flutter/material.dart';

enum AppFontStyle {
  inter,
  poppins,
  roboto,
  lato,
  montserrat,
  raleway,
  cardo,
  varelaRound,
  ballet,
  limelight,
  bungee,
  playfairDisplay,
  cormorantGaramond,
  pacifico,
  dancingScript,
  greatVibes,
  satisfy,
  jetBrainsMono,
  orbitron,
  bebasNeue,
  cinzel,
  permanentMarker,
  oswald,
  spaceGrotesk,
  anton,
}

extension AppFontStyleLabel on AppFontStyle {
  String get label {
    switch (this) {
      case AppFontStyle.inter:
        return 'Inter';
      case AppFontStyle.poppins:
        return 'Poppins';
      case AppFontStyle.roboto:
        return 'Roboto';
      case AppFontStyle.lato:
        return 'Lato';
      case AppFontStyle.montserrat:
        return 'Montserrat';
      case AppFontStyle.raleway:
        return 'Raleway';
      case AppFontStyle.cardo:
        return 'Cardo';
      case AppFontStyle.varelaRound:
        return 'Varela Round';
      case AppFontStyle.ballet:
        return 'Ballet';
      case AppFontStyle.limelight:
        return 'Limelight';
      case AppFontStyle.bungee:
        return 'Bungee';
      case AppFontStyle.playfairDisplay:
        return 'Playfair Display';
      case AppFontStyle.cormorantGaramond:
        return 'Cormorant Garamond';
      case AppFontStyle.pacifico:
        return 'Pacifico';
      case AppFontStyle.dancingScript:
        return 'Dancing Script';
      case AppFontStyle.greatVibes:
        return 'Great Vibes';
      case AppFontStyle.satisfy:
        return 'Satisfy';
      case AppFontStyle.jetBrainsMono:
        return 'JetBrains Mono';
      case AppFontStyle.orbitron:
        return 'Orbitron';
      case AppFontStyle.bebasNeue:
        return 'Bebas Neue';
      case AppFontStyle.cinzel:
        return 'Cinzel';
      case AppFontStyle.permanentMarker:
        return 'Permanent Marker';
      case AppFontStyle.oswald:
        return 'Oswald';
      case AppFontStyle.spaceGrotesk:
        return 'Space Grotesk';
      case AppFontStyle.anton:
        return 'Anton';
    }
  }
}



extension AppFontStyleOpticalProfile on AppFontStyle {
  bool get isScriptLike {
    switch (this) {
      case AppFontStyle.ballet:
      case AppFontStyle.pacifico:
      case AppFontStyle.dancingScript:
      case AppFontStyle.greatVibes:
      case AppFontStyle.satisfy:
        return true;
      case AppFontStyle.inter:
      case AppFontStyle.poppins:
      case AppFontStyle.roboto:
      case AppFontStyle.lato:
      case AppFontStyle.montserrat:
      case AppFontStyle.raleway:
      case AppFontStyle.cardo:
      case AppFontStyle.varelaRound:
      case AppFontStyle.limelight:
      case AppFontStyle.bungee:
      case AppFontStyle.playfairDisplay:
      case AppFontStyle.cormorantGaramond:
      case AppFontStyle.jetBrainsMono:
      case AppFontStyle.orbitron:
      case AppFontStyle.bebasNeue:
      case AppFontStyle.cinzel:
      case AppFontStyle.permanentMarker:
      case AppFontStyle.oswald:
      case AppFontStyle.spaceGrotesk:
      case AppFontStyle.anton:
        return false;
    }
  }

  bool get needsOpticalMagnification {
    switch (this) {
      case AppFontStyle.ballet:
      case AppFontStyle.greatVibes:
      case AppFontStyle.dancingScript:
      case AppFontStyle.satisfy:
      case AppFontStyle.pacifico:
        return true;
      case AppFontStyle.inter:
      case AppFontStyle.poppins:
      case AppFontStyle.roboto:
      case AppFontStyle.lato:
      case AppFontStyle.montserrat:
      case AppFontStyle.raleway:
      case AppFontStyle.cardo:
      case AppFontStyle.varelaRound:
      case AppFontStyle.limelight:
      case AppFontStyle.bungee:
      case AppFontStyle.playfairDisplay:
      case AppFontStyle.cormorantGaramond:
      case AppFontStyle.jetBrainsMono:
      case AppFontStyle.orbitron:
      case AppFontStyle.bebasNeue:
      case AppFontStyle.cinzel:
      case AppFontStyle.permanentMarker:
      case AppFontStyle.oswald:
      case AppFontStyle.spaceGrotesk:
      case AppFontStyle.anton:
        return false;
    }
  }

  double opticalMagnificationForRole(AppTextSizingRole role) {
    if (!needsOpticalMagnification) return 1.0;

    switch (this) {
      case AppFontStyle.ballet:
        return role == AppTextSizingRole.screenTitle ? 1.24 : 1.34;
      case AppFontStyle.greatVibes:
        return role == AppTextSizingRole.screenTitle ? 1.16 : 1.24;
      case AppFontStyle.dancingScript:
        return role == AppTextSizingRole.screenTitle ? 1.10 : 1.17;
      case AppFontStyle.satisfy:
        return role == AppTextSizingRole.screenTitle ? 1.08 : 1.14;
      case AppFontStyle.pacifico:
        return role == AppTextSizingRole.screenTitle ? 1.06 : 1.11;
      case AppFontStyle.inter:
      case AppFontStyle.poppins:
      case AppFontStyle.roboto:
      case AppFontStyle.lato:
      case AppFontStyle.montserrat:
      case AppFontStyle.raleway:
      case AppFontStyle.cardo:
      case AppFontStyle.varelaRound:
      case AppFontStyle.limelight:
      case AppFontStyle.bungee:
      case AppFontStyle.playfairDisplay:
      case AppFontStyle.cormorantGaramond:
      case AppFontStyle.jetBrainsMono:
      case AppFontStyle.orbitron:
      case AppFontStyle.bebasNeue:
      case AppFontStyle.cinzel:
      case AppFontStyle.permanentMarker:
      case AppFontStyle.oswald:
      case AppFontStyle.spaceGrotesk:
      case AppFontStyle.anton:
        return 1.0;
    }
  }
}

enum AppTextSizingRole {
  normal,
  screenTitle,
  avatarInitials,
  navigationLabel,
}

enum AppTypographyMode {
  singleFont,
  fontPair,
  customFontPair,
}

enum AppFontPairPreset {
  balletCardo,
  limelightVarelaRound,
  bungeeRaleway,
  playfairInter,
  cormorantMontserrat,
  pacificoPoppins,
  dancingRoboto,
  greatVibesLato,
  satisfyRaleway,
  coder,
  ironMan,
  gymBro,
  stoic,
  surfer,
}

enum AppThemeFamily {
  tropicalBloom,
  kawaiiPink,
  freshMint,
  oceanBlue,
  lavenderDream,
  warmSand,
  classicRose,
  islandPastels,
  custom,
}

enum ThemeModePreference {
  system,
  light,
  dark,
}

enum AppVisualMode {
  /// Backwards-compatible alias for old saved state. Treated as classicThemes.
  standard,
  ninetiesCaliAesthetic,
  polishedPinkShojo,
  classicThemes,
}

extension AppVisualModeLabel on AppVisualMode {
  String get label {
    switch (this) {
      case AppVisualMode.standard:
      case AppVisualMode.classicThemes:
        return 'Classic Themes';
      case AppVisualMode.ninetiesCaliAesthetic:
        return '90s Cali';
      case AppVisualMode.polishedPinkShojo:
        return 'Polished Pink Shōjo';
    }
  }
}

extension AppVisualModeRules on AppVisualMode {
  bool get isClassicThemes =>
      this == AppVisualMode.classicThemes || this == AppVisualMode.standard;

  bool get locksDesignCustomization => !isClassicThemes;
}

class AppFontPairConfig {
  final String name;
  final String description;
  final AppFontStyle headingFont;
  final AppFontStyle bodyFont;

  const AppFontPairConfig({
    required this.name,
    required this.description,
    required this.headingFont,
    required this.bodyFont,
  });
}

class AppColorScheme {
  final String name;
  final String description;
  final bool isDark;

  final Color background;
  final Color surface;
  final Color card;
  final Color primary;
  final Color secondary;
  final Color pale;
  final Color chip;
  final Color softSurface;
  final Color border;
  final Color text;
  final Color mutedText;
  final Color icon;

  const AppColorScheme({
    required this.name,
    required this.description,
    required this.isDark,
    required this.background,
    required this.surface,
    required this.card,
    required this.primary,
    required this.secondary,
    required this.pale,
    required this.chip,
    required this.softSurface,
    required this.border,
    required this.text,
    required this.mutedText,
    required this.icon,
  });
}

class AppThemeFamilyConfig {
  final String name;
  final String description;
  final AppColorScheme light;
  final AppColorScheme dark;

  const AppThemeFamilyConfig({
    required this.name,
    required this.description,
    required this.light,
    required this.dark,
  });
}

class PersonalThemeDesign {
  final String id;
  final String name;
  final AppColorScheme light;
  final AppColorScheme dark;
  final DateTime createdAt;

  const PersonalThemeDesign({
    required this.id,
    required this.name,
    required this.light,
    required this.dark,
    required this.createdAt,
  });
}

class PersonalFontPair {
  final String id;
  final String name;
  final AppFontStyle headingFont;
  final AppFontStyle bodyFont;
  final DateTime createdAt;

  const PersonalFontPair({
    required this.id,
    required this.name,
    required this.headingFont,
    required this.bodyFont,
    required this.createdAt,
  });
}

class AppThemeConfig {
  final AppThemeFamily family;
  final ThemeModePreference themeModePreference;

  final AppFontStyle fontStyle;
  final AppFontPairPreset fontPairPreset;
  final AppTypographyMode typographyMode;
  final double textScaleFactor;

  final AppFontStyle customHeadingFont;
  final AppFontStyle customBodyFont;

  final AppColorScheme? customLightScheme;
  final AppColorScheme? customDarkScheme;

  const AppThemeConfig({
    required this.family,
    required this.themeModePreference,
    required this.fontStyle,
    required this.fontPairPreset,
    required this.typographyMode,
    required this.textScaleFactor,
    required this.customHeadingFont,
    required this.customBodyFont,
    this.customLightScheme,
    this.customDarkScheme,
  });

  static const double minTextScaleFactor = 0.85;
  static const double maxTextScaleFactor = 1.30;

  static const defaultConfig = AppThemeConfig(
    family: AppThemeFamily.tropicalBloom,
    themeModePreference: ThemeModePreference.system,
    fontStyle: AppFontStyle.cormorantGaramond,
    fontPairPreset: AppFontPairPreset.cormorantMontserrat,
    typographyMode: AppTypographyMode.singleFont,
    textScaleFactor: 1.0,
    customHeadingFont: AppFontStyle.playfairDisplay,
    customBodyFont: AppFontStyle.inter,
  );

  bool get useFontPair => typographyMode == AppTypographyMode.fontPair;

  bool get useCustomFontPair =>
      typographyMode == AppTypographyMode.customFontPair;

  AppFontPairConfig get fontPair => fontPairs[fontPairPreset]!;

  AppFontStyle get headingFont {
    if (useCustomFontPair) return customHeadingFont;
    if (useFontPair) return fontPair.headingFont;
    return fontStyle;
  }

  AppFontStyle get bodyFont {
    if (useCustomFontPair) return customBodyFont;
    if (useFontPair) return fontPair.bodyFont;
    return fontStyle;
  }

  AppThemeFamilyConfig get familyConfig => families[family]!;

  static const Map<AppFontPairPreset, AppFontPairConfig> fontPairs = {
    AppFontPairPreset.balletCardo: AppFontPairConfig(
      name: 'Ballet + Cardo',
      description: 'Editorial, elegant, poetic',
      headingFont: AppFontStyle.ballet,
      bodyFont: AppFontStyle.cardo,
    ),
    AppFontPairPreset.limelightVarelaRound: AppFontPairConfig(
      name: 'Limelight + Varela Round',
      description: 'Retro, friendly, clean',
      headingFont: AppFontStyle.limelight,
      bodyFont: AppFontStyle.varelaRound,
    ),
    AppFontPairPreset.bungeeRaleway: AppFontPairConfig(
      name: 'Bungee + Raleway',
      description: 'Bold, modern, confident',
      headingFont: AppFontStyle.bungee,
      bodyFont: AppFontStyle.raleway,
    ),
    AppFontPairPreset.playfairInter: AppFontPairConfig(
      name: 'Playfair + Inter',
      description: 'Premium, polished, readable',
      headingFont: AppFontStyle.playfairDisplay,
      bodyFont: AppFontStyle.inter,
    ),
    AppFontPairPreset.cormorantMontserrat: AppFontPairConfig(
      name: 'Cormorant + Montserrat',
      description: 'Soft, elegant, balanced',
      headingFont: AppFontStyle.cormorantGaramond,
      bodyFont: AppFontStyle.montserrat,
    ),
    AppFontPairPreset.pacificoPoppins: AppFontPairConfig(
      name: 'Pacifico + Poppins',
      description: 'Playful, creator-like, fresh',
      headingFont: AppFontStyle.pacifico,
      bodyFont: AppFontStyle.poppins,
    ),
    AppFontPairPreset.dancingRoboto: AppFontPairConfig(
      name: 'Dancing Script + Roboto',
      description: 'Personal, clean, casual',
      headingFont: AppFontStyle.dancingScript,
      bodyFont: AppFontStyle.roboto,
    ),
    AppFontPairPreset.greatVibesLato: AppFontPairConfig(
      name: 'Great Vibes + Lato',
      description: 'Romantic, airy, readable',
      headingFont: AppFontStyle.greatVibes,
      bodyFont: AppFontStyle.lato,
    ),
    AppFontPairPreset.satisfyRaleway: AppFontPairConfig(
      name: 'Satisfy + Raleway',
      description: 'Warm, social, modern',
      headingFont: AppFontStyle.satisfy,
      bodyFont: AppFontStyle.raleway,
    ),
    AppFontPairPreset.coder: AppFontPairConfig(
      name: 'Coder Mode',
      description: 'Technical, minimal, focused',
      headingFont: AppFontStyle.jetBrainsMono,
      bodyFont: AppFontStyle.spaceGrotesk,
    ),
    AppFontPairPreset.ironMan: AppFontPairConfig(
      name: 'Iron Tech',
      description: 'Futuristic, elite, engineered',
      headingFont: AppFontStyle.orbitron,
      bodyFont: AppFontStyle.inter,
    ),
    AppFontPairPreset.gymBro: AppFontPairConfig(
      name: 'Gym Bro',
      description: 'Strong, bold, high-energy',
      headingFont: AppFontStyle.bebasNeue,
      bodyFont: AppFontStyle.oswald,
    ),
    AppFontPairPreset.stoic: AppFontPairConfig(
      name: 'Stoic',
      description: 'Ancient, disciplined, timeless',
      headingFont: AppFontStyle.cinzel,
      bodyFont: AppFontStyle.cormorantGaramond,
    ),
    AppFontPairPreset.surfer: AppFontPairConfig(
      name: 'Surfer Boy',
      description: 'Relaxed, beachy, energetic',
      headingFont: AppFontStyle.permanentMarker,
      bodyFont: AppFontStyle.raleway,
    ),
  };

  static const Map<AppThemeFamily, AppThemeFamilyConfig> families = {
    AppThemeFamily.tropicalBloom: AppThemeFamilyConfig(
      name: 'Tropical Bloom',
      description: 'Juicy floral brights balanced with warm cream',
      light: AppColorScheme(
        name: 'Tropical Bloom Light',
        description: 'Blush, coral, peach and azalea',
        isDark: false,
        background: Color.fromARGB(255, 213, 251, 241),
        surface: Color.fromARGB(255, 250, 217, 226),
        card: Color.fromARGB(18, 254, 95, 185),
        softSurface: Color.fromARGB(107, 110, 244, 235),
        primary: Color.fromARGB(231, 250, 53, 125),
        secondary: Color.fromARGB(218, 244, 141, 174),
        pale: Color.fromARGB(219, 249, 191, 83),
        chip: Color.fromARGB(110, 78, 249, 226),
        border: Color.fromARGB(131, 105, 208, 215),
        text: Color.fromARGB(231, 250, 53, 125),
        mutedText: Color.fromARGB(255, 29, 186, 167),
        icon: Color.fromARGB(217, 249, 200, 103),
      ),
      dark: AppColorScheme(
        name: 'Tropical Bloom Dark',
        description: 'Deep blush, coral, peach and azalea',
        isDark: true,
        
        background: Color(0xFF090909),
        surface: Color(0xFF121212),
        card: Color(0xFF181818),

        primary: Color.fromARGB(231, 250, 53, 125),
        secondary: Color.fromARGB(218, 244, 141, 174),

        pale: Color(0xFF202020),
        chip: Color(0xFF262626),
        softSurface: Color(0xFF262626),
        border: Color.fromARGB(131, 105, 208, 215),

        text: Color(0xFFF5F5F5),
        mutedText: Color.fromARGB(255, 29, 186, 167),
        icon: Color.fromARGB(217, 249, 200, 103),
      ),
    ),
    AppThemeFamily.kawaiiPink: AppThemeFamilyConfig(
      name: 'Kawaii Pink',
      description: 'Verspielt, weich und freundlich',
      light: AppColorScheme(
        name: 'Kawaii Pink Light',
        description: 'Helles Tagesdesign',
        isDark: false,
        background: Color(0xFFFFEEF5),
        surface: Colors.white,
        card: Colors.white,
        primary: Color(0xFFFF5CAF),
        secondary: Color(0xFFFFAED4),
        pale: Color(0xFFFFF5FA),
        chip: Color(0xFFFFE4EF),
        softSurface: Color(0xFFFFE4EF),
        border: Color(0xFFFFC4DF),
        text: Color(0xFFFF5CAF),
        mutedText: Color(0xFF7B6B74),
        icon: Color(0xFF7B6B74),
      ),
      dark: AppColorScheme(
        name: 'Kawaii Pink Dark',
        description: 'Dunkles Nachtdesign',
        isDark: true,

        background: Color(0xFF090909),
        surface: Color(0xFF121212),
        card: Color(0xFF181818),

        primary: Color(0xFFFF7DC1),
        secondary: Color(0xFFFF5CAF),

        pale: Color(0xFF202020),
        chip: Color(0xFF262626),
        softSurface: Color(0xFF262626),
        border: Color(0xFF343434),

        text: Color(0xFFF5F5F5),
        mutedText: Color(0xFFB3B3B3),
        icon: Color(0xFFEAEAEA),
      ),
    ),
    AppThemeFamily.freshMint: AppThemeFamilyConfig(
      name: 'Fresh Mint',
      description: 'Clean, frisch und neutral',
      light: AppColorScheme(
        name: 'Fresh Mint Light',
        description: 'Helles Tagesdesign',
        isDark: false,
        background: Color(0xFFF7F9F8),
        surface: Colors.white,
        card: Colors.white,
        primary: Color(0xFF1D9B84),
        secondary: Color(0xFF7FD3C0),
        pale: Color(0xFFF0F3F2),
        chip: Color(0xFFE5EBE9),
        softSurface: Color(0xFFE5EBE9),
        border: Color(0xFFD4DDDA),
        text: Color(0xFF17211F),
        mutedText: Color(0xFF66706D),
        icon: Color(0xFF4B5653),
      ),

      dark: AppColorScheme(
        name: 'Fresh Mint Dark',
        description: 'Dunkles Nachtdesign',
        isDark: true,
        background: Color(0xFF0A0B0B),
        surface: Color(0xFF131515),
        card: Color(0xFF1A1D1C),
        primary: Color.fromARGB(255, 64, 163, 140),
        secondary: Color(0xFF1D9B84),
        pale: Color(0xFF232726),
        chip: Color(0xFF2B302F),
        softSurface: Color(0xFF2B302F),
        border: Color(0xFF3A403E),
        text: Color(0xFFF3F7F6),
        mutedText: Color(0xFFBAC5C2),
        icon: Color(0xFFDDE7E4),
      ),
    ),
    AppThemeFamily.oceanBlue: AppThemeFamilyConfig(
      name: 'Ocean Blue',
      description: 'Modern, ruhig und klar',
      light: AppColorScheme(
        name: 'Ocean Blue Light',
        description: 'Helles Tagesdesign',
        isDark: false,
        background: Color(0xFFF7F8FA),
        surface: Colors.white,
        card: Colors.white,
        primary: Color(0xFF4B6FD8),
        secondary: Color(0xFF9DB5FF),
        pale: Color(0xFFF0F2F5),
        chip: Color(0xFFE6EAF0),
        softSurface: Color(0xFFE6EAF0),
        border: Color(0xFFD5DCE5),
        text: Color(0xFF171B23),
        mutedText: Color(0xFF67707D),
        icon: Color(0xFF4C5563),
      ),

      dark: AppColorScheme(
        name: 'Ocean Blue Dark',
        description: 'Dunkles Nachtdesign',
        isDark: true,
        background: Color(0xFF0A0B0C),
        surface: Color(0xFF131519),
        card: Color(0xFF1A1D22),
        primary: Color(0xFF8CA8FF),
        secondary: Color(0xFF4B6FD8),
        pale: Color(0xFF23262C),
        chip: Color(0xFF2B3038),
        softSurface: Color(0xFF2B3038),
        border: Color(0xFF3A404A),
        text: Color(0xFFF4F6FA),
        mutedText: Color(0xFFBBC3D1),
        icon: Color(0xFFDCE3EF),
      ),
    ),
    AppThemeFamily.lavenderDream: AppThemeFamilyConfig(
      name: 'Lavender Dream',
      description: 'Sanft, kreativ und elegant',
      light: AppColorScheme(
        name: 'Lavender Dream Light',
        description: 'Helles Tagesdesign',
        isDark: false,
        background: Color(0xFFF8F7FA),
        surface: Colors.white,
        card: Colors.white,
        primary: Color(0xFF8C6AD9),
        secondary: Color(0xFFC7B5F3),
        pale: Color(0xFFF1EFF5),
        chip: Color(0xFFE7E2EE),
        softSurface: Color(0xFFE7E2EE),
        border: Color(0xFFD8D1E2),
        text: Color(0xFF1F1A27),
        mutedText: Color(0xFF6E6779),
        icon: Color(0xFF554F60),
      ),

      dark: AppColorScheme(
        name: 'Lavender Dream Dark',
        description: 'Dunkles Nachtdesign',
        isDark: true,
        background: Color(0xFF0A0A0B),
        surface: Color(0xFF141417),
        card: Color(0xFF1B1B20),
        primary: Color.fromARGB(255, 162, 124, 208),
        secondary: Color(0xFF8C6AD9),
        pale: Color(0xFF25242B),
        chip: Color(0xFF2E2C36),
        softSurface: Color(0xFF2E2C36),
        border: Color(0xFF3D3947),
        text: Color(0xFFF6F3FA),
        mutedText: Color(0xFFC2BBCD),
        icon: Color(0xFFE2DBEC),
      ),
    ),
    AppThemeFamily.warmSand: AppThemeFamilyConfig(
      name: 'Warm Sand',
      description: 'Natürlich, weich und traditionell',
      light: AppColorScheme(
        name: 'Warm Sand Light',
        description: 'Helles Tagesdesign',
        isDark: false,
        background: Color(0xFFFFF6EC),
        surface: Colors.white,
        card: Colors.white,
        primary: Color.fromARGB(255, 245, 166, 82),
        secondary: Color(0xFFF0C99F),
        pale: Color(0xFFFFFAF3),
        chip: Color(0xFFF7E7D6),
        softSurface: Color(0xFFF7E7D6),
        border: Color(0xFFEBD5BD),
        text: Color(0xFF9A5E2D),
        mutedText: Color(0xFF7B6D60),
        icon: Color(0xFF7B6D60),
      ),
      dark: AppColorScheme(
        name: 'Warm Sand Dark',
        description: 'Dunkles Nachtdesign',
        isDark: true,

        background: Color(0xFF090909),
        surface: Color(0xFF121212),
        card: Color(0xFF181818),

        primary: Color(0xFFE0A15F),
        secondary: Color(0xFFC47A3B),

        pale: Color(0xFF202020),
        chip: Color(0xFF262626),
        softSurface: Color(0xFF262626),
        border: Color(0xFF343434),

        text: Color(0xFFF5F5F5),
        mutedText: Color(0xFFB3B3B3),
        icon: Color(0xFFEAEAEA),
      ),
    ),
    AppThemeFamily.classicRose: AppThemeFamilyConfig(
      name: 'Classic Rose',
      description: 'Klassisch, warm und feminin',
      light: AppColorScheme(
        name: 'Classic Rose Light',
        description: 'Helles Tagesdesign',
        isDark: false,
        background: Color(0xFFFAF7F7),
        surface: Colors.white,
        card: Colors.white,
        primary: Color(0xFFB95767),
        secondary: Color(0xFFD9909B),
        pale: Color(0xFFF5EEEE),
        chip: Color(0xFFF0E3E5),
        softSurface: Color(0xFFF0E3E5),
        border: Color(0xFFE4D0D3),
        text: Color(0xFF24191B),
        mutedText: Color(0xFF746366),
        icon: Color(0xFF5E4F52),
      ),
      dark: AppColorScheme(
        name: 'Classic Rose Dark',
        description: 'Dunkles Nachtdesign',
        isDark: true,
        background: Color(0xFF0B0B0C),
        surface: Color(0xFF141416),
        card: Color(0xFF1B1B1E),
        primary: Color(0xFFE18494),
        secondary: Color(0xFFB95767),
        pale: Color(0xFF242126),
        chip: Color(0xFF2B262B),
        softSurface: Color(0xFF2B262B),
        border: Color(0xFF3A3338),
        text: Color(0xFFF7F2F3),
        mutedText: Color(0xFFC6B7BB),
        icon: Color(0xFFE7DADF),
      ),
    ),





    AppThemeFamily.islandPastels: AppThemeFamilyConfig(
      name: 'Island Pastels',
      description: 'Airy island pastels with fresh blue and soft orchid',
      light: AppColorScheme(
        name: 'Island Pastels Light',
        description: 'Helles Tagesdesign',
        isDark: false,
        background: Color(0xFFF5FCFF),
        surface: Colors.white,
        softSurface: Color(0xFFE1F6FF),
        card: Colors.white,
        primary: Color(0xFFD463A1),
        secondary: Color(0xFF72C7F4),
        pale: Color(0xFFFFE7C7),
        chip: Color(0xFFDDF5FF),
        border: Color(0xFFD3EAF2),
        text: Color(0xFF384952),
        mutedText: Color(0xFF6A7B83),
        icon: Color(0xFFD463A1),
      ),
      dark: AppColorScheme(
        name: 'Island Pastels Dark',
        description: 'Dunkles Nachtdesign',
        isDark: true,
        background: Color(0xFF081015),
        surface: Color(0xFF101B21),
        softSurface: Color(0xFF17313C),
        card: Color(0xFF14242B),
        primary: Color(0xFFD463A1),
        secondary: Color(0xFF72C7F4),
        pale: Color(0xFF26343A),
        chip: Color(0xFF1F3B47),
        border: Color(0xFF314C58),
        text: Color(0xFFF3FBFF),
        mutedText: Color(0xFFB8CCD5),
        icon: Color(0xFFEEC7A0),
      ),
    ),

    AppThemeFamily.custom: AppThemeFamilyConfig(
      name: 'Custom',
      description: 'Eigenes Design',
      light: AppColorScheme(
        name: 'Custom Light',
        description: 'Eigenes helles Design',
        isDark: false,
        background: Color(0xFFFFEEF5),
        surface: Colors.white,
        card: Colors.white,
        primary: Color(0xFFFF5CAF),
        secondary: Color(0xFFFFAED4),
        pale: Color(0xFFFFF5FA),
        chip: Color(0xFFFFE4EF),
        softSurface: Color(0xFFFFE4EF),
        border: Color(0xFFFFC4DF),
        text: Color(0xFFFF5CAF),
        mutedText: Color(0xFF7B6B74),
        icon: Color(0xFF7B6B74),
      ),
      dark: AppColorScheme(
        name: 'Custom Dark',
        description: 'Eigenes dunkles Design',
        isDark: true,
        background: Color(0xFF0D1020),
        surface: Color(0xFF151A2F),
        card: Color(0xFF1B223A),
        primary: Color(0xFF8EA2FF),
        secondary: Color(0xFF3D4C93),
        pale: Color(0xFF20284A),
        chip: Color(0xFF28315A),
        softSurface: Color(0xFF28315A),
        border: Color(0xFF343C66),
        text: Color(0xFFF2F4FF),
        mutedText: Color(0xFFAAB0D0),
        icon: Color(0xFFC4CAEA),
      ),
    ),
  };
}