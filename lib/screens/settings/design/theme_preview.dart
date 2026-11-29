import 'package:flutter/material.dart';

import '../../../core/design/app_text.dart';
import '../../../models/app_theme.dart';

class ThemeUsagePreview extends StatelessWidget {
  final double scale;
  final AppColorScheme scheme;
  final String label;

  const ThemeUsagePreview({
    super.key,
    required this.scale,
    required this.scheme,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14 * s),
      decoration: BoxDecoration(
        color: scheme.background,
        borderRadius: BorderRadius.circular(28 * s),
        border: Border.all(color: scheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PreviewHeader(scale: s, scheme: scheme, label: label),
          SizedBox(height: 14 * s),
          _PreviewSearch(scale: s, scheme: scheme),
          SizedBox(height: 12 * s),
          _PreviewSettingsCard(scale: s, scheme: scheme),
          SizedBox(height: 12 * s),
          _PreviewPracticeCard(scale: s, scheme: scheme),
          SizedBox(height: 12 * s),
          _PreviewActionRow(scale: s, scheme: scheme),
        ],
      ),
    );
  }
}

class AutomaticThemeUsagePreview extends StatelessWidget {
  final double scale;
  final AppColorScheme light;
  final AppColorScheme dark;

  const AutomaticThemeUsagePreview({
    super.key,
    required this.scale,
    required this.light,
    required this.dark,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Column(
      children: [
        ThemeUsagePreview(
          scale: s,
          scheme: light,
          label: 'Light preview',
        ),
        SizedBox(height: 12 * s),
        ThemeUsagePreview(
          scale: s,
          scheme: dark,
          label: 'Dark preview',
        ),
      ],
    );
  }
}

class ThemeColorRows extends StatelessWidget {
  final double scale;
  final AppColorScheme scheme;
  final String label;

