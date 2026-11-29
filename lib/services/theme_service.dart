import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '/core/design/app_colors.dart';
import '/core/design/app_text.dart';
import '/models/app_theme.dart';

class ThemeService extends ChangeNotifier {
  static const String backgroundPresetDefaultPerScreen = 'default_per_screen';
  static const String backgroundPresetLiquidPink = 'liquid_pink';
  static const String backgroundPresetMyPractices = 'my_practices';
  static const String backgroundPresetExplore = 'explore';
  static const String backgroundPresetMyProfile = 'my_profile';
  static const String backgroundPresetFollowing = 'following';

  AppThemeConfig _config = AppThemeConfig.defaultConfig;
  Brightness _platformBrightness = Brightness.light;

  AppVisualMode _visualMode = AppVisualMode.ninetiesCaliAesthetic;

  bool _backgroundPhotosEnabled = true;
  bool _glassEffectsEnabled = true;
  String _backgroundPresetId = backgroundPresetDefaultPerScreen;
  String? _customBackgroundImagePath;

  String _userDisplayName = '';
  bool _initialSetupCompleted = false;

  AppVisualMode get visualMode => _visualMode;
  bool get isNinetiesCaliAesthetic =>
      _visualMode == AppVisualMode.ninetiesCaliAesthetic;

  bool get isPolishedPinkShojo =>
      _visualMode == AppVisualMode.polishedPinkShojo;

  bool get isClassicThemeMode =>
      _visualMode == AppVisualMode.classicThemes ||
      _visualMode == AppVisualMode.standard;

  bool get locksDesignCustomization => !isClassicThemeMode;

  bool get initialSetupCompleted => _initialSetupCompleted;

  String get userDisplayName => _userDisplayName;
  bool get hasUserDisplayName => _userDisplayName.trim().isNotEmpty;
  String get greetingName => _userDisplayName.trim();

  void updateUserDisplayName(String value) {
    final cleanName = value.trim();
    if (_userDisplayName == cleanName) return;

    _userDisplayName = cleanName;
    notifyListeners();
  }

  void completeInitialSetup() {
    if (_initialSetupCompleted) return;

    _initialSetupCompleted = true;
    notifyListeners();
  }

  void saveInitialSetup({
    required String displayName,
    required String practiceSingular,
    required String practicePlural,
  }) {
    final cleanName = displayName.trim();
    final cleanSingular = practiceSingular.trim().isEmpty
        ? 'Practice'
        : practiceSingular.trim();
    final cleanPlural = practicePlural.trim().isEmpty
        ? '${cleanSingular}s'
        : practicePlural.trim();

    var changed = false;

    if (_userDisplayName != cleanName) {
      _userDisplayName = cleanName;
      changed = true;
    }

    if (_practiceSingular != cleanSingular || _practicePlural != cleanPlural) {
      _practiceSingular = cleanSingular;
      _practicePlural = cleanPlural;
      changed = true;
    }

    if (!_initialSetupCompleted) {
      _initialSetupCompleted = true;
      changed = true;
    }

    if (changed) notifyListeners();
  }

  bool get backgroundPhotosEnabled {
    if (isNinetiesCaliAesthetic) return false;
    if (isPolishedPinkShojo) return true;
    return _backgroundPhotosEnabled;
  }

  bool get glassEffectsPreferenceEnabled {
    if (isNinetiesCaliAesthetic) return false;
    if (isPolishedPinkShojo) return true;
    return _glassEffectsEnabled;
  }

  String get backgroundPresetId {
    if (isNinetiesCaliAesthetic) return backgroundPresetDefaultPerScreen;
    if (isPolishedPinkShojo) return backgroundPresetLiquidPink;
    return _backgroundPresetId;
  }

  String? get customBackgroundImagePath {
    if (locksDesignCustomization) return null;
    return _customBackgroundImagePath;
  }

  bool get glassEffectsEnabled {
    if (isNinetiesCaliAesthetic) return false;
    if (isPolishedPinkShojo) return true;
    return _backgroundPhotosEnabled && _glassEffectsEnabled;
  }

