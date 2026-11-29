import 'package:flutter/material.dart';

import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../models/app_theme.dart';
import '../widgets/settings_shared_widgets.dart';
import 'font_picker_widgets.dart';

class CustomFontPairSection extends StatefulWidget {
  final double scale;

  const CustomFontPairSection({
    super.key,
    required this.scale,
  });

  @override
  State<CustomFontPairSection> createState() => _CustomFontPairSectionState();
}

class _CustomFontPairSectionState extends State<CustomFontPairSection> {
  late final TextEditingController nameController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: 'Mein Font-Pair');
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  void _saveFontPair() {
    final theme = ThemeScope.of(context);

    theme.savePersonalFontPair(
      name: nameController.text,
      headingFont: theme.customHeadingFont,
      bodyFont: theme.customBodyFont,
    );

    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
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
                'Eigenes Font-Pair erstellen',
                style: AppText.font(
                  theme.headingFontStyle,
                  size: 24 * s,
                  weight: FontWeight.w800,
                  color: theme.textColor,
                ),
              ),
              SizedBox(height: 10 * s),
              Text(
                'Wähle eine Headline-Schrift und eine Body-Schrift.',
                style: AppText.font(
                  theme.bodyFontStyle,
                  size: 16 * s,
                  weight: FontWeight.w500,
                  color: theme.mutedTextColor,
                ),
              ),
              SizedBox(height: 22 * s),
              _FontPairNameField(
                scale: s,
                controller: nameController,
              ),
              SizedBox(height: 18 * s),
              FontDropdown(
                scale: s,
                title: 'Headline-Schrift',
                value: theme.customHeadingFont,
                onChanged: (font) {
                  theme.updateCustomFontPair(
                    headingFont: font,
                    bodyFont: theme.customBodyFont,
                  );
                },
              ),
              SizedBox(height: 18 * s),
              FontDropdown(
                scale: s,
                title: 'Body-Schrift',
                value: theme.customBodyFont,
                onChanged: (font) {
                  theme.updateCustomFontPair(
                    headingFont: theme.customHeadingFont,
                    bodyFont: font,
                  );
                },
              ),
              SizedBox(height: 24 * s),
              SettingsPrimaryButton(
                scale: s,
                label: 'Font-Pair speichern',
                onTap: _saveFontPair,
              ),
              SizedBox(height: 24 * s),
              _CustomFontPairPreview(scale: s),
            ],
          ),
        ),
        SizedBox(height: 26 * s),
        _PersonalFontPairsList(scale: s),
      ],
    );
  }
}

class _FontPairNameField extends StatelessWidget {
  final double scale;
  final TextEditingController controller;

  const _FontPairNameField({
    required this.scale,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return TextField(
      controller: controller,
      maxLength: 28,
      style: AppText.font(
        theme.bodyFontStyle,
        size: 17 * s,
        weight: FontWeight.w700,
        color: theme.textColor,
      ),
      cursorColor: theme.themeColor,
      decoration: InputDecoration(
        counterText: '',
        labelText: 'Name',
        hintText: 'Mein Font-Pair',
        labelStyle: AppText.font(
          theme.bodyFontStyle,
          size: 15 * s,
          weight: FontWeight.w700,
          color: theme.themeColor,
        ),
        filled: true,
        fillColor: theme.surfaceColor,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 18 * s,
          vertical: 16 * s,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22 * s),
          borderSide: BorderSide(color: theme.borderColor, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22 * s),
          borderSide: BorderSide(color: theme.themeColor, width: 1.8),
        ),
      ),
    );
  }
}

class _CustomFontPairPreview extends StatelessWidget {
  final double scale;

  const _CustomFontPairPreview({
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(22 * s),
      decoration: BoxDecoration(
        color: theme.surfaceColor,
        borderRadius: BorderRadius.circular(28 * s),
        border: Border.all(color: theme.borderColor, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FontPairPreview(
            scale: s,
            headingFont: theme.customHeadingFont,
            bodyFont: theme.customBodyFont,
            headingLabel: theme.customHeadingFont.label,
            bodyLabel: theme.customBodyFont.label,
          ),
          SizedBox(height: 16 * s),
          Text(
            'So sieht eine Überschrift aus',
            style: AppText.font(
              theme.customHeadingFont,
              size: 30 * s,
              weight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          SizedBox(height: 8 * s),
          Text(
            'Und so sieht längerer Fließtext in deiner App aus.',
            style: AppText.font(
              theme.customBodyFont,
              size: 16 * s,
              weight: FontWeight.w500,
              color: theme.mutedTextColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _PersonalFontPairsList extends StatelessWidget {
  final double scale;

  const _PersonalFontPairsList({
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final fontPairs = theme.personalFontPairs;

    return SettingsSectionCard(
      scale: s,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Meine Font-Pairs',
            style: AppText.font(
              theme.headingFontStyle,
              size: 24 * s,
              weight: FontWeight.w800,
              color: theme.textColor,
            ),
          ),
          SizedBox(height: 14 * s),
          if (fontPairs.isEmpty)
            Text(
              'Noch keine eigenen Font-Pairs gespeichert.',
              style: AppText.font(
                theme.bodyFontStyle,
                size: 15 * s,
                weight: FontWeight.w600,
                color: theme.mutedTextColor,
              ),
            )
          else
            ...fontPairs.map(
              (fontPair) => Padding(
                padding: EdgeInsets.only(bottom: 12 * s),
                child: _PersonalFontPairCard(
                  scale: s,
                  fontPair: fontPair,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PersonalFontPairCard extends StatelessWidget {
  final double scale;
  final PersonalFontPair fontPair;

  const _PersonalFontPairCard({
    required this.scale,
    required this.fontPair,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24 * s),
        onTap: () => theme.applyPersonalFontPair(fontPair),
        child: Ink(
          padding: EdgeInsets.all(16 * s),
          decoration: BoxDecoration(
            color: theme.surfaceColor,
            borderRadius: BorderRadius.circular(24 * s),
            border: Border.all(color: theme.borderColor),
          ),
          child: Row(
            children: [
              Expanded(
                child: FontPairPreview(
                  scale: s,
                  headingFont: fontPair.headingFont,
                  bodyFont: fontPair.bodyFont,
                  headingLabel: fontPair.name,
                  bodyLabel:
                      '${fontPair.headingFont.label} + ${fontPair.bodyFont.label}',
                ),
              ),
              SizedBox(width: 10 * s),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () => theme.deletePersonalFontPair(fontPair.id),
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: theme.themeColor,
                  size: 24 * s,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}