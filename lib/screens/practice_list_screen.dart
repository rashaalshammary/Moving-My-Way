import 'package:flutter/material.dart';

import '../core/design/app_scale.dart';
import '../core/design/app_text.dart';
import '../core/theme/theme_scope.dart';

import '../data/mock/mock_data.dart';

import 'practice_details_screen.dart';

import '../shared/widgets/app_gradient_background.dart';
import '../shared/widgets/glass_card.dart';

class PracticeListScreen extends StatelessWidget {
  const PracticeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);

    final titleColor = theme.glassEffectsEnabled ? Colors.white : theme.textColor;
    final mutedColor = theme.glassEffectsEnabled
        ? Colors.white.withValues(alpha: 0.82)
        : theme.mutedTextColor;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppGradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(31 * s, 40 * s, 31 * s, 140 * s),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Meine ${theme.practicePlural}',
                      style: AppText.font(
                        theme.headingFontStyle,
                        size: 38 * s,
                        weight: FontWeight.w900,
                        color: titleColor,
                        role: AppTextRole.screenTitle,
                      ),
                    ),
                    SizedBox(height: 28 * s),
                    ...MockData.practices.map(
                      (practice) => Padding(
                        padding: EdgeInsets.only(bottom: 14 * s),
                        child: GlassCard(
                          scale: s,
                          radius: 28,
                          padding: EdgeInsets.all(18 * s),
                          color: theme.glassEffectsEnabled
                              ? Colors.white.withValues(alpha: 0.20)
                              : theme.cardColor,
                          borderColor: theme.glassEffectsEnabled
                              ? Colors.white.withValues(alpha: 0.34)
                              : theme.borderColor,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PracticeDetailsScreen(
                                  practice: practice,
                                ),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      practice.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppText.font(
                                        theme.headingFontStyle,
                                        size: 20 * s,
                                        weight: FontWeight.w900,
                                        color: titleColor,
                                      ),
                                    ),
                                    SizedBox(height: 5 * s),
                                    Text(
                                      '${practice.clipCount} Übungen • ${practice.totalDuration.inMinutes} min',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppText.font(
                                        theme.bodyFontStyle,
                                        size: 14 * s,
                                        weight: FontWeight.w600,
                                        color: mutedColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.chevron_right_rounded,
                                color: theme.themeColor,
                                size: 26 * s,
                              ),
                            ],
                          ),
                        ),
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
