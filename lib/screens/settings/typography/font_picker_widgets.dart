import 'package:flutter/material.dart';

import '../../../core/design/app_text.dart';
import '../../../core/theme/theme_scope.dart';
import '../../../models/app_theme.dart';

class FontPairPreview extends StatelessWidget {
  final double scale;
  final AppFontStyle headingFont;
  final AppFontStyle bodyFont;
  final String headingLabel;
  final String bodyLabel;

  const FontPairPreview({
    super.key,
    required this.scale,
    required this.headingFont,
    required this.bodyFont,
    required this.headingLabel,
    required this.bodyLabel,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          headingLabel,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.font(
            headingFont,
            size: 24 * s,
            weight: FontWeight.w700,
            color: theme.textColor,
          ),
        ),
        SizedBox(height: 4 * s),
        Text(
          bodyLabel,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.font(
            bodyFont,
            size: 15 * s,
            weight: FontWeight.w500,
            color: theme.mutedTextColor,
          ),
        ),
      ],
    );
  }
}

class FontDropdown extends StatelessWidget {
  final double scale;
  final String title;
  final AppFontStyle value;
  final ValueChanged<AppFontStyle> onChanged;

  const FontDropdown({
    super.key,
    required this.scale,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  Future<void> _openPicker(BuildContext context) async {
    final selected = await showModalBottomSheet<AppFontStyle>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _FontPickerSheet(
        scale: scale,
        title: title,
        selected: value,
      ),
    );

    if (selected != null && selected != value) {
      onChanged(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final useGlass = theme.glassEffectsEnabled;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 15 * s,
            weight: FontWeight.w800,
            color: useGlass ? Colors.white.withValues(alpha: 0.86) : theme.mutedTextColor,
          ),
        ),
        SizedBox(height: 8 * s),
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(22 * s),
            onTap: () => _openPicker(context),
            child: Ink(
              padding: EdgeInsets.symmetric(horizontal: 16 * s, vertical: 13 * s),
              decoration: BoxDecoration(
                color: useGlass
                    ? Colors.white.withValues(alpha: 0.16)
                    : theme.surfaceColor,
                borderRadius: BorderRadius.circular(22 * s),
                border: Border.all(
                  color: useGlass
                      ? Colors.white.withValues(alpha: 0.34)
                      : theme.borderColor,
                  width: 1.2,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      value.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.font(
                        value,
                        size: 16 * s,
                        weight: FontWeight.w700,
                        color: useGlass ? Colors.white : theme.textColor,
                      ),
                    ),
                  ),
                  SizedBox(width: 10 * s),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: useGlass ? Colors.white : theme.themeColor,
                    size: 24 * s,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FontPickerSheet extends StatelessWidget {
  final double scale;
  final String title;
  final AppFontStyle selected;

  const _FontPickerSheet({
    required this.scale,
    required this.title,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final media = MediaQuery.of(context);
    final useGlass = theme.glassEffectsEnabled;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        18 * s,
        0,
        18 * s,
        media.padding.bottom + 16 * s,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: media.size.height * 0.72,
          maxWidth: 680,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30 * s)),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: useGlass
                  ? Colors.white.withValues(alpha: 0.92)
                  : theme.solidCardColor,
              border: Border.all(
                color: useGlass
                    ? Colors.white.withValues(alpha: 0.48)
                    : theme.borderColor,
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 28 * s,
                  offset: Offset(0, -8 * s),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(18 * s, 14 * s, 10 * s, 10 * s),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.font(
                            theme.headingFontStyle,
                            size: 20 * s,
                            weight: FontWeight.w900,
                            color: theme.textColor,
                          ),
                        ),
                      ),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(
                          Icons.close_rounded,
                          color: theme.themeColor,
                          size: 24 * s,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: theme.borderColor.withValues(alpha: 0.35)),
                Flexible(
                  child: ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(14 * s, 12 * s, 14 * s, 16 * s),
                    itemCount: AppFontStyle.values.length,
                    separatorBuilder: (_, _) => SizedBox(height: 8 * s),
                    itemBuilder: (context, index) {
                      final font = AppFontStyle.values[index];
                      final isSelected = font == selected;

                      return _FontOptionTile(
                        scale: s,
                        font: font,
                        selected: isSelected,
                        onTap: () => Navigator.pop(context, font),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FontOptionTile extends StatelessWidget {
  final double scale;
  final AppFontStyle font;
  final bool selected;
  final VoidCallback onTap;

  const _FontOptionTile({
    required this.scale,
    required this.font,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20 * s),
        onTap: onTap,
        child: Ink(
          padding: EdgeInsets.symmetric(horizontal: 14 * s, vertical: 12 * s),
          decoration: BoxDecoration(
            color: selected
                ? theme.themeColor.withValues(alpha: 0.14)
                : theme.surfaceColor.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(20 * s),
            border: Border.all(
              color: selected ? theme.themeColor : theme.borderColor.withValues(alpha: 0.55),
              width: selected ? 1.8 : 1.1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      font.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.font(
                        font,
                        size: 18 * s,
                        weight: FontWeight.w800,
                        color: theme.textColor,
                      ),
                    ),
                    SizedBox(height: 4 * s),
                    Text(
                      'The quick brown fox',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.font(
                        font,
                        size: 13 * s,
                        weight: FontWeight.w500,
                        color: theme.mutedTextColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12 * s),
              AnimatedOpacity(
                opacity: selected ? 1 : 0,
                duration: const Duration(milliseconds: 140),
                child: Icon(
                  Icons.check_circle_rounded,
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