  void updateVisualMode(AppVisualMode value) {
    final normalizedValue = value == AppVisualMode.standard
        ? AppVisualMode.classicThemes
        : value;

    if (_visualMode == normalizedValue) return;

    _visualMode = normalizedValue;

    if (normalizedValue == AppVisualMode.classicThemes) {
      _backgroundPhotosEnabled = false;
      _glassEffectsEnabled = false;
      _backgroundPresetId = backgroundPresetDefaultPerScreen;
      _customBackgroundImagePath = null;

      _config = AppThemeConfig(
        family: AppThemeFamily.kawaiiPink,
        themeModePreference: ThemeModePreference.light,
        fontStyle: _config.fontStyle,
        fontPairPreset: _config.fontPairPreset,
        typographyMode: _config.typographyMode,
        textScaleFactor: _config.textScaleFactor,
        customHeadingFont: _config.customHeadingFont,
        customBodyFont: _config.customBodyFont,
        customLightScheme: _config.customLightScheme,
        customDarkScheme: _config.customDarkScheme,
      );
    }

    _applyTheme();
  }

  void updateBackgroundPhotosEnabled(bool value) {
    if (locksDesignCustomization) return;
    if (_backgroundPhotosEnabled == value) return;

    _backgroundPhotosEnabled = value;
    notifyListeners();
  }

  void updateGlassEffectsEnabled(bool value) {
    if (locksDesignCustomization) return;
    if (_glassEffectsEnabled == value) return;

    _glassEffectsEnabled = value;
    notifyListeners();
  }

  void updateBackgroundPresetId(String value) {
    if (locksDesignCustomization) return;
    if (_backgroundPresetId == value) return;

    _backgroundPresetId = value;
    notifyListeners();
  }

  void updateCustomBackgroundImagePath(String? path) {
    if (locksDesignCustomization) return;
    final cleanPath = path?.trim();
    final nextPath = cleanPath == null || cleanPath.isEmpty ? null : cleanPath;

    if (_customBackgroundImagePath == nextPath) return;

    _customBackgroundImagePath = nextPath;
    notifyListeners();
  }

  void clearCustomBackgroundImage() {
    updateCustomBackgroundImagePath(null);
  }

  String _practiceSingular = 'Practice';
  String _practicePlural = 'Practices';

  final List<PersonalThemeDesign> _personalDesigns = [];
  final List<PersonalFontPair> _personalFontPairs = [];

  static const String _prefsPrefix = 'fgs_theme_service_v2';
  static const String _keyVisualMode = 'visual_mode';
  static const String _keyInitialSetupCompleted = 'initial_setup_completed';
  static const String _keyUserDisplayName = 'user_display_name';
  static const String _keyPracticeSingular = 'practice_singular';
  static const String _keyPracticePlural = 'practice_plural';
  static const String _keyBackgroundPhotosEnabled = 'background_photos_enabled';
  static const String _keyGlassEffectsEnabled = 'glass_effects_enabled';
  static const String _keyBackgroundPresetId = 'background_preset_id';
  static const String _keyCustomBackgroundImagePath = 'custom_background_image_path';
  static const String _keyTextScaleFactor = 'text_scale_factor';
  static const String _keyThemeFamily = 'theme_family';
  static const String _keyThemeModePreference = 'theme_mode_preference';
  static const String _keyFontStyle = 'font_style';
  static const String _keyFontPairPreset = 'font_pair_preset';
  static const String _keyTypographyMode = 'typography_mode';
  static const String _keyCustomHeadingFont = 'custom_heading_font';
  static const String _keyCustomBodyFont = 'custom_body_font';

  bool _settingsLoaded = false;
  bool _isLoadingPersistedSettings = false;
  bool get settingsLoaded => _settingsLoaded;

  ThemeService() {
    _applyTheme();
  }

  String _prefKey(String key) => '$_prefsPrefix:$key';

  T _enumFromName<T extends Enum>(List<T> values, String? name, T fallback) {
    if (name == null || name.trim().isEmpty) return fallback;
    for (final value in values) {
      if (value.name == name) return value;
    }
    return fallback;
  }

