// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';

import '../core/design/app_scale.dart';
import '../core/design/app_screen_layout.dart';
import '../core/design/app_text.dart';
import '../core/theme/theme_scope.dart';

import '../models/videoclip.dart';

import 'settings_screen.dart';
import 'videoclip_details_screen.dart';

import '/../shared/widgets/app_gradient_background.dart';
import '/../shared/widgets/glass_card.dart';

class MyProfileScreen extends StatefulWidget {
  final List<VideoClip> uploadedVideos;
  final List<VideoClip> favoriteVideos;
  final Set<String> favoriteVideoIds;
  final ValueChanged<String> onToggleFavorite;
  final VoidCallback onUploadVideo;

  const MyProfileScreen({
    super.key,
    required this.uploadedVideos,
    required this.favoriteVideos,
    required this.favoriteVideoIds,
    required this.onToggleFavorite,
    required this.onUploadVideo,
  });

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  int currentTab = 0;

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final media = MediaQuery.of(context);
    final isLandscape = media.orientation == Orientation.landscape;

    final horizontalPadding = AppScreenLayout.horizontalPadding(context, s);
    final visibleVideos =
        currentTab == 0 ? widget.uploadedVideos : widget.favoriteVideos;

    return AppGradientBackground(
      type: AppGradientBackgroundType.myProfile,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            28 * s,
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
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: _SettingsButton(scale: s),
                  ),
                  SizedBox(height: 18 * s),
                  _ProfileHeader(
                    scale: s,
                    uploadedCount: widget.uploadedVideos.length,
                    onUploadVideo: widget.onUploadVideo,
                  ),
                  SizedBox(height: 28 * s),
                  Row(
                    children: [
                      Expanded(
                        child: _TabButton(
                          scale: s,
                          label: 'Uploads',
                          selected: currentTab == 0,
                          onTap: () => setState(() => currentTab = 0),
                        ),
                      ),
                      SizedBox(width: 14 * s),
                      Expanded(
                        child: _TabButton(
                          scale: s,
                          label: 'Favoriten',
                          selected: currentTab == 1,
                          onTap: () => setState(() => currentTab = 1),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 28 * s),
                  if (visibleVideos.isEmpty)
                    _EmptyProfileState(
                      scale: s,
                      text: currentTab == 0
                          ? 'Du hast noch keine Videos hochgeladen.'
                          : 'Du hast noch keine Favoriten markiert.',
                    )
                  else
                    ...visibleVideos.map(
                      (clip) => Padding(
                        padding: EdgeInsets.only(bottom: 24 * s),
                        child: _ProfileVideoCard(
                          scale: s,
                          clip: clip,
                          isFavorite: widget.favoriteVideoIds.contains(clip.id),
                          onFavoriteTap: () => widget.onToggleFavorite(clip.id),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsButton extends StatelessWidget {
  final double scale;

  const _SettingsButton({
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return IconButton(
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => const SettingsScreen(),
          ),
        );
      },
      icon: Icon(
        Icons.settings_outlined,
        color: theme.photoIconColor,
        size: 30 * s,
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final double scale;
  final int uploadedCount;
  final VoidCallback onUploadVideo;

  const _ProfileHeader({
    required this.scale,
    required this.uploadedCount,
    required this.onUploadVideo,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 36,
      ninetiesCaliTitle: 'My Account',
      padding: EdgeInsets.all(34 * s),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 124 * s,
              height: 124 * s,
              alignment: Alignment.center,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: theme.glassEffectsEnabled
                    ? Colors.white.withValues(alpha: 0.18)
                    : theme.solidSoftSurfaceColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.adaptiveBorderColor,
                ),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'MK',
                  maxLines: 1,
                  overflow: TextOverflow.visible,
                  softWrap: false,
                  textAlign: TextAlign.center,
                  style: AppText.font(
                    theme.headingFontStyle,
                    size: 38 * s,
                    weight: FontWeight.w700,
                    color: theme.themeColor,
                    role: AppTextRole.avatarInitials,
                  ),
                ),
              ),
            ),

            SizedBox(height: 28 * s),

            Center(
              child: Text(
                'Mein Konto',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
                textAlign: TextAlign.center,
                style: AppText.font(
                  theme.headingFontStyle,
                  size: 42 * s,
                  weight: FontWeight.w700,
                  color: theme.adaptiveTextColor,
                  role: AppTextRole.screenTitle,
                ),
              ),
            ),

            SizedBox(height: 24 * s),

            Center(
              child: Text(
                '$uploadedCount Videos',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
                textAlign: TextAlign.center,
                style: AppText.font(
                  theme.bodyFontStyle,
                  size: 22 * s,
                  weight: FontWeight.w700,
                  color: theme.themeColor,
                ),
              ),
            ),

            SizedBox(height: 30 * s),

            Center(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(36 * s),
                  onTap: onUploadVideo,
                  child: Ink(
                    padding: EdgeInsets.symmetric(
                      horizontal: 28 * s,
                      vertical: 16 * s,
                    ),
                    decoration: BoxDecoration(
                      color: theme.themeColor,
                      borderRadius: BorderRadius.circular(36 * s),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.upload_outlined,
                          color: Colors.white,
                          size: 30 * s,
                        ),

                        SizedBox(width: 14 * s),

                        Text(
                          'Video hochladen',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          softWrap: false,
                          textAlign: TextAlign.center,
                          style: AppText.font(
                            theme.bodyFontStyle,
                            size: 24 * s,
                            weight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final double scale;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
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
      child: Container(
        height: 58 * s,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 10 * s),
        decoration: BoxDecoration(
          color: selected ? theme.themeColor : theme.adaptiveCardColor,
          borderRadius: BorderRadius.circular(24 * s),
          border: Border.all(
            color: selected ? theme.themeColor : theme.adaptiveBorderColor,
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          softWrap: false,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 18 * s,
            weight: FontWeight.w700,
            color: selected ? Colors.white : theme.adaptiveTextColor,
          ),
        ),
      ),
    );
  }
}

class _EmptyProfileState extends StatelessWidget {
  final double scale;
  final String text;

  const _EmptyProfileState({
    required this.scale,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 30,
      ninetiesCaliTitle: 'Profile Status',
      padding: EdgeInsets.all(28 * s),
      child: Text(
        text,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: AppText.font(
          theme.bodyFontStyle,
          size: 20 * s,
          weight: FontWeight.w500,
          color: theme.adaptiveMutedTextColor,
        ),
      ),
    );
  }
}

class _ProfileVideoCard extends StatelessWidget {
  final double scale;
  final VideoClip clip;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const _ProfileVideoCard({
    required this.scale,
    required this.clip,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 28,
      ninetiesCaliTitle: clip.title,
      padding: EdgeInsets.all(18 * s),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => VideoclipDetailsScreen(
              clip: clip,
            ),
          ),
        );
      },
      child: Row(
        children: [
          Container(
            width: 64 * s,
            height: 64 * s,
            decoration: BoxDecoration(
              color: theme.glassEffectsEnabled
                  ? Colors.white.withValues(alpha: 0.18)
                  : theme.solidSoftSurfaceColor,
              shape: BoxShape.circle,
              border: Border.all(color: theme.adaptiveBorderColor),
            ),
            child: Icon(
              Icons.play_arrow_rounded,
              color: theme.themeColor,
              size: 36 * s,
            ),
          ),
          SizedBox(width: 16 * s),
          Expanded(
            child: Text(
              clip.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
              style: AppText.font(
                theme.bodyFontStyle,
                size: 21 * s,
                weight: FontWeight.w700,
                color: theme.adaptiveTextColor,
              ),
            ),
          ),
          SizedBox(width: 8 * s),
          IconButton(
            constraints: BoxConstraints(
              minWidth: 42 * s,
              minHeight: 42 * s,
            ),
            padding: EdgeInsets.zero,
            onPressed: onFavoriteTap,
            icon: Icon(
              isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: theme.themeColor,
              size: 28 * s,
            ),
          ),
        ],
      ),
    );
  }
}
