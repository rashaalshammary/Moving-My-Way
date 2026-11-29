import 'package:flutter/material.dart';

import '../core/theme/theme_scope.dart';
import '../services/local_storage_service.dart';

import 'settings/settings_home_screen.dart';
import 'settings/settings_models.dart';
import 'settings/pages/app_terms_settings_page.dart';
import 'settings/pages/text_size_settings_page.dart';
import 'settings/pages/typography_settings_page.dart';
import 'settings/pages/design_settings_page.dart';
import 'settings/pages/background_settings_page.dart';

class SettingsScreen extends StatefulWidget {
  final VoidCallback? onBack;
  final Future<void> Function()? onResetAllLocalData;

  const SettingsScreen({
    super.key,
    this.onBack,
    this.onResetAllLocalData,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

enum _DesignTab {
  templates,
}

enum _DesignFilterMode {
  automatic,
  light,
  dark,
}

enum _SettingsView {
  home,
}

class _SettingsScreenState extends State<SettingsScreen> {
  _DesignTab designTab = _DesignTab.templates;
  _DesignFilterMode templateFilterMode = _DesignFilterMode.automatic;
  _DesignFilterMode customMode = _DesignFilterMode.light;
  _SettingsView currentView = _SettingsView.home;

  Color customPrimary = const Color(0xFFFF5CAF);
  Color customBackground = const Color(0xFFFFEEF5);
  Color customCard = Colors.white;
  Color customText = const Color(0xFF1A1A1A);
  Color customSoftSurface = const Color(0xFFFFE4EF);

  late final TextEditingController practiceSingularController;
  late final TextEditingController practicePluralController;
  late final TextEditingController customDesignNameController;

  bool get customDarkMode => customMode == _DesignFilterMode.dark;

  @override
  void initState() {
    super.initState();
    practiceSingularController = TextEditingController(text: 'Practice');
    practicePluralController = TextEditingController(text: 'Practices');
    customDesignNameController = TextEditingController(text: 'Mein Design');
  }

  @override
  void dispose() {
    practiceSingularController.dispose();
    practicePluralController.dispose();
    customDesignNameController.dispose();
    super.dispose();
  }


  Future<void> _resetAllLocalData() async {
    final theme = ThemeScope.of(context);

    if (widget.onResetAllLocalData != null) {
      await widget.onResetAllLocalData!();
      return;
    }

    await LocalStorageService.resetAllLocalData();
    await theme.resetToFactoryDefaults();
  }

  void _handleSettingsPageSelection(SettingsPageKey page) {
    switch (page) {
      case SettingsPageKey.appTerms:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AppTermsSettingsPage(
              onBack: () => Navigator.pop(context),
            ),
          ),
        );
        break;

      case SettingsPageKey.textSize:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TextSizeSettingsPage(
              onBack: () => Navigator.pop(context),
            ),
          ),
        );
        break;

      case SettingsPageKey.design:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DesignSettingsPage(
              onBack: () => Navigator.pop(context),
            ),
          ),
        );
        break;

      case SettingsPageKey.background:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BackgroundSettingsPage(
              onBack: () => Navigator.pop(context),
            ),
          ),
        );
        break;

      case SettingsPageKey.typography:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TypographySettingsPage(
              onBack: () => Navigator.pop(context),
            ),
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    if (practiceSingularController.text != theme.practiceSingular) {
      practiceSingularController.text = theme.practiceSingular;
    }

    if (practicePluralController.text != theme.practicePlural) {
      practicePluralController.text = theme.practicePlural;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      theme.updatePlatformBrightness(MediaQuery.platformBrightnessOf(context));
    });

    return SettingsHomeScreen(
      onPageSelected: _handleSettingsPageSelection,
      onBack: widget.onBack ?? () => Navigator.maybePop(context),
      onResetAllLocalData: _resetAllLocalData,
    );
  }
}
