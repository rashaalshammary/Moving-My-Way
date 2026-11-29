import 'package:flutter/material.dart';

import '../../../core/design/app_scale.dart';
import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../shared/widgets/app_gradient_background.dart';
import '../../../shared/widgets/glass_card.dart';

class UserSetupScreen extends StatefulWidget {
  const UserSetupScreen({super.key});

  @override
  State<UserSetupScreen> createState() => _UserSetupScreenState();
}

class _UserSetupScreenState extends State<UserSetupScreen> {
  late final TextEditingController nameController;
  late final TextEditingController singularController;
  late final TextEditingController pluralController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    singularController = TextEditingController(text: 'Practice');
    pluralController = TextEditingController(text: 'Practices');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final theme = ThemeScope.of(context);
    if (singularController.text == 'Practice' &&
        theme.practiceSingular.trim().isNotEmpty &&
        theme.practiceSingular != 'Practice') {
      singularController.text = theme.practiceSingular;
    }
    if (pluralController.text == 'Practices' &&
        theme.practicePlural.trim().isNotEmpty &&
        theme.practicePlural != 'Practices') {
      pluralController.text = theme.practicePlural;
    }
    if (nameController.text.trim().isEmpty && theme.hasUserDisplayName) {
      nameController.text = theme.userDisplayName;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    singularController.dispose();
    pluralController.dispose();
    super.dispose();
  }

  void _continue({required bool skip}) {
    final theme = ThemeScope.of(context);

    if (skip) {
      theme.completeInitialSetup();
      return;
    }

    theme.saveInitialSetup(
      displayName: nameController.text,
      practiceSingular: singularController.text,
      practicePlural: pluralController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppGradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(26 * s, 34 * s, 26 * s, 38 * s),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Willkommen 💗',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.font(
                        theme.headingFontStyle,
                        size: 42 * s,
                        weight: FontWeight.w800,
                        color: theme.photoTextColor,
                        role: AppTextRole.screenTitle,
                      ),
                    ),
                    SizedBox(height: 10 * s),
                    Text(
                      'Richte deine App kurz ein. Dein Name ist optional und kann übersprungen werden.',
                      style: AppText.font(
                        theme.bodyFontStyle,
                        size: 18 * s,
                        weight: FontWeight.w600,
                        color: theme.photoMutedTextColor,
                        height: 1.25,
                      ),
                    ),
                    SizedBox(height: 30 * s),
                    GlassCard(
                      scale: s,
                      radius: 32,
                      ninetiesCaliTitle: 'Setup',
                      padding: EdgeInsets.all(22 * s),
                      color: theme.glassEffectsEnabled
                          ? Colors.white.withValues(alpha: 0.22)
                          : theme.solidCardColor,
                      borderColor: theme.glassEffectsEnabled
                          ? Colors.white.withValues(alpha: 0.36)
                          : theme.borderColor,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _SetupField(
                            scale: s,
                            label: 'Dein Name optional',
                            hint: 'z.B. Lena',
                            controller: nameController,
                            textInputAction: TextInputAction.next,
                          ),
                          SizedBox(height: 18 * s),
                          Text(
                            'Wie sollen deine Practice-Bereiche bezeichnet werden?',
                            style: AppText.font(
                              theme.bodyFontStyle,
                              size: 17 * s,
                              weight: FontWeight.w800,
                              color: theme.adaptiveTextColor,
                            ),
                          ),
                          SizedBox(height: 12 * s),
                          _SetupField(
                            scale: s,
                            label: 'Einzahl',
                            hint: 'Practice',
                            controller: singularController,
                            textInputAction: TextInputAction.next,
                          ),
                          SizedBox(height: 14 * s),
                          _SetupField(
                            scale: s,
                            label: 'Mehrzahl',
                            hint: 'Practices',
                            controller: pluralController,
                            textInputAction: TextInputAction.done,
                          ),
                          SizedBox(height: 24 * s),
                          _SetupPrimaryButton(
                            scale: s,
                            label: 'Setup speichern',
                            onTap: () => _continue(skip: false),
                          ),
                          SizedBox(height: 12 * s),
                          _SetupSecondaryButton(
                            scale: s,
                            label: 'Überspringen',
                            onTap: () => _continue(skip: true),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16 * s),
                    Text(
                      'Du kannst Name und App-Begriffe später jederzeit in den Einstellungen ändern.',
                      textAlign: TextAlign.center,
                      style: AppText.font(
                        theme.bodyFontStyle,
                        size: 14.5 * s,
                        weight: FontWeight.w600,
                        color: theme.photoMutedTextColor,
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

class _SetupField extends StatelessWidget {
  final double scale;
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputAction textInputAction;

  const _SetupField({
    required this.scale,
    required this.label,
    required this.hint,
    required this.controller,
    required this.textInputAction,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final useGlass = theme.glassEffectsEnabled;

    return TextField(
      controller: controller,
      textInputAction: textInputAction,
      style: AppText.font(
        theme.bodyFontStyle,
        size: 17 * s,
        weight: FontWeight.w700,
        color: theme.adaptiveTextColor,
      ),
      cursorColor: theme.themeColor,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: useGlass
            ? Colors.white.withValues(alpha: 0.18)
            : theme.solidSoftSurfaceColor,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 18 * s,
          vertical: 16 * s,
        ),
        labelStyle: AppText.font(
          theme.bodyFontStyle,
          size: 14.5 * s,
          weight: FontWeight.w800,
          color: useGlass
              ? Colors.white.withValues(alpha: 0.86)
              : theme.themeColor,
        ),
        hintStyle: AppText.font(
          theme.bodyFontStyle,
          size: 15.5 * s,
          weight: FontWeight.w600,
          color: theme.adaptiveMutedTextColor,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22 * s),
          borderSide: BorderSide(
            color: useGlass
                ? Colors.white.withValues(alpha: 0.34)
                : theme.borderColor,
            width: 1.2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22 * s),
          borderSide: BorderSide(color: theme.themeColor, width: 1.8),
        ),
      ),
    );
  }
}

class _SetupPrimaryButton extends StatelessWidget {
  final double scale;
  final String label;
  final VoidCallback onTap;

  const _SetupPrimaryButton({
    required this.scale,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 54 * scale,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: theme.themeColor,
          borderRadius: BorderRadius.circular(27 * scale),
          border: Border.all(color: theme.themeColor, width: 1.2),
        ),
        child: Text(
          label,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 16 * scale,
            weight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _SetupSecondaryButton extends StatelessWidget {
  final double scale;
  final String label;
  final VoidCallback onTap;

  const _SetupSecondaryButton({
    required this.scale,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 52 * scale,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(26 * scale),
          border: Border.all(color: theme.adaptiveBorderColor, width: 1.2),
        ),
        child: Text(
          label,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 15.5 * scale,
            weight: FontWeight.w900,
            color: theme.adaptiveTextColor,
          ),
        ),
      ),
    );
  }
}
