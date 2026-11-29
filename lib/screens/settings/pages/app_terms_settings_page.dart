import 'package:flutter/material.dart';

import '../../../core/design/app_scale.dart';
import '../../../core/design/app_screen_layout.dart';
import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../widgets/settings_shared_widgets.dart';

import '../../../shared/widgets/app_gradient_background.dart';

class AppTermsSettingsPage extends StatefulWidget {
  final VoidCallback onBack;

  const AppTermsSettingsPage({
    super.key,
    required this.onBack,
  });

  @override
  State<AppTermsSettingsPage> createState() => _AppTermsSettingsPageState();
}

class _AppTermsSettingsPageState extends State<AppTermsSettingsPage> {
  TextEditingController? nameController;
  TextEditingController? singularController;
  TextEditingController? pluralController;

  bool _controllersInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_controllersInitialized) return;
    _controllersInitialized = true;

    final theme = ThemeScope.of(context);

    nameController = TextEditingController(
      text: theme.userDisplayName,
    );

    singularController = TextEditingController(
      text: theme.practiceSingular,
    );

    pluralController = TextEditingController(
      text: theme.practicePlural,
    );
  }

  @override
  void dispose() {
    nameController?.dispose();
    singularController?.dispose();
    pluralController?.dispose();
    super.dispose();
  }

  void _save() {
    final theme = ThemeScope.of(context);

    final displayName = nameController?.text.trim() ?? '';
    final singular = singularController?.text.trim() ?? '';
    final plural = pluralController?.text.trim() ?? '';

    if (singular.isEmpty || plural.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Bitte beide Begriffe ausfüllen.',
          ),
        ),
      );
      return;
    }

    theme.updateUserDisplayName(displayName);
    theme.updatePracticeTerms(
      singular: singular,
      plural: plural,
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);

    final name = nameController;
    final singular = singularController;
    final plural = pluralController;

    if (name == null || singular == null || plural == null) {
      return Scaffold(
        backgroundColor: theme.backgroundColor,
        body: const SizedBox.shrink(),
      );
    }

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
                      title: 'Profil & App-Begriffe',
                      description: 'Passe deinen Namen und zentrale Begriffe der App an.',
                      onBack: widget.onBack,
                    ),
                    SizedBox(height: 30 * s),
                    SettingsSectionCard(
                      scale: s,
                      child: Column(
                        children: [
                          _TermsField(
                            scale: s,
                            label: 'Dein Name optional',
                            controller: name,
                            requiredField: false,
                          ),
                          SizedBox(height: 16 * s),
                          _TermsField(
                            scale: s,
                            label: 'Einzahl',
                            controller: singular,
                          ),
                          SizedBox(height: 16 * s),
                          _TermsField(
                            scale: s,
                            label: 'Mehrzahl',
                            controller: plural,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 28 * s),
                    SettingsPrimaryButton(
                      scale: s,
                      label: 'Speichern',
                      onTap: _save,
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

class _TermsField extends StatelessWidget {
  final double scale;
  final String label;
  final TextEditingController controller;
  final bool requiredField;

  const _TermsField({
    required this.scale,
    required this.label,
    required this.controller,
    this.requiredField = true,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return TextField(
      controller: controller,
      style: AppText.font(
        theme.bodyFontStyle,
        size: 17 * s,
        weight: FontWeight.w600,
        color: theme.glassEffectsEnabled ? Colors.white : theme.textColor,
      ),
      cursorColor: theme.themeColor,
      decoration: InputDecoration(
        labelText: label,
        hintText: requiredField ? null : 'Kann leer bleiben',
        filled: true,
        fillColor: theme.glassEffectsEnabled ? Colors.white.withValues(alpha: 0.18) : theme.surfaceColor,
        hintStyle: AppText.font(
          theme.bodyFontStyle,
          size: 15 * s,
          weight: FontWeight.w600,
          color: theme.glassEffectsEnabled ? Colors.white.withValues(alpha: 0.60) : theme.mutedTextColor,
        ),
        labelStyle: AppText.font(
          theme.bodyFontStyle,
          size: 15 * s,
          weight: FontWeight.w700,
          color: theme.glassEffectsEnabled ? Colors.white.withValues(alpha: 0.88) : theme.themeColor,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22 * s),
          borderSide: BorderSide(color: theme.glassEffectsEnabled ? Colors.white.withValues(alpha: 0.34) : theme.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22 * s),
          borderSide: BorderSide(
            color: theme.glassEffectsEnabled ? Colors.white.withValues(alpha: 0.88) : theme.themeColor,
            width: 1.8,
          ),
        ),
      ),
    );
  }
}
