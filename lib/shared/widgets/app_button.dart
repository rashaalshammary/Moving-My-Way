import 'package:flutter/material.dart';

import '../../core/design/app_colors.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final bool filled;
  final double height;

  const AppButton({
    super.key,
    required this.text,
    this.onTap,
    this.filled = true,
    this.height = 72,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: filled ? AppColors.softPink : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: filled
              ? null
              : Border.all(
                  color: AppColors.borderPink,
                  width: 1.5,
                ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: filled ? Colors.white : AppColors.hotPink,
          ),
        ),
      ),
    );
  }
}