import 'package:flutter/material.dart';

import 'package:movingmyway/core/design/app_colors.dart';
import 'package:movingmyway/core/design/app_text.dart';
import 'package:movingmyway/core/theme/theme_scope.dart';

import '../../models/videoclip.dart';
import '../../core/visual_modes/nineties_cali_tokens.dart';
import 'nineties_cali/nineties_cali_window.dart';

class VideoCard extends StatelessWidget {
  final VideoClip clip;
  final double scale;
  final VoidCallback? onTap;

  const VideoCard({
    super.key,
    required this.clip,
    required this.scale,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final s = scale;

    if (theme.isNinetiesCaliAesthetic) {
      return NinetiesCaliWindow(
        title: clip.title,
        icon: Icons.movie_filter_rounded,
        onTap: onTap,
        padding: EdgeInsets.all(14 * s),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 180 * s,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: NinetiesCaliTokens.softPink,
                border: Border.all(color: NinetiesCaliTokens.line, width: 1.4),
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                size: 56 * s,
                color: NinetiesCaliTokens.hotPink,
              ),
            ),
            SizedBox(height: 14 * s),
            Text(
              clip.title,
              style: NinetiesCaliTokens.pixel(
                size: 12 * s,
                color: NinetiesCaliTokens.ink,
              ),
            ),
            SizedBox(height: 8 * s),
            Text(
              clip.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: NinetiesCaliTokens.soft(
                size: 20 * s,
                color: NinetiesCaliTokens.mutedInk,
              ),
            ),
          ],
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.palePink,
          borderRadius: BorderRadius.circular(34 * s),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 280 * s,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD9EC),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(34 * s),
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 18 * s,
                    left: 18 * s,
                    child: _IconCircle(
                      scale: s,
                      icon: Icons.cloud_download_outlined,
                    ),
                  ),
                  Positioned(
                    top: 18 * s,
                    right: 18 * s,
                    child: _IconCircle(
                      scale: s,
                      icon: Icons.lock_outline,
                    ),
                  ),
                  Center(
                    child: Container(
                      width: 86 * s,
                      height: 86 * s,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.play_arrow_rounded,
                        size: 52 * s,
                        color: theme.themeColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(22 * s),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    clip.title,
                    style: AppText.font(
                      theme.fontStyle,
                      size: 27 * s,
                      weight: FontWeight.w700,
                      color: theme.themeColor,
                    ),
                  ),
                  SizedBox(height: 8 * s),
                  Text(
                    clip.description,
                    style: AppText.font(
                      theme.fontStyle,
                      size: 19 * s,
                      weight: FontWeight.w500,
                      color: theme.themeColor,
                    ),
                  ),
                  SizedBox(height: 18 * s),
                  Row(
                    children: [
                      _Tag(
                        scale: s,
                        text: clip.rythm.name,
                      ),
                      SizedBox(width: 10 * s),
                      _DurationTag(
                        scale: s,
                        duration: clip.duration,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconCircle extends StatelessWidget {
  final double scale;
  final IconData icon;

  const _IconCircle({
    required this.scale,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Container(
      width: 44 * s,
      height: 44 * s,
      decoration: BoxDecoration(
        color: AppColors.darkIcon,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: 22 * s,
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final double scale;
  final String text;

  const _Tag({
    required this.scale,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final s = scale;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16 * s,
        vertical: 8 * s,
      ),
      decoration: BoxDecoration(
        color: AppColors.chipPink,
        borderRadius: BorderRadius.circular(20 * s),
      ),
      child: Text(
        text,
        style: AppText.font(
          theme.fontStyle,
          size: 18 * s,
          weight: FontWeight.w600,
          color: theme.themeColor,
        ),
      ),
    );
  }
}

class _DurationTag extends StatelessWidget {
  final double scale;
  final Duration duration;

  const _DurationTag({
    required this.scale,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final s = scale;

    final seconds = duration.inSeconds;
    final text = seconds >= 60 ? '${duration.inMinutes}:00 min' : '${duration.inSeconds}s';

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16 * s,
        vertical: 8 * s,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20 * s),
      ),
      child: Text(
        text,
        style: AppText.font(
          theme.fontStyle,
          size: 18 * s,
          weight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
    );
  }
}