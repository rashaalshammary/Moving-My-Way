import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';

import '../widgets/settings_shared_widgets.dart';

import 'color_picker_row.dart';

class CustomDesignSection extends StatelessWidget {
  final double scale;

  final TextEditingController nameController;

  final Color backgroundColor;
  final Color cardColor;
  final Color accentColor;
  final Color textColor;

  final ValueChanged<Color> onBackgroundChanged;
  final ValueChanged<Color> onCardChanged;
  final ValueChanged<Color> onAccentChanged;
  final ValueChanged<Color> onTextChanged;

  final VoidCallback onSave;

  const CustomDesignSection({
    super.key,
    required this.scale,
    required this.nameController,
    required this.backgroundColor,
    required this.cardColor,
    required this.accentColor,
    required this.textColor,
    required this.onBackgroundChanged,
    required this.onCardChanged,
    required this.onAccentChanged,
    required this.onTextChanged,
    required this.onSave,
  });

  Future<void> _openPicker({
    required BuildContext context,
    required Color currentColor,
    required ValueChanged<Color> onChanged,
  }) async {
    final theme = ThemeScope.of(context);
    Color temp = currentColor;

    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: theme.glassEffectsEnabled ? theme.cardColor.withValues(alpha: 0.96) : theme.cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          title: Text(
            'Farbe auswählen',
            style: AppText.font(
              theme.headingFontStyle,
              size: 22,
              weight: FontWeight.w700,
              color: settingsTitleColor(theme),
            ),
          ),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: currentColor,
              onColorChanged: (color) => temp = color,
              enableAlpha: false,
              portraitOnly: true,
              labelTypes: const [],
              pickerAreaBorderRadius: BorderRadius.circular(22),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Abbrechen',
                style: AppText.font(
                  theme.bodyFontStyle,
                  size: 15,
                  weight: FontWeight.w700,
                  color: settingsMutedColor(theme),
                ),
              ),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: theme.themeColor,
              ),
              onPressed: () {
                onChanged(temp);
                Navigator.pop(context);
              },
              child: Text(
                'Übernehmen',
                style: AppText.font(
                  theme.bodyFontStyle,
                  size: 15,
                  weight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionCard(
          scale: s,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Eigenes Design',
                style: AppText.font(
                  theme.headingFontStyle,
                  size: 24 * s,
                  weight: FontWeight.w800,
                  color: settingsTitleColor(theme),
                ),
              ),
              SizedBox(height: 10 * s),
              Text(
                'Erstelle dein eigenes Farbsystem.',
                style: AppText.font(
                  theme.bodyFontStyle,
                  size: 16 * s,
                  weight: FontWeight.w500,
                  color: settingsMutedColor(theme),
                ),
              ),
              SizedBox(height: 22 * s),
              TextField(
                controller: nameController,
                style: AppText.font(
                  theme.bodyFontStyle,
                  size: 16 * s,
                  weight: FontWeight.w600,
                  color: settingsTitleColor(theme),
                ),
                decoration: InputDecoration(
                  labelText: 'Designname',
                  filled: true,
                  fillColor: theme.glassEffectsEnabled ? Colors.white.withValues(alpha: 0.16) : theme.surfaceColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(22 * s),
                    borderSide: BorderSide(color: settingsGlassBorderColor(theme)),
                  ),
                ),
              ),
              SizedBox(height: 22 * s),
              ColorPickerRow(
                scale: s,
                label: 'Hintergrund',
                color: backgroundColor,
                onTap: () => _openPicker(
                  context: context,
                  currentColor: backgroundColor,
                  onChanged: onBackgroundChanged,
                ),
              ),
              SizedBox(height: 12 * s),
              ColorPickerRow(
                scale: s,
                label: 'Cards',
                color: cardColor,
                onTap: () => _openPicker(
                  context: context,
                  currentColor: cardColor,
                  onChanged: onCardChanged,
                ),
              ),
              SizedBox(height: 12 * s),
              ColorPickerRow(
                scale: s,
                label: 'Accent',
                color: accentColor,
                onTap: () => _openPicker(
                  context: context,
                  currentColor: accentColor,
                  onChanged: onAccentChanged,
                ),
              ),
              SizedBox(height: 12 * s),
              ColorPickerRow(
                scale: s,
                label: 'Text',
                color: textColor,
                onTap: () => _openPicker(
                  context: context,
                  currentColor: textColor,
                  onChanged: onTextChanged,
                ),
              ),
              SizedBox(height: 26 * s),
              _PreviewCard(
                scale: s,
                backgroundColor: backgroundColor,
                cardColor: cardColor,
                accentColor: accentColor,
                textColor: textColor,
              ),
              SizedBox(height: 28 * s),
              SettingsPrimaryButton(
                scale: s,
                label: 'Design speichern',
                onTap: onSave,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PreviewCard extends StatelessWidget {
  final double scale;
  final Color backgroundColor;
  final Color cardColor;
  final Color accentColor;
  final Color textColor;

  const _PreviewCard({
    required this.scale,
    required this.backgroundColor,
    required this.cardColor,
    required this.accentColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20 * s),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(28 * s),
      ),
      child: Container(
        padding: EdgeInsets.all(18 * s),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(22 * s),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 54 * s,
              height: 10 * s,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            SizedBox(height: 14 * s),
            Text(
              'Preview',
              style: TextStyle(
                color: textColor,
                fontSize: 22 * s,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 6 * s),
            Text(
              'So sieht dein Design ungefähr aus.',
              style: TextStyle(
                color: textColor.withValues(alpha: 0.72),
                fontSize: 15 * s,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
