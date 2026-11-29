import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/practice_playlist.dart';

class PracticeHeader extends StatelessWidget {
  final PracticePlaylist practice;
  final double scale;
  final bool canEdit;
  final VoidCallback onEdit;

  const PracticeHeader({
    super.key,
    required this.practice,
    required this.scale,
    required this.canEdit,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(100),
                onTap: () => Navigator.of(context).maybePop(),
                child: Container(
                  width: 90 * s,
                  height: 90 * s,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.38),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 42 * s,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(width: 14 * s),

            Expanded(
              child: Text(
                practice.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppText.font(
                  theme.headingFontStyle,
                  size: 42 * s,
                  weight: FontWeight.w700,
                  color: Colors.white,
                  role: AppTextRole.screenTitle,
                ),
              ),
            ),

            if (canEdit)
              Padding(
                padding: EdgeInsets.only(left: 10 * s),
                child: IconButton(
                  tooltip: '${theme.practiceSingular} bearbeiten',
                  icon: Icon(
                    Icons.edit_rounded,
                    color: Colors.white,
                    size: 42 * s,
                  ),
                  onPressed: onEdit,
                ),
              ),
          ],
        ),

        SizedBox(height: 14 * s),

        Padding(
          padding: EdgeInsets.only(left: 7 * s),
          child: Text(
            practice.description,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: AppText.font(
              theme.bodyFontStyle,
              size: 23 * s,
              weight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
        ),
      ],
    );
  }
}