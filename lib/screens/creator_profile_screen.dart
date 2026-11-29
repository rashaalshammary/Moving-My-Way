import 'package:flutter/material.dart';

import '../core/design/app_scale.dart';
import '../core/design/app_text.dart';
import '../core/theme/theme_scope.dart';

import '../models/videoclip.dart';

import 'videoclip_details_screen.dart';

import '../shared/widgets/app_gradient_background.dart';

class CreatorProfileScreen extends StatelessWidget {
  final String creatorName;
  final String initials;
  final String subtitle;
  final List<VideoClip> videos;

  const CreatorProfileScreen({
    super.key,
    required this.creatorName,
    required this.initials,
    required this.subtitle,
    required this.videos,
  });

  @override
  Widget build(BuildContext context) {
  final s = AppScale.of(context);
  final theme = ThemeScope.of(context);

  return Scaffold(
    backgroundColor: theme.backgroundColor,
    body: AppGradientBackground(
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(31 * s, 34 * s, 31 * s, 140 * s),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
                icon: Icon(Icons.arrow_back, color: theme.themeColor, size: 34 * s),
                onPressed: () => Navigator.pop(context),
              ),
              SizedBox(height: 22 * s),
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 126 * s,
                      height: 126 * s,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: theme.colors.chip,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        initials,
                        style: AppText.font(
                          theme.headingFontStyle,
                          size: 42 * s,
                          weight: FontWeight.w700,
                          color: theme.themeColor,
                        ),
                      ),
                    ),
                    SizedBox(height: 22 * s),
                    Text(
                      creatorName,
                      style: AppText.font(
                        theme.headingFontStyle,
                        size: 38 * s,
                        weight: FontWeight.w700,
                        color: theme.textColor,
                      ),
                    ),
                    SizedBox(height: 8 * s),
                    Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: AppText.font(
                        theme.bodyFontStyle,
                        size: 20 * s,
                        weight: FontWeight.w500,
                        color: theme.mutedTextColor,
                      ),
                    ),
                    SizedBox(height: 16 * s),
                    Text(
                      '${videos.length} Videos',
                      style: AppText.font(
                        theme.bodyFontStyle,
                        size: 20 * s,
                        weight: FontWeight.w700,
                        color: theme.themeColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40 * s),
              Text(
                'Videos',
                style: AppText.font(
                  theme.headingFontStyle,
                  size: 30 * s,
                  weight: FontWeight.w700,
                  color: theme.textColor,
                ),
              ),
              SizedBox(height: 22 * s),
              ...videos.map(
                (clip) => Padding(
                  padding: EdgeInsets.only(bottom: 18 * s),
                  child: _CreatorVideoRow(
                    scale: s,
                    clip: clip,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}

class _CreatorVideoRow extends StatelessWidget {
  final double scale;
  final VideoClip clip;

  const _CreatorVideoRow({
    required this.scale,
    required this.clip,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(28 * s),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => VideoclipDetailsScreen(
                clip: clip,
                canEdit: false,
              ),
            ),
          );
        },
        child: Ink(
          padding: EdgeInsets.all(18 * s),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(28 * s),
          ),
          child: Row(
            children: [
              Container(
                width: 72 * s,
                height: 72 * s,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: theme.colors.chip,
                  borderRadius: BorderRadius.circular(22 * s),
                ),
                child: clip.thumbnailAssetPath == null
                    ? Icon(
                        Icons.play_arrow_rounded,
                        color: theme.themeColor,
                        size: 38 * s,
                      )
                    : Image.asset(
                        clip.thumbnailAssetPath!,
                        fit: BoxFit.cover,
                      ),
              ),
              SizedBox(width: 16 * s),
              Expanded(
                child: Text(
                  clip.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.font(
                    theme.bodyFontStyle,
                    size: 21 * s,
                    weight: FontWeight.w700,
                    color: theme.textColor,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.themeColor,
                size: 30 * s,
              ),
            ],
          ),
        ),
      ),
    );
  }
}