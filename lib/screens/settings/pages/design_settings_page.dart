import 'package:flutter/material.dart';

import '../../../core/design/app_scale.dart';
import '../../../core/design/app_screen_layout.dart';
import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../models/app_theme.dart';
import '../../../shared/widgets/app_gradient_background.dart';
import '../../../shared/widgets/glass_card.dart';
import '../design/design_widgets.dart';
import '../widgets/settings_shared_widgets.dart';

class DesignSettingsPage extends StatelessWidget {
  final VoidCallback onBack;

  const DesignSettingsPage({
    super.key,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppGradientBackground(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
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
                    _PageHeader(
                      scale: s,
                      title: 'Themes & Farben',
                      description:
                          'Wähle Theme-Presets, Light/Dark Mode oder erstelle eigene Themes.',
                      onBack: onBack,
                    ),
                    SizedBox(height: 28 * s),
                    if (theme.locksDesignCustomization) ...[
                      _LockedDesignSection(
                        scale: s,
                      ),
                    ] else ...[
                      _OutsideTitle(
                        scale: s,
                        text: 'Theme',
                      ),
                      SizedBox(height: 10 * s),
                      _ThemeModeSection(
                        scale: s,
                      ),
                      SizedBox(height: 18 * s),
                      _ThemePresetSection(
                        scale: s,
                      ),
                      SizedBox(height: 18 * s),
                      _CustomThemeSection(
                        scale: s,
                      ),
                    ],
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

class _PageHeader extends StatelessWidget {
  final double scale;
  final String title;
  final String description;
  final VoidCallback onBack;

  const _PageHeader({
    required this.scale,
    required this.title,
    required this.description,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    final color = theme.backgroundPhotosEnabled
        ? Colors.white
        : theme.textColor;

    final muted = theme.backgroundPhotosEnabled
        ? Colors.white.withValues(alpha: 0.82)
        : theme.mutedTextColor;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          alignment: Alignment.topLeft,
          onPressed: onBack,
          icon: Icon(
            Icons.arrow_back_rounded,
            color: color,
            size: 30 * s,
          ),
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
                  color: color,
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
                  color: muted,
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

class _OutsideTitle extends StatelessWidget {
  final double scale;
  final String text;

  const _OutsideTitle({
    required this.scale,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Text(
      text,
      style: AppText.font(
        theme.headingFontStyle,
        size: 29 * scale,
        weight: FontWeight.w900,
        color: theme.backgroundPhotosEnabled
            ? Colors.white
            : theme.textColor,
      ),
    );
  }
}

class _CardTitle extends StatelessWidget {
  final double scale;
  final String text;

  const _CardTitle({
    required this.scale,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Text(
      text,
      style: AppText.font(
        theme.headingFontStyle,
        size: 22 * scale,
        weight: FontWeight.w900,
        color: theme.glassEffectsEnabled
            ? Colors.white
            : theme.textColor,
      ),
    );
  }
}

class _CardText extends StatelessWidget {
  final double scale;
  final String text;
  final FontWeight weight;
  final int maxLines;

  const _CardText({
    required this.scale,
    required this.text,
    this.weight = FontWeight.w600,
    this.maxLines = 3,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Text(
      text,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: AppText.font(
        theme.bodyFontStyle,
        size: 15 * scale,
        weight: weight,
        color: theme.glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.82)
            : theme.mutedTextColor,
        height: 1.25,
      ),
    );
  }
}

class _LockedDesignSection extends StatelessWidget {
  final double scale;

  const _LockedDesignSection({
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return SettingsSectionCard(
      scale: s,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardTitle(
            scale: s,
            text: '${theme.visualMode.label} ist gesperrt',
          ),
          SizedBox(height: 8 * s),
          _CardText(
            scale: s,
            text:
                'Dieser UI-Modus hat feste Fonts, Farben, Light/Dark-Regeln, Hintergründe und Card-Designs. Wechsle zu Classic Themes, um diese Einstellungen zu bearbeiten.',
            maxLines: 5,
          ),
          SizedBox(height: 18 * s),
          SettingsPrimaryButton(
            scale: s,
            label: 'Zu Classic Themes wechseln',
            icon: Icons.palette_rounded,
            onTap: () {
              theme.updateVisualMode(
                AppVisualMode.classicThemes,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ThemeModeSection extends StatelessWidget {
  final double scale;

  const _ThemeModeSection({
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return SettingsSectionCard(
      scale: s,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardTitle(
            scale: s,
            text: 'Light / Dark Mode',
          ),
          SizedBox(height: 8 * s),
          _CardText(
            scale: s,
            text:
                'Jedes Theme enthält automatisch eine Light- und Dark-Version. Es gibt keine getrennten Bereiche mehr.',
          ),
          SizedBox(height: 16 * s),
          Row(
            children: [
              Expanded(
                child: DesignPill(
                  scale: s,
                  label: 'Auto',
                  selected:
                      theme.themeModePreference ==
                          ThemeModePreference.system,
                  onTap: () {
                    theme.updateThemeModePreference(
                      ThemeModePreference.system,
                    );
                  },
                ),
              ),
              SizedBox(width: 10 * s),
              Expanded(
                child: DesignPill(
                  scale: s,
                  label: 'Light',
                  selected:
                      theme.themeModePreference ==
                          ThemeModePreference.light,
                  onTap: () {
                    theme.updateThemeModePreference(
                      ThemeModePreference.light,
                    );
                  },
                ),
              ),
              SizedBox(width: 10 * s),
              Expanded(
                child: DesignPill(
                  scale: s,
                  label: 'Dark',
                  selected:
                      theme.themeModePreference ==
                          ThemeModePreference.dark,
                  onTap: () {
                    theme.updateThemeModePreference(
                      ThemeModePreference.dark,
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ThemePresetSection extends StatelessWidget {
  final double scale;

  const _ThemePresetSection({
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    final entries = AppThemeConfig.families.entries
        .where(
          (entry) => entry.key != AppThemeFamily.custom,
        )
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...entries.map(
          (entry) => Padding(
            padding: EdgeInsets.only(bottom: 14 * s),
            child: _ThemePresetCard(
              scale: s,
              family: entry.key,
              config: entry.value,
              selected: theme.config.family == entry.key,
              onTap: () {
                theme.updateThemeFamily(entry.key);
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ThemePresetCard extends StatelessWidget {
  final double scale;
  final AppThemeFamily family;
  final AppThemeFamilyConfig config;
  final bool selected;
  final VoidCallback onTap;

  const _ThemePresetCard({
    required this.scale,
    required this.family,
    required this.config,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 28,
      padding: EdgeInsets.all(18 * s),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _CardTitle(
                  scale: s,
                  text: config.name,
                ),
              ),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.circle_outlined,
                color: selected
                    ? theme.themeColor
                    : theme.adaptiveBorderColor,
                size: 28 * s,
              ),
            ],
          ),
          SizedBox(height: 6 * s),
          _CardText(
            scale: s,
            text: config.description,
            maxLines: 2,
          ),
          SizedBox(height: 14 * s),
          _SchemePreview(
            scale: s,
            label: 'Light',
            scheme: config.light,
          ),
          SizedBox(height: 10 * s),
          _SchemePreview(
            scale: s,
            label: 'Dark',
            scheme: config.dark,
          ),
        ],
      ),
    );
  }
}

class _SchemePreview extends StatelessWidget {
  final double scale;
  final String label;
  final AppColorScheme scheme;

  const _SchemePreview({
    required this.scale,
    required this.label,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    final colors = [
      scheme.background,
      scheme.surface,
      scheme.card,
      scheme.primary,
      scheme.secondary,
      scheme.pale,
      scheme.chip,
      scheme.softSurface,
      scheme.border,
      scheme.text,
      scheme.mutedText,
      scheme.icon,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label colours',
          style: AppText.font(
            theme.bodyFontStyle,
            size: 13 * scale,
            weight: FontWeight.w900,
            color: theme.glassEffectsEnabled
                ? Colors.white.withValues(alpha: 0.80)
                : theme.themeColor,
          ),
        ),
        SizedBox(height: 8 * scale),
        Wrap(
          spacing: 7 * scale,
          runSpacing: 7 * scale,
          children: colors.map((color) {
            return Container(
              width: 22 * scale,
              height: 22 * scale,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.glassEffectsEnabled
                      ? Colors.white.withValues(alpha: 0.35)
                      : theme.borderColor,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _CustomThemeSection extends StatelessWidget {
  final double scale;

  const _CustomThemeSection({
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final designs = theme.personalDesigns;

    return SettingsSectionCard(
      scale: s,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardTitle(
            scale: s,
            text: 'Eigene Themes',
          ),
          SizedBox(height: 8 * s),
          _CardText(
            scale: s,
            text:
                'Erstelle eigene Farbsysteme. Auch eigene Themes bekommen automatisch eine Light- und Dark-Version.',
          ),
          SizedBox(height: 16 * s),
          SettingsPrimaryButton(
            scale: s,
            label: 'Eigenes Theme erstellen',
            icon: Icons.add_rounded,
            onTap: () => _openCustomThemeEditor(
              context,
              s,
            ),
          ),
          if (designs.isNotEmpty) ...[
            SizedBox(height: 18 * s),
            ...designs.map(
              (design) => Padding(
                padding: EdgeInsets.only(bottom: 12 * s),
                child: _PersonalDesignRow(
                  scale: s,
                  design: design,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _openCustomThemeEditor(
    BuildContext context,
    double scale, {
    PersonalThemeDesign? design,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _CustomThemeEditorSheet(
        scale: scale,
        design: design,
      ),
    );
  }
}

class _PersonalDesignRow extends StatelessWidget {
  final double scale;
  final PersonalThemeDesign design;

  const _PersonalDesignRow({
    required this.scale,
    required this.design,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Container(
      padding: EdgeInsets.all(12 * s),
      decoration: BoxDecoration(
        color: theme.glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.10)
            : theme.colors.chip.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(22 * s),
        border: Border.all(
          color: settingsGlassBorderColor(
            theme,
            alpha: 0.24,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  design.name,
                  style: AppText.font(
                    theme.headingFontStyle,
                    size: 18 * s,
                    weight: FontWeight.w900,
                    color: theme.glassEffectsEnabled
                        ? Colors.white
                        : theme.textColor,
                  ),
                ),
                SizedBox(height: 8 * s),
                Wrap(
                  spacing: 6 * s,
                  children: [
                    design.light.primary,
                    design.light.background,
                    design.light.card,
                    design.light.text,
                  ].map((color) {
                    return Container(
                      width: 18 * s,
                      height: 18 * s,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: theme.borderColor,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Anwenden',
            onPressed: () {
              theme.applyPersonalDesign(design);
            },
            icon: Icon(
              Icons.check_rounded,
              color: theme.themeColor,
            ),
          ),
          IconButton(
            tooltip: 'Bearbeiten',
            onPressed: () {
              showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => _CustomThemeEditorSheet(
                  scale: s,
                  design: design,
                ),
              );
            },
            icon: Icon(
              Icons.edit_rounded,
              color: theme.themeColor,
            ),
          ),
          IconButton(
            tooltip: 'Löschen',
            onPressed: () {
              theme.deletePersonalDesign(design.id);
            },
            icon: Icon(
              Icons.delete_outline_rounded,
              color: theme.themeColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomThemeEditorSheet extends StatefulWidget {
  final double scale;
  final PersonalThemeDesign? design;

  const _CustomThemeEditorSheet({
    required this.scale,
    this.design,
  });

  @override
  State<_CustomThemeEditorSheet> createState() =>
      _CustomThemeEditorSheetState();
}

class _CustomThemeEditorSheetState
    extends State<_CustomThemeEditorSheet> {
  late final TextEditingController nameController;

  late Color primary;
  late Color background;
  late Color card;
  late Color text;
  late Color softSurface;

  static const List<Color> _palette = [
    Color(0xFFFF5CAF),
    Color(0xFFD463A1),
    Color(0xFF8C6AD9),
    Color(0xFF4B6FD8),
    Color(0xFF1D9B84),
    Color(0xFF72C7F4),
    Color(0xFFF0C99F),
    Color(0xFFFFEEF5),
    Color(0xFFFFFFFF),
    Color(0xFF181818),
    Color(0xFF262626),
    Color(0xFF0D1020),
  ];

  @override
  void initState() {
    super.initState();

    final design = widget.design;

    nameController = TextEditingController(
      text: design?.name ?? '',
    );

    primary =
        design?.light.primary ?? const Color(0xFFFF5CAF);

    background =
        design?.light.background ?? const Color(0xFFFFEEF5);

    card = design?.light.card ?? Colors.white;

    text =
        design?.light.text ?? const Color(0xFF24191B);

    softSurface =
        design?.light.softSurface ?? const Color(0xFFFFE4EF);
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final s = widget.scale;
    final bottom = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        18 * s,
        0,
        18 * s,
        18 * s + bottom,
      ),
      child: GlassCard(
        scale: s,
        radius: 32,
        padding: EdgeInsets.all(22 * s),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CardTitle(
                scale: s,
                text: widget.design == null
                    ? 'Eigenes Theme erstellen'
                    : 'Eigenes Theme bearbeiten',
              ),
              SizedBox(height: 16 * s),
              TextField(
                controller: nameController,
                style: AppText.font(
                  theme.bodyFontStyle,
                  size: 16 * s,
                  weight: FontWeight.w700,
                  color: theme.glassEffectsEnabled
                      ? Colors.white
                      : theme.textColor,
                ),
                decoration: InputDecoration(
                  labelText: 'Name',
                  filled: true,
                  fillColor: theme.glassEffectsEnabled
                      ? Colors.white.withValues(alpha: 0.14)
                      : theme.surfaceColor,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(18 * s),
                    borderSide: BorderSide(
                      color: theme.borderColor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 18 * s),
              _ColorPickerLine(
                scale: s,
                label: 'Primary',
                value: primary,
                palette: _palette,
                onChanged: (color) {
                  setState(() {
                    primary = color;
                  });
                },
              ),
              _ColorPickerLine(
                scale: s,
                label: 'Background',
                value: background,
                palette: _palette,
                onChanged: (color) {
                  setState(() {
                    background = color;
                  });
                },
              ),
              _ColorPickerLine(
                scale: s,
                label: 'Card',
                value: card,
                palette: _palette,
                onChanged: (color) {
                  setState(() {
                    card = color;
                  });
                },
              ),
              _ColorPickerLine(
                scale: s,
                label: 'Text',
                value: text,
                palette: _palette,
                onChanged: (color) {
                  setState(() {
                    text = color;
                  });
                },
              ),
              _ColorPickerLine(
                scale: s,
                label: 'Soft Surface',
                value: softSurface,
                palette: _palette,
                onChanged: (color) {
                  setState(() {
                    softSurface = color;
                  });
                },
              ),
              SizedBox(height: 18 * s),
              SettingsPrimaryButton(
                scale: s,
                label: widget.design == null
                    ? 'Theme speichern'
                    : 'Änderungen speichern',
                icon: Icons.save_rounded,
                onTap: () {
                  if (widget.design == null) {
                    theme.savePersonalDesign(
                      name: nameController.text,
                      primary: primary,
                      background: background,
                      card: card,
                      text: text,
                      softSurface: softSurface,
                    );
                  } else {
                    theme.updatePersonalDesign(
                      id: widget.design!.id,
                      name: nameController.text,
                      primary: primary,
                      background: background,
                      card: card,
                      text: text,
                      softSurface: softSurface,
                    );
                  }

                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ColorPickerLine extends StatelessWidget {
  final double scale;
  final String label;
  final Color value;
  final List<Color> palette;
  final ValueChanged<Color> onChanged;

  const _ColorPickerLine({
    required this.scale,
    required this.label,
    required this.value,
    required this.palette,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Padding(
      padding: EdgeInsets.only(
        bottom: 14 * scale,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppText.font(
              theme.bodyFontStyle,
              size: 14 * scale,
              weight: FontWeight.w900,
              color: theme.glassEffectsEnabled
                  ? Colors.white
                  : theme.textColor,
            ),
          ),
          SizedBox(height: 9 * scale),
          Wrap(
            spacing: 8 * scale,
            runSpacing: 8 * scale,
            children: palette.map((color) {
              final selected =
                  color.value == value.value;

              return GestureDetector(
                onTap: () => onChanged(color),
                child: Container(
                  width: 30 * scale,
                  height: 30 * scale,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected
                          ? theme.themeColor
                          : theme.borderColor,
                      width: selected ? 3 : 1,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