  const ThemeColorRows({
    super.key,
    required this.scale,
    required this.scheme,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colors = _uniqueSortedColors(scheme);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SmallLabel(
          scale: scale,
          text: label,
          color: scheme.mutedText,
        ),
        SizedBox(height: 7 * scale),
        Wrap(
          spacing: 7 * scale,
          runSpacing: 7 * scale,
          children: colors.map((item) {
            return Tooltip(
              message: item.label,
              child: Container(
                width: 19 * scale,
                height: 19 * scale,
                decoration: BoxDecoration(
                  color: item.color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _borderFor(item.color),
                    width: 1,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class AutomaticThemeColorRows extends StatelessWidget {
  final double scale;
  final AppColorScheme light;
  final AppColorScheme dark;

  const AutomaticThemeColorRows({
    super.key,
    required this.scale,
    required this.light,
    required this.dark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ThemeColorRows(
          scale: scale,
          scheme: light,
          label: 'Light colours',
        ),
        SizedBox(height: 12 * scale),
        ThemeColorRows(
          scale: scale,
          scheme: dark,
          label: 'Dark colours',
        ),
      ],
    );
  }
}

class _PreviewHeader extends StatelessWidget {
  final double scale;
  final AppColorScheme scheme;
  final String label;

  const _PreviewHeader({
    required this.scale,
    required this.scheme,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Row(
      children: [
        Icon(
          Icons.arrow_back_rounded,
          color: scheme.primary,
          size: 18 * s,
        ),
        SizedBox(width: 10 * s),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.font(
              AppFontStyle.cormorantGaramond,
              size: 22 * s,
              weight: FontWeight.w800,
              color: scheme.text,
              minSize: 12,
            ),
          ),
        ),
        Icon(
          Icons.edit_rounded,
          color: scheme.primary,
          size: 17 * s,
        ),
      ],
    );
  }
}

class _PreviewSearch extends StatelessWidget {
  final double scale;
  final AppColorScheme scheme;

  const _PreviewSearch({
    required this.scale,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Container(
      height: 38 * s,
      padding: EdgeInsets.symmetric(horizontal: 12 * s),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18 * s),
        border: Border.all(color: scheme.border),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            color: scheme.primary,
            size: 16 * s,
          ),
          SizedBox(width: 8 * s),
          Expanded(
            child: Text(
              'Search',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.font(
                AppFontStyle.inter,
                size: 11 * s,
                weight: FontWeight.w600,
                color: scheme.mutedText,
                minSize: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewSettingsCard extends StatelessWidget {
  final double scale;
  final AppColorScheme scheme;

  const _PreviewSettingsCard({
    required this.scale,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12 * s),
      decoration: BoxDecoration(
        color: scheme.card,
        borderRadius: BorderRadius.circular(22 * s),
        border: Border.all(color: scheme.border),
      ),
      child: Row(
        children: [
          Container(
            width: 36 * s,
            height: 36 * s,
            decoration: BoxDecoration(
              color: scheme.chip,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.palette_outlined,
              color: scheme.primary,
              size: 18 * s,
            ),
          ),
          SizedBox(width: 12 * s),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TextLine(scale: s, widthFactor: 0.58, color: scheme.text),
                SizedBox(height: 7 * s),
                _TextLine(
                  scale: s,
                  widthFactor: 0.92,
                  color: scheme.mutedText,
                  height: 5,
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: scheme.primary,
            size: 20 * s,
          ),
        ],
      ),
    );
  }
}

class _PreviewPracticeCard extends StatelessWidget {
  final double scale;
  final AppColorScheme scheme;

  const _PreviewPracticeCard({
    required this.scale,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12 * s),
      decoration: BoxDecoration(
        color: scheme.card,
        borderRadius: BorderRadius.circular(22 * s),
        border: Border.all(color: scheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _TextLine(scale: s, widthFactor: 0.62, color: scheme.text),
          SizedBox(height: 8 * s),
          _TextLine(
            scale: s,
            widthFactor: 0.94,
            color: scheme.mutedText,
            height: 5,
          ),
          SizedBox(height: 11 * s),
          Row(
            children: [
              _SemanticChip(
                scale: s,
                background: scheme.chip,
                border: scheme.border,
                accent: scheme.primary,
              ),
              SizedBox(width: 7 * s),
              _SemanticChip(
                scale: s,
                background: scheme.softSurface,
                border: scheme.border,
                accent: scheme.secondary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PreviewActionRow extends StatelessWidget {
  final double scale;
  final AppColorScheme scheme;

  const _PreviewActionRow({
    required this.scale,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Row(
      children: [
        Expanded(
          child: Container(
            height: 30 * s,
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ),
        SizedBox(width: 9 * s),
        Expanded(
          child: Container(
            height: 30 * s,
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: scheme.border),
            ),
          ),
        ),
      ],
    );
  }
}

class _TextLine extends StatelessWidget {
  final double scale;
  final double widthFactor;
  final Color color;
  final double height;

  const _TextLine({
    required this.scale,
    required this.widthFactor,
    required this.color,
    this.height = 7,
  });

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      alignment: Alignment.centerLeft,
      child: Container(
        height: height * scale,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}

class _SemanticChip extends StatelessWidget {
  final double scale;
  final Color background;
  final Color border;
  final Color accent;

  const _SemanticChip({
    required this.scale,
    required this.background,
    required this.border,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 54 * scale,
      height: 18 * scale,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          margin: EdgeInsets.only(left: 8 * scale),
          width: 15 * scale,
          height: 5 * scale,
          decoration: BoxDecoration(
            color: accent,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
    );
  }
}

class _SmallLabel extends StatelessWidget {
  final double scale;
  final String text;
  final Color color;

  const _SmallLabel({
    required this.scale,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppText.font(
        AppFontStyle.inter,
        size: 11 * scale,
        weight: FontWeight.w800,
        color: color,
        minSize: 9,
      ),
    );
  }
}

class ThemeColorItem {
  final String label;
  final Color color;

  const ThemeColorItem({
    required this.label,
    required this.color,
  });
}

List<ThemeColorItem> _uniqueSortedColors(AppColorScheme scheme) {
  final source = [
    ThemeColorItem(label: 'Background', color: scheme.background),
    ThemeColorItem(label: 'Surface', color: scheme.surface),
    ThemeColorItem(label: 'Card', color: scheme.card),
    ThemeColorItem(label: 'Pale', color: scheme.pale),
    ThemeColorItem(label: 'Chip', color: scheme.chip),
    ThemeColorItem(label: 'Soft surface', color: scheme.softSurface),
    ThemeColorItem(label: 'Border', color: scheme.border),
    ThemeColorItem(label: 'Muted text', color: scheme.mutedText),
    ThemeColorItem(label: 'Icon', color: scheme.icon),
    ThemeColorItem(label: 'Text', color: scheme.text),
    ThemeColorItem(label: 'Secondary', color: scheme.secondary),
    ThemeColorItem(label: 'Primary', color: scheme.primary),
  ];

  final seen = <int>{};
  final unique = <ThemeColorItem>[];

  for (final item in source) {
    final key = _colorKey(item.color);
    if (seen.add(key)) unique.add(item);
  }

  unique.sort((a, b) {
    final ah = HSLColor.fromColor(a.color);
    final bh = HSLColor.fromColor(b.color);

    final lightness = bh.lightness.compareTo(ah.lightness);
    if (lightness != 0) return lightness;

    final saturation = ah.saturation.compareTo(bh.saturation);
    if (saturation != 0) return saturation;

    return ah.hue.compareTo(bh.hue);
  });

  return unique;
}

int _colorKey(Color color) {
  final a = (color.a * 255).round();
  final r = (color.r * 255).round();
  final g = (color.g * 255).round();
  final b = (color.b * 255).round();

  return Object.hash(a, r, g, b);
}

Color _borderFor(Color color) {
  final hsl = HSLColor.fromColor(color);

  return hsl.lightness > 0.82
      ? const Color(0x33000000)
      : const Color(0x55FFFFFF);
}