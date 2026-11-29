import 'package:flutter/material.dart';

import '../core/design/app_scale.dart';
import '../core/design/app_screen_layout.dart';
import '../core/design/app_text.dart';
import '../core/theme/theme_scope.dart';

import '../data/mock/mock_data.dart';

import '../models/videoclip.dart';

import 'creator_profile_screen.dart';

import '../shared/widgets/app_gradient_background.dart';
import '../shared/widgets/glass_card.dart';

class FollowingScreen extends StatelessWidget {
  const FollowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final seedVideos = MockData.videos;
    final creators = _buildCreators(seedVideos);

    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);
    final media = MediaQuery.of(context);
    final isLandscape = media.orientation == Orientation.landscape;

    final horizontalPadding = AppScreenLayout.horizontalPadding(context, s);

    return Scaffold(
      backgroundColor: theme.backgroundColor,
      body: AppGradientBackground(
        type: AppGradientBackgroundType.following,
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              40 * s,
              horizontalPadding,
              140 * s,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: AppScreenLayout.maxContentWidth(
                    context,
                    nineties: 620,
                    liquid: 760,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Folge ich',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.font(
                        theme.headingFontStyle,
                        size: 50 * s,
                        weight: FontWeight.w700,
                        color: theme.photoTextColor,
                        role: AppTextRole.screenTitle,
                      ),
                    ),
                    SizedBox(height: 17 * s),
                    Text(
                      'Creator-Konten, denen du folgst',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.font(
                        theme.bodyFontStyle,
                        size: 25 * s,
                        weight: FontWeight.w500,
                        color: theme.photoMutedTextColor,
                      ),
                    ),
                    SizedBox(height: 42 * s),
                    ...creators.map(
                      (creator) => Padding(
                        padding: EdgeInsets.only(bottom: 20 * s),
                        child: _FollowingCreatorCard(
                          scale: s,
                          creator: creator,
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

  List<_CreatorPreview> _buildCreators(List<VideoClip> videos) {
    final grouped = <String, List<VideoClip>>{};

    for (final video in videos) {
      grouped.putIfAbsent(video.creatorName, () => []);
      grouped[video.creatorName]!.add(video);
    }

    return grouped.entries.map((entry) {
      final name = entry.key;
      final videos = entry.value;

      return _CreatorPreview(
        name: name,
        initials: _initialsFromName(name),
        subtitle: name == 'FeelGood Library'
            ? 'Official seed library'
            : 'Mobility · Stretching · Calm Flow',
        videos: videos,
      );
    }).toList();
  }

  String _initialsFromName(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));

    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    }

    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }
}

class _CreatorPreview {
  final String name;
  final String initials;
  final String subtitle;
  final List<VideoClip> videos;

  const _CreatorPreview({
    required this.name,
    required this.initials,
    required this.subtitle,
    required this.videos,
  });
}

class _FollowingCreatorCard extends StatelessWidget {
  final double scale;
  final _CreatorPreview creator;

  const _FollowingCreatorCard({
    required this.scale,
    required this.creator,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 32,
      padding: EdgeInsets.all(22 * s),
      ninetiesCaliTitle: creator.name,
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => CreatorProfileScreen(
              creatorName: creator.name,
              initials: creator.initials,
              subtitle: creator.subtitle,
              videos: creator.videos,
            ),
          ),
        );
      },
      child: Row(
        children: [
          Container(
            width: 72 * s,
            height: 72 * s,
            alignment: Alignment.center,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: theme.glassEffectsEnabled
                  ? Colors.white.withValues(alpha: 0.18)
                  : theme.solidSoftSurfaceColor,
              shape: BoxShape.circle,
              border: Border.all(color: theme.adaptiveBorderColor),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                creator.initials,
                maxLines: 1,
                overflow: TextOverflow.visible,
                softWrap: false,
                style: AppText.font(
                  theme.headingFontStyle,
                  size: 24 * s,
                  weight: FontWeight.w700,
                  color: theme.themeColor,
                  role: AppTextRole.avatarInitials,
                ),
              ),
            ),
          ),
          SizedBox(width: 18 * s),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  creator.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false,
                  style: AppText.font(
                    theme.headingFontStyle,
                    size: 25 * s,
                    weight: FontWeight.w700,
                    color: theme.adaptiveTextColor,
                  ),
                ),
                SizedBox(height: 5 * s),
                Text(
                  creator.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false,
                  style: AppText.font(
                    theme.bodyFontStyle,
                    size: 17 * s,
                    weight: FontWeight.w500,
                    color: theme.adaptiveMutedTextColor,
                  ),
                ),
                SizedBox(height: 7 * s),
                Text(
                  '${creator.videos.length} Videos',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false,
                  style: AppText.font(
                    theme.bodyFontStyle,
                    size: 16 * s,
                    weight: FontWeight.w700,
                    color: theme.themeColor,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10 * s),
          Icon(
            Icons.chevron_right_rounded,
            color: theme.themeColor,
            size: 30 * s,
          ),
        ],
      ),
    );
  }
}
