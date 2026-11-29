import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';



class PracticeEditTextField extends StatelessWidget {
  final double scale;
  final String label;
  final TextEditingController controller;
  final int maxLines;

  const PracticeEditTextField({
    super.key,
    required this.scale,
    required this.label,
    required this.controller,
    required this.maxLines,
  });

  Color _getFieldFill(Color textColor) {
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    _getFieldFill(theme.textColor);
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
        fillColor: Colors.white,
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

class PracticeSectionTitle extends StatelessWidget {
  final double scale;
  final String text;

  const PracticeSectionTitle({
    super.key,
    required this.scale,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppText.font(
        theme.bodyFontStyle,
        size: 18 * scale,
        weight: FontWeight.w800,
        color: theme.textColor,
      ),
    );
  }
}

class PracticeInfoBox extends StatelessWidget {
  final double scale;
  final String text;

  const PracticeInfoBox({
    super.key,
    required this.scale,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16 * scale),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.86),
        borderRadius: BorderRadius.circular(20 * scale),
        border: Border.all(color: theme.borderColor.withValues(alpha: 0.45)),
      ),
      child: Text(
        text,
        style: AppText.font(
          theme.bodyFontStyle,
          size: 15 * scale,
          weight: FontWeight.w600,
          color: theme.mutedTextColor,
        ),
      ),
    );
  }
}

class PracticeSaveButton extends StatelessWidget {
  final double scale;
  final String label;
  final VoidCallback onTap;

  const PracticeSaveButton({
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