  Future<void> loadPersistedSettings() async {
    if (_settingsLoaded || _isLoadingPersistedSettings) return;
    _isLoadingPersistedSettings = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _prefKey;

      final savedMode = _enumFromName<AppVisualMode>(
        AppVisualMode.values,
        prefs.getString(key(_keyVisualMode)),
        _visualMode,
      );
      _visualMode = savedMode == AppVisualMode.standard
          ? AppVisualMode.classicThemes
          : savedMode;

      _initialSetupCompleted =
          prefs.getBool(key(_keyInitialSetupCompleted)) ?? _initialSetupCompleted;
      _userDisplayName =
          prefs.getString(key(_keyUserDisplayName)) ?? _userDisplayName;
      _practiceSingular =
          prefs.getString(key(_keyPracticeSingular)) ?? _practiceSingular;
      _practicePlural = prefs.getString(key(_keyPracticePlural)) ?? _practicePlural;
      _backgroundPhotosEnabled =
          prefs.getBool(key(_keyBackgroundPhotosEnabled)) ?? _backgroundPhotosEnabled;
      _glassEffectsEnabled =
          prefs.getBool(key(_keyGlassEffectsEnabled)) ?? _glassEffectsEnabled;
      _backgroundPresetId =
          prefs.getString(key(_keyBackgroundPresetId)) ?? _backgroundPresetId;
      _customBackgroundImagePath = prefs.getString(key(_keyCustomBackgroundImagePath));

      final textScaleFactor =
          (prefs.getDouble(key(_keyTextScaleFactor)) ?? _config.textScaleFactor)
              .clamp(
                AppThemeConfig.minTextScaleFactor,
                AppThemeConfig.maxTextScaleFactor,
              )
              .toDouble();

      _config = AppThemeConfig(
        family: _enumFromName(
          AppThemeFamily.values,
          prefs.getString(key(_keyThemeFamily)),
          _config.family,
        ),
        themeModePreference: _enumFromName(
          ThemeModePreference.values,
          prefs.getString(key(_keyThemeModePreference)),
          _config.themeModePreference,
        ),
        fontStyle: _enumFromName(
          AppFontStyle.values,
          prefs.getString(key(_keyFontStyle)),
          _config.fontStyle,
        ),
        fontPairPreset: _enumFromName(
          AppFontPairPreset.values,
          prefs.getString(key(_keyFontPairPreset)),
          _config.fontPairPreset,
        ),
        typographyMode: _enumFromName(
          AppTypographyMode.values,
          prefs.getString(key(_keyTypographyMode)),
          _config.typographyMode,
        ),
        textScaleFactor: textScaleFactor,
        customHeadingFont: _enumFromName(
          AppFontStyle.values,
          prefs.getString(key(_keyCustomHeadingFont)),
          _config.customHeadingFont,
        ),
        customBodyFont: _enumFromName(
          AppFontStyle.values,
          prefs.getString(key(_keyCustomBodyFont)),
          _config.customBodyFont,
        ),
        customLightScheme: _config.customLightScheme,
        customDarkScheme: _config.customDarkScheme,
      );
    } finally {
      _isLoadingPersistedSettings = false;
      _settingsLoaded = true;
      _applyTheme();
    }
  }

  Future<void> _savePersistedSettings() async {
    if (_isLoadingPersistedSettings) return;

    final prefs = await SharedPreferences.getInstance();
    final key = _prefKey;

    await prefs.setString(key(_keyVisualMode), _visualMode.name);
    await prefs.setBool(key(_keyInitialSetupCompleted), _initialSetupCompleted);
    await prefs.setString(key(_keyUserDisplayName), _userDisplayName);
    await prefs.setString(key(_keyPracticeSingular), _practiceSingular);
    await prefs.setString(key(_keyPracticePlural), _practicePlural);
    await prefs.setBool(key(_keyBackgroundPhotosEnabled), _backgroundPhotosEnabled);
    await prefs.setBool(key(_keyGlassEffectsEnabled), _glassEffectsEnabled);
    await prefs.setString(key(_keyBackgroundPresetId), _backgroundPresetId);

    final customPath = _customBackgroundImagePath;
    if (customPath == null || customPath.trim().isEmpty) {
      await prefs.remove(key(_keyCustomBackgroundImagePath));
    } else {
      await prefs.setString(key(_keyCustomBackgroundImagePath), customPath);
    }

    await prefs.setDouble(key(_keyTextScaleFactor), _config.textScaleFactor);
    await prefs.setString(key(_keyThemeFamily), _config.family.name);
    await prefs.setString(
      key(_keyThemeModePreference),
      _config.themeModePreference.name,
    );
    await prefs.setString(key(_keyFontStyle), _config.fontStyle.name);
    await prefs.setString(key(_keyFontPairPreset), _config.fontPairPreset.name);
    await prefs.setString(key(_keyTypographyMode), _config.typographyMode.name);
    await prefs.setString(key(_keyCustomHeadingFont), _config.customHeadingFont.name);
    await prefs.setString(key(_keyCustomBodyFont), _config.customBodyFont.name);
  }

  AppThemeConfig get config => _config;

  Brightness get effectiveBrightness {
    switch (_config.themeModePreference) {
      case ThemeModePreference.light:
        return Brightness.light;
      case ThemeModePreference.dark:
        return Brightness.dark;
      case ThemeModePreference.system:
        return _platformBrightness;
    }
  }

  bool get isDarkMode => effectiveBrightness == Brightness.dark;

  AppColorScheme get colors {
    if (isPolishedPinkShojo) return _lockedPolishedPinkScheme;

    if (_config.family == AppThemeFamily.custom) {
      if (isDarkMode) {
        return _config.customDarkScheme ??
            AppThemeConfig.families[AppThemeFamily.custom]!.dark;
      }

      return _config.customLightScheme ??
          AppThemeConfig.families[AppThemeFamily.custom]!.light;
    }

    final familyConfig = _config.familyConfig;
    return isDarkMode ? familyConfig.dark : familyConfig.light;
  }

  AppColorScheme get _lockedPolishedPinkScheme =>
      AppThemeConfig.families[AppThemeConfig.defaultConfig.family]!.light;

  Color get themeColor => isNinetiesCaliAesthetic
      ? const Color(0xFFFF3B8D)
      : isPolishedPinkShojo
          ? _lockedPolishedPinkScheme.primary
          : colors.primary;
  Color get backgroundColor => isNinetiesCaliAesthetic
      ? const Color(0xFFFFB8D8)
      : isPolishedPinkShojo
          ? _lockedPolishedPinkScheme.background
          : colors.background;
  Color get surfaceColor => isNinetiesCaliAesthetic
      ? const Color(0xFFFFFBF6)
      : isPolishedPinkShojo
          ? _lockedPolishedPinkScheme.surface
          : colors.surface;
  Color get cardColor => isNinetiesCaliAesthetic
      ? const Color(0xFFFFFBF6)
      : isPolishedPinkShojo
          ? _lockedPolishedPinkScheme.card
          : colors.card;
  Color get textColor => isNinetiesCaliAesthetic
      ? const Color(0xFF141124)
      : isPolishedPinkShojo
          ? _lockedPolishedPinkScheme.text
          : colors.text;
  Color get mutedTextColor => isNinetiesCaliAesthetic
      ? const Color(0xFF4C4661)
      : isPolishedPinkShojo
          ? _lockedPolishedPinkScheme.mutedText
          : colors.mutedText;
  Color get borderColor => isNinetiesCaliAesthetic
      ? const Color(0xFF1B1826)
      : isPolishedPinkShojo
          ? _lockedPolishedPinkScheme.border
          : colors.border;
  Color get iconColor => isNinetiesCaliAesthetic
      ? const Color(0xFFFF3B8D)
      : isPolishedPinkShojo
          ? _lockedPolishedPinkScheme.icon
          : colors.icon;
  Color get softSurfaceColor => isNinetiesCaliAesthetic
      ? const Color(0xFFFFD9EA)
      : isPolishedPinkShojo
          ? _lockedPolishedPinkScheme.softSurface
          : colors.softSurface;

  Color get solidCardColor {
    if (isNinetiesCaliAesthetic) return const Color(0xFFFFFBF6);
    if (isPolishedPinkShojo) {
      return Color.alphaBlend(
        _lockedPolishedPinkScheme.card,
        _lockedPolishedPinkScheme.surface,
      );
    }
    return Color.alphaBlend(colors.card, colors.surface);
  }

  Color get solidSurfaceColor {
    if (isNinetiesCaliAesthetic) return const Color(0xFFFFFBF6);
    if (isPolishedPinkShojo) {
      return Color.alphaBlend(
        _lockedPolishedPinkScheme.surface,
        _lockedPolishedPinkScheme.background,
      );
    }
    return Color.alphaBlend(colors.surface, colors.background);
  }

  Color get solidSoftSurfaceColor {
    if (isNinetiesCaliAesthetic) return const Color(0xFFFFD9EA);
    if (isPolishedPinkShojo) {
      return Color.alphaBlend(
        _lockedPolishedPinkScheme.softSurface,
        _lockedPolishedPinkScheme.surface,
      );
    }
    return Color.alphaBlend(colors.softSurface, colors.surface);
  }

  Color get photoTextColor {
    return backgroundPhotosEnabled ? Colors.white : textColor;
  }

  Color get photoMutedTextColor {
    return backgroundPhotosEnabled
        ? Colors.white.withValues(alpha: 0.84)
        : mutedTextColor;
  }

  Color get photoIconColor {
    return backgroundPhotosEnabled ? Colors.white : themeColor;
  }

  Color get adaptiveTextColor {
    return isNinetiesCaliAesthetic ? textColor : (glassEffectsEnabled ? Colors.white : textColor);
  }

  Color get adaptiveMutedTextColor {
    return isNinetiesCaliAesthetic
        ? mutedTextColor
        : glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.82)
            : mutedTextColor;
  }

  Color get adaptiveCardColor {
    return isNinetiesCaliAesthetic
        ? solidCardColor
        : glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.14)
            : cardColor;
  }

  Color get adaptiveBorderColor {
    return isNinetiesCaliAesthetic
        ? borderColor
        : glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.26)
            : borderColor;
  }

  // Polished Pink Shōjo is intentionally locked to one editorial font pair.
  // Headings use Great Vibes, body/interface text uses Cardo. This keeps the
  // mode visually independent from Classic Themes and prevents user typography
  // settings from leaking into the locked pink UI.
  AppFontStyle get fontStyle => isNinetiesCaliAesthetic
      ? AppFontStyle.jetBrainsMono
      : isPolishedPinkShojo
          ? AppFontStyle.cardo
          : _config.fontStyle;

  AppFontStyle get headingFontStyle => isNinetiesCaliAesthetic
      ? AppFontStyle.jetBrainsMono
      : isPolishedPinkShojo
          ? AppFontStyle.greatVibes
          : _config.headingFont;

  AppFontStyle get bodyFontStyle => isNinetiesCaliAesthetic
      ? AppFontStyle.jetBrainsMono
      : isPolishedPinkShojo
          ? AppFontStyle.cardo
          : _config.bodyFont;

  AppFontPairPreset get fontPairPreset => isPolishedPinkShojo
      ? AppFontPairPreset.balletCardo
      : _config.fontPairPreset;
  AppTypographyMode get typographyMode => isPolishedPinkShojo
      ? AppTypographyMode.fontPair
      : _config.typographyMode;

  AppFontStyle get customHeadingFont => _config.customHeadingFont;
  AppFontStyle get customBodyFont => _config.customBodyFont;

  double get textScaleFactor => _config.textScaleFactor;
  ThemeModePreference get themeModePreference => locksDesignCustomization
      ? ThemeModePreference.light
      : _config.themeModePreference;

  String get practiceSingular => _practiceSingular;
  String get practicePlural => _practicePlural;

  List<PersonalThemeDesign> get personalDesigns =>
      List.unmodifiable(_personalDesigns);

  List<PersonalFontPair> get personalFontPairs =>
      List.unmodifiable(_personalFontPairs);

      String get practiceDescriptionPlural {
  return _practicePlural.toLowerCase();
  
}

  void updatePracticeTerms({
    required String singular,
    required String plural,
  }) {
    final cleanSingular = singular.trim().isEmpty ? 'Practice' : singular.trim();
    final cleanPlural = plural.trim().isEmpty ? '${cleanSingular}s' : plural.trim();

    if (_practiceSingular == cleanSingular && _practicePlural == cleanPlural) {
      return;
    }

    _practiceSingular = cleanSingular;
    _practicePlural = cleanPlural;
    notifyListeners();
  }


  void updatePlatformBrightness(Brightness brightness) {
    if (_platformBrightness == brightness) return;

    _platformBrightness = brightness;
    _applyTheme();
  }

  void updateThemeFamily(AppThemeFamily family) {
    if (locksDesignCustomization) return;
    _config = AppThemeConfig(
      family: family,
      themeModePreference: _config.themeModePreference,
      fontStyle: _config.fontStyle,
      fontPairPreset: _config.fontPairPreset,
      typographyMode: _config.typographyMode,
      textScaleFactor: _config.textScaleFactor,
      customHeadingFont: _config.customHeadingFont,
      customBodyFont: _config.customBodyFont,
      customLightScheme: _config.customLightScheme,
      customDarkScheme: _config.customDarkScheme,
    );

    _applyTheme();
  }

  void updateThemeModePreference(ThemeModePreference preference) {
    if (locksDesignCustomization) return;
    _config = AppThemeConfig(
      family: _config.family,
      themeModePreference: preference,
      fontStyle: _config.fontStyle,
      fontPairPreset: _config.fontPairPreset,
      typographyMode: _config.typographyMode,
      textScaleFactor: _config.textScaleFactor,
      customHeadingFont: _config.customHeadingFont,
      customBodyFont: _config.customBodyFont,
      customLightScheme: _config.customLightScheme,
      customDarkScheme: _config.customDarkScheme,
    );

    _applyTheme();
  }

  PersonalThemeDesign savePersonalDesign({
    required String name,
    required Color primary,
    required Color background,
    required Color card,
    required Color text,
    required Color softSurface,
  }) {
    final cleanName = name.trim().isEmpty
        ? 'Eigenes Design ${_personalDesigns.length + 1}'
        : name.trim();

    final now = DateTime.now();
    final id = '${now.microsecondsSinceEpoch}';

    final lightScheme = _buildCustomColorScheme(
      darkMode: false,
      name: '$cleanName Light',
      description: 'Eigenes helles Design',
      primary: primary,
      background: background,
      card: card,
      text: text,
      softSurface: softSurface,
    );

    final darkScheme = _buildCustomColorScheme(
      darkMode: true,
      name: '$cleanName Dark',
      description: 'Eigenes dunkles Design',
      primary: primary,
      background: background,
      card: card,
      text: text,
      softSurface: softSurface,
    );

    final design = PersonalThemeDesign(
      id: id,
      name: cleanName,
      light: lightScheme,
      dark: darkScheme,
      createdAt: now,
    );

    _personalDesigns.insert(0, design);

    _config = AppThemeConfig(
      family: AppThemeFamily.custom,
      themeModePreference: _config.themeModePreference,
      fontStyle: _config.fontStyle,
      fontPairPreset: _config.fontPairPreset,
      typographyMode: _config.typographyMode,
      textScaleFactor: _config.textScaleFactor,
      customHeadingFont: _config.customHeadingFont,
      customBodyFont: _config.customBodyFont,
      customLightScheme: lightScheme,
      customDarkScheme: darkScheme,
    );

    _applyTheme();
    return design;
  }

  void applyPersonalDesign(PersonalThemeDesign design) {
    if (locksDesignCustomization) return;
    _config = AppThemeConfig(
      family: AppThemeFamily.custom,
      themeModePreference: _config.themeModePreference,
      fontStyle: _config.fontStyle,
      fontPairPreset: _config.fontPairPreset,
      typographyMode: _config.typographyMode,
      textScaleFactor: _config.textScaleFactor,
      customHeadingFont: _config.customHeadingFont,
      customBodyFont: _config.customBodyFont,
      customLightScheme: design.light,
      customDarkScheme: design.dark,
    );

    _applyTheme();
  }



  void updatePersonalDesign({
    required String id,
    required String name,
    required Color primary,
    required Color background,
    required Color card,
    required Color text,
    required Color softSurface,
  }) {
    final index = _personalDesigns.indexWhere((design) => design.id == id);
    if (index < 0) return;

    final cleanName = name.trim().isEmpty ? _personalDesigns[index].name : name.trim();

    final lightScheme = _buildCustomColorScheme(
      darkMode: false,
      name: '$cleanName Light',
      description: 'Eigenes helles Design',
      primary: primary,
      background: background,
      card: card,
      text: text,
      softSurface: softSurface,
    );

    final darkScheme = _buildCustomColorScheme(
      darkMode: true,
      name: '$cleanName Dark',
      description: 'Eigenes dunkles Design',
      primary: primary,
      background: background,
      card: card,
      text: text,
      softSurface: softSurface,
    );

    final updated = PersonalThemeDesign(
      id: id,
      name: cleanName,
      light: lightScheme,
      dark: darkScheme,
      createdAt: _personalDesigns[index].createdAt,
    );

    _personalDesigns[index] = updated;

    if (_config.family == AppThemeFamily.custom) {
      _config = AppThemeConfig(
        family: AppThemeFamily.custom,
        themeModePreference: _config.themeModePreference,
        fontStyle: _config.fontStyle,
        fontPairPreset: _config.fontPairPreset,
        typographyMode: _config.typographyMode,
        textScaleFactor: _config.textScaleFactor,
        customHeadingFont: _config.customHeadingFont,
        customBodyFont: _config.customBodyFont,
        customLightScheme: lightScheme,
        customDarkScheme: darkScheme,
      );
      _applyTheme();
      return;
    }

    notifyListeners();
  }

  void deletePersonalDesign(String id) {
    if (locksDesignCustomization) return;
    _personalDesigns.removeWhere((design) => design.id == id);
    notifyListeners();
  }

  PersonalFontPair savePersonalFontPair({
    required String name,
    required AppFontStyle headingFont,
    required AppFontStyle bodyFont,
  }) {
    final cleanName = name.trim().isEmpty
        ? 'Eigenes Font-Pair ${_personalFontPairs.length + 1}'
        : name.trim();

    final now = DateTime.now();

    final fontPair = PersonalFontPair(
      id: '${now.microsecondsSinceEpoch}',
      name: cleanName,
      headingFont: headingFont,
      bodyFont: bodyFont,
      createdAt: now,
    );

    _personalFontPairs.insert(0, fontPair);

    updateCustomFontPair(
      headingFont: headingFont,
      bodyFont: bodyFont,
    );

    return fontPair;
  }

  void applyPersonalFontPair(PersonalFontPair fontPair) {
    if (locksDesignCustomization) return;
    updateCustomFontPair(
      headingFont: fontPair.headingFont,
      bodyFont: fontPair.bodyFont,
    );
  }

  void deletePersonalFontPair(String id) {
    if (locksDesignCustomization) return;
    _personalFontPairs.removeWhere((fontPair) => fontPair.id == id);
    notifyListeners();
  }

  void updateCustomTheme({
    required bool darkMode,
    required Color primary,
    required Color background,
    required Color card,
    required Color text,
    required Color softSurface,
  }) {
    if (locksDesignCustomization) return;
    final scheme = _buildCustomColorScheme(
      darkMode: darkMode,
      name: darkMode ? 'Custom Dark' : 'Custom Light',
      description: darkMode
          ? 'Eigenes dunkles Design'
          : 'Eigenes helles Design',
      primary: primary,
      background: background,
      card: card,
    text: text,
      softSurface: softSurface,
    );

    _config = AppThemeConfig(
      family: AppThemeFamily.custom,
      themeModePreference: _config.themeModePreference,
      fontStyle: _config.fontStyle,
      fontPairPreset: _config.fontPairPreset,
      typographyMode: _config.typographyMode,
      textScaleFactor: _config.textScaleFactor,
      customHeadingFont: _config.customHeadingFont,
      customBodyFont: _config.customBodyFont,
      customLightScheme: darkMode ? _config.customLightScheme : scheme,
      customDarkScheme: darkMode ? scheme : _config.customDarkScheme,
    );

    _applyTheme();
  }

  AppColorScheme _buildCustomColorScheme({
    required bool darkMode,
    required String name,
    required String description,
    required Color primary,
    required Color background,
    required Color card,
    required Color text,
    required Color softSurface,
  }) {
    final borderBase = _readableBorderColor(
      isDark: darkMode,
      text: text,
      softSurface: softSurface,
    );

    final mutedText = Color.lerp(text, background, darkMode ? 0.34 : 0.42)!;

    return AppColorScheme(
      name: name,
      description: description,
      isDark: darkMode,
      background: background,
      surface: softSurface,
      softSurface: softSurface,
      card: card,
      primary: primary,
      text: text,
      secondary: Color.lerp(primary, card, 0.28)!,
      pale: Color.lerp(softSurface, background, 0.35)!,
      chip: softSurface,
      border: borderBase,
      mutedText: mutedText,
      icon: text,
    );
  }

  Color _readableBorderColor({
    required bool isDark,
    required Color text,
    required Color softSurface,
  }) {
    final mixAmount = isDark ? 0.34 : 0.28;
    return Color.lerp(softSurface, text, mixAmount)!;
  }

  void updateFontStyle(AppFontStyle fontStyle) {
    if (locksDesignCustomization) return;
    _config = AppThemeConfig(
      family: _config.family,
      themeModePreference: _config.themeModePreference,
      fontStyle: fontStyle,
      fontPairPreset: _config.fontPairPreset,
      typographyMode: AppTypographyMode.singleFont,
      textScaleFactor: _config.textScaleFactor,
      customHeadingFont: _config.customHeadingFont,
      customBodyFont: _config.customBodyFont,
      customLightScheme: _config.customLightScheme,
      customDarkScheme: _config.customDarkScheme,
    );

    notifyListeners();
  }

  void updateFontPair(AppFontPairPreset preset) {
    if (locksDesignCustomization) return;
    _config = AppThemeConfig(
      family: _config.family,
      themeModePreference: _config.themeModePreference,
      fontStyle: _config.fontStyle,
      fontPairPreset: preset,
      typographyMode: AppTypographyMode.fontPair,
      textScaleFactor: _config.textScaleFactor,
      customHeadingFont: _config.customHeadingFont,
      customBodyFont: _config.customBodyFont,
      customLightScheme: _config.customLightScheme,
      customDarkScheme: _config.customDarkScheme,
    );

    notifyListeners();
  }

  void updateCustomFontPair({
    required AppFontStyle headingFont,
    required AppFontStyle bodyFont,
  }) {
    if (locksDesignCustomization) return;
    _config = AppThemeConfig(
      family: _config.family,
      themeModePreference: _config.themeModePreference,
      fontStyle: _config.fontStyle,
      fontPairPreset: _config.fontPairPreset,
      typographyMode: AppTypographyMode.customFontPair,
      textScaleFactor: _config.textScaleFactor,
      customHeadingFont: headingFont,
      customBodyFont: bodyFont,
      customLightScheme: _config.customLightScheme,
      customDarkScheme: _config.customDarkScheme,
    );

    notifyListeners();
  }

  void updateTypographyMode(AppTypographyMode mode) {
    if (locksDesignCustomization) return;
    _config = AppThemeConfig(
      family: _config.family,
      themeModePreference: _config.themeModePreference,
      fontStyle: _config.fontStyle,
      fontPairPreset: _config.fontPairPreset,
      typographyMode: mode,
      textScaleFactor: _config.textScaleFactor,
      customHeadingFont: _config.customHeadingFont,
      customBodyFont: _config.customBodyFont,
      customLightScheme: _config.customLightScheme,
      customDarkScheme: _config.customDarkScheme,
    );

    notifyListeners();
  }

  void updateTextScaleFactor(double factor) {
    final safeFactor = factor
        .clamp(
          AppThemeConfig.minTextScaleFactor,
          AppThemeConfig.maxTextScaleFactor,
        )
        .toDouble();

    _config = AppThemeConfig(
      family: _config.family,
      themeModePreference: _config.themeModePreference,
      fontStyle: _config.fontStyle,
      fontPairPreset: _config.fontPairPreset,
      typographyMode: _config.typographyMode,
      textScaleFactor: safeFactor,
      customHeadingFont: _config.customHeadingFont,
      customBodyFont: _config.customBodyFont,
      customLightScheme: _config.customLightScheme,
      customDarkScheme: _config.customDarkScheme,
    );

    AppText.updateTextScaleFactor(safeFactor);
    notifyListeners();
  }


  Future<void> resetToFactoryDefaults() async {
    _isLoadingPersistedSettings = true;

    _config = AppThemeConfig.defaultConfig;
    _platformBrightness = Brightness.light;
    _visualMode = AppVisualMode.ninetiesCaliAesthetic;
    _backgroundPhotosEnabled = true;
    _glassEffectsEnabled = true;
    _backgroundPresetId = backgroundPresetDefaultPerScreen;
    _customBackgroundImagePath = null;
    _userDisplayName = '';
    _initialSetupCompleted = false;
    _practiceSingular = 'Practice';
    _practicePlural = 'Practices';
    _personalDesigns.clear();
    _personalFontPairs.clear();
    _settingsLoaded = true;

    _isLoadingPersistedSettings = false;
    _applyTheme();
  }

  void _applyTheme() {
    AppColors.updateFromScheme(colors);
    AppText.updateTextScaleFactor(_config.textScaleFactor);
    notifyListeners();
  }


  @override
  void notifyListeners() {
    super.notifyListeners();
    if (!_isLoadingPersistedSettings) {
      _savePersistedSettings();
    }
  }
}
