import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';

class VideoEditTextField extends StatelessWidget {
  final double scale;
  final String label;
  final TextEditingController controller;
  final int maxLines;

  const VideoEditTextField({
    super.key,
    required this.scale,
    required this.label,
    required this.controller,
    required this.maxLines,
  });

  Color _fieldFill(Color textColor) {
    final isDark = textColor.computeLuminance() > 0.72;
    return isDark
        ? Colors.white.withValues(alpha: 0.10)
        : Colors.white.withValues(alpha: 0.94);
  }

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final fieldFill = _fieldFill(theme.textColor);
    final labelColor = theme.textColor.withValues(alpha: 0.72);

    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: AppText.font(
        theme.bodyFontStyle,
        size: 17 * s,
        weight: FontWeight.w600,
        color: theme.textColor,
      ),
      cursorColor: theme.themeColor,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppText.font(
          theme.bodyFontStyle,
          size: 15 * s,
          weight: FontWeight.w700,
          color: labelColor,
        ),
        floatingLabelStyle: AppText.font(
          theme.bodyFontStyle,
          size: 15 * s,
          weight: FontWeight.w800,
          color: theme.themeColor,
        ),
        filled: true,
        fillColor: fieldFill,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 18 * s,
          vertical: 16 * s,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22 * s),
          borderSide: BorderSide(
            color: theme.borderColor.withValues(alpha: 0.55),
            width: 1.2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22 * s),
          borderSide: BorderSide(
            color: theme.themeColor.withValues(alpha: 0.78),
            width: 1.8,
          ),
        ),
      ),
    );
  }
}

class VideoEditGroupTitle extends StatelessWidget {
  final double scale;
  final String text;

  const VideoEditGroupTitle({
    super.key,
    required this.scale,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Text(
      text,
      style: AppText.font(
        theme.bodyFontStyle,
        size: 18 * scale,
        weight: FontWeight.w800,
        color: theme.textColor,
      ),
    );
  }
}

class VideoEnumChoiceRow<T> extends StatelessWidget {
  final double scale;
  final List<T> values;
  final T selected;
  final String Function(T item) labelBuilder;
  final ValueChanged<T> onSelected;

  const VideoEnumChoiceRow({
    super.key,
    required this.scale,
    required this.values,
    required this.selected,
    required this.labelBuilder,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 9 * scale,
      runSpacing: 10 * scale,
      children: values.map((item) {
        return VideoChoiceChipButton(
          scale: scale,
          label: labelBuilder(item),
          selected: item == selected,
          onTap: () => onSelected(item),
        );
      }).toList(),
    );
  }
}

class VideoChoiceChipButton extends StatelessWidget {
  final double scale;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const VideoChoiceChipButton({
    super.key,
    required this.scale,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: EdgeInsets.symmetric(
          horizontal: 13 * s,
          vertical: 8 * s,
        ),
        decoration: BoxDecoration(
          color: selected
              ? theme.themeColor.withValues(alpha: 0.84)
              : Colors.white.withValues(alpha: 0.86),
          borderRadius: BorderRadius.circular(18 * s),
          border: Border.all(
            color: selected
                ? theme.themeColor.withValues(alpha: 0.86)
                : theme.borderColor.withValues(alpha: 0.45),
            width: 1.2,
          ),
        ),
        child: Text(
          label,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 16 * s,
            weight: FontWeight.w700,
            color: selected ? Colors.white : theme.textColor,
          ),
        ),
      ),
    );
  }
}

class VideoSaveButton extends StatelessWidget {
  final double scale;
  final String label;
  final VoidCallback onTap;

  const VideoSaveButton({
    super.key,
    required this.scale,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(26 * s),
        onTap: onTap,
        child: Ink(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 18 * s),
          decoration: BoxDecoration(
            color: theme.themeColor,
            borderRadius: BorderRadius.circular(26 * s),
          ),
          child: Center(
            child: Text(
              label,
              style: AppText.font(
                theme.bodyFontStyle,
                size: 18 * s,
                weight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
