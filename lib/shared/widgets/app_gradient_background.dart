import 'dart:io';

import 'package:flutter/material.dart';

import '../../core/theme/theme_scope.dart';
import 'nineties_cali/nineties_cali_background.dart';

/// The screen-specific default background image.
///
/// When ThemeService.backgroundPresetId is `default_per_screen`, each screen keeps
/// its own original wallpaper. When another preset is selected, that wallpaper is
/// used app-wide as a placeholder until you add your final background assets.
enum AppGradientBackgroundType {
  myPractices,
  explore,
  myProfile,
  following,
  defaultBackground,
}

class AppGradientBackground extends StatelessWidget {
  const AppGradientBackground({
    super.key,
    this.type = AppGradientBackgroundType.defaultBackground,
    required this.child,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.overlayColor,
    this.overlayOpacity = 0.0,
  });

  final AppGradientBackgroundType type;
  final Widget child;
  final BoxFit fit;
  final Alignment alignment;
  final Color? overlayColor;
  final double overlayOpacity;

  static const Map<AppGradientBackgroundType, String> _screenAssets = {
    AppGradientBackgroundType.myPractices:
        'assets/backgrounds/my_profile_bg.webp',
    AppGradientBackgroundType.explore:
        'assets/backgrounds/explore_bg.webp',
    AppGradientBackgroundType.myProfile:
        'assets/backgrounds/my_practices_bg.webp',
    AppGradientBackgroundType.following:
        'assets/backgrounds/following_bg.webp',
    AppGradientBackgroundType.defaultBackground:
        'assets/backgrounds/default_bg.png',
  };

  /// Placeholder preset assets.
  ///
  /// These all point to assets you already use. Later you can replace the values
  /// with your real new background files, e.g. `assets/backgrounds/preset_01.webp`.
  static const Map<String, String> _presetAssets = {
    'liquid_pink': 'assets/backgrounds/default_bg.png',
    'my_practices': 'assets/backgrounds/my_practices_bg.webp',
    'explore': 'assets/backgrounds/explore_bg.webp',
    'my_profile': 'assets/backgrounds/my_profile_bg.webp',
    'following': 'assets/backgrounds/following_bg.webp',
  };

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    if (theme.isNinetiesCaliAesthetic) {
      return NinetiesCaliBackground(child: child);
    }

    final opacity = overlayOpacity.clamp(0.0, 1.0);
    final useBackgroundPhoto = theme.backgroundPhotosEnabled;
    final imageProvider = _resolveBackgroundImage(theme);

    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: theme.backgroundColor),

        if (useBackgroundPhoto && imageProvider != null) ...[
          Image(
            image: imageProvider,
            fit: fit,
            alignment: alignment,
            filterQuality: FilterQuality.high,
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.08),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.10),
                  ],
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),
        ],

        if (overlayColor != null && opacity > 0)
          Positioned.fill(
            child: ColoredBox(
              color: overlayColor!.withValues(alpha: opacity),
            ),
          ),

        Positioned.fill(child: child),
      ],
    );
  }

  ImageProvider? _resolveBackgroundImage(dynamic theme) {
    final customPath = theme.customBackgroundImagePath as String?;
    if (customPath != null && customPath.trim().isNotEmpty) {
      return FileImage(File(customPath));
    }

    final presetId = theme.backgroundPresetId as String;

    if (presetId == 'default_per_screen') {
      return AssetImage(_screenAssets[type]!);
    }

    return AssetImage(
      _presetAssets[presetId] ?? _screenAssets[type]!,
    );
  }
}
