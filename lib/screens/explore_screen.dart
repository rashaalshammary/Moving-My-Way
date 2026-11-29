

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../services/video_source_resolver.dart';

import '../core/design/app_scale.dart';
import '../core/design/app_screen_layout.dart';
import '../core/design/app_text.dart';
import '../core/theme/theme_scope.dart';

import '../models/enums.dart';
import '../models/videoclip.dart';

import 'videoclip_details_screen.dart';

import '/../shared/widgets/app_gradient_background.dart';
import '/../shared/widgets/glass_card.dart';


Color _photoTextColor(dynamic theme) {
  return theme.backgroundPhotosEnabled ? Colors.white : theme.textColor;
}

Color _photoMutedTextColor(dynamic theme) {
  return theme.backgroundPhotosEnabled
      ? Colors.white.withValues(alpha: 0.82)
      : theme.mutedTextColor;
}

Color _adaptiveTextColor(dynamic theme) {
  return theme.glassEffectsEnabled ? Colors.white : theme.textColor;
}

Color _adaptiveMutedTextColor(dynamic theme) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: 0.82)
      : theme.mutedTextColor;
}

Color _adaptiveCardColor(dynamic theme, {double glassAlpha = 0.22}) {
  return theme.glassEffectsEnabled
      ? theme.cardColor.withValues(alpha: glassAlpha)
      : theme.solidCardColor;
}

Color _adaptiveSurfaceColor(dynamic theme, {double glassAlpha = 0.18}) {
  return theme.glassEffectsEnabled
      ? theme.surfaceColor.withValues(alpha: glassAlpha)
      : theme.solidSurfaceColor;
}

Color _adaptiveBorderColor(dynamic theme, {double glassAlpha = 0.28}) {
  return theme.glassEffectsEnabled
      ? Colors.white.withValues(alpha: glassAlpha)
      : theme.borderColor;
}

class ExploreScreen extends StatefulWidget {
  final List<VideoClip> videos;
  final Set<String> favoriteVideoIds;
  final ValueChanged<String> onToggleFavorite;

  const ExploreScreen({
    super.key,
    required this.videos,
    required this.favoriteVideoIds,
    required this.onToggleFavorite,
  });

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController searchController = TextEditingController();

  String searchQuery = '';
  bool filtersExpanded = false;

  final Set<BodyRegion> selectedBodyRegions = {};
  Rythm? selectedRythm;
  VideoType? selectedVideoType;
  VideoEnvironment? selectedEnvironment;

  int get activeFilterCount {
    return selectedBodyRegions.length +
        (selectedRythm == null ? 0 : 1) +
        (selectedVideoType == null ? 0 : 1) +
        (selectedEnvironment == null ? 0 : 1);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<VideoClip> get filteredVideos {
    final query = searchQuery.trim().toLowerCase();

    return widget.videos.where((clip) {
      final matchesSearch = query.isEmpty ||
          clip.title.toLowerCase().contains(query) ||
          clip.description.toLowerCase().contains(query) ||
          clip.creatorName.toLowerCase().contains(query) ||
          clip.bodyRegions.map((e) => e.name).join(' ').toLowerCase().contains(query) ||
          clip.rythm.name.toLowerCase().contains(query) ||
          clip.videoType.name.toLowerCase().contains(query) ||
          clip.environment.name.toLowerCase().contains(query);

      final matchesBodyRegions = selectedBodyRegions.isEmpty ||
          selectedBodyRegions.any((region) => clip.bodyRegions.contains(region));

      final matchesRythm =
          selectedRythm == null || clip.rythm == selectedRythm;

      final matchesVideoType =
          selectedVideoType == null || clip.videoType == selectedVideoType;

      final matchesEnvironment =
          selectedEnvironment == null || clip.environment == selectedEnvironment;

      return matchesSearch &&
          matchesBodyRegions &&
          matchesRythm &&
          matchesVideoType &&
          matchesEnvironment;
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      selectedBodyRegions.clear();
      selectedRythm = null;
      selectedVideoType = null;
      selectedEnvironment = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);
    final videos = filteredVideos;

    return AppGradientBackground(
      type: AppGradientBackgroundType.defaultBackground,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppScreenLayout.horizontalPadding(context, s),
            40 * s,
            AppScreenLayout.horizontalPadding(context, s),
            36 * s,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: AppScreenLayout.maxContentWidth(
                  context,
                  nineties: 680,
                  liquid: 760,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              Text(
                'Entdecken',
                style: AppText.font(
                  theme.headingFontStyle,
                  size: 50 * s,
                  weight: FontWeight.w800,
                  color: _photoTextColor(theme),
                ),
              ),
              SizedBox(height: 28 * s),
              _SearchBox(
                scale: s,
                controller: searchController,
                onChanged: (value) {
                  setState(() => searchQuery = value);
                },
                onClear: () {
                  searchController.clear();
                  setState(() => searchQuery = '');
                },
              ),
              SizedBox(height: 22 * s),
              _FilterPanel(
                scale: s,
                expanded: filtersExpanded,
                activeFilterCount: activeFilterCount,
                selectedBodyRegions: selectedBodyRegions,
                selectedRythm: selectedRythm,
                selectedVideoType: selectedVideoType,
                selectedEnvironment: selectedEnvironment,
                onToggleExpanded: () {
                  setState(() => filtersExpanded = !filtersExpanded);
                },
                onClearFilters: _clearFilters,
                onBodyRegionTap: (region) {
                  setState(() {
                    selectedBodyRegions.contains(region)
                        ? selectedBodyRegions.remove(region)
                        : selectedBodyRegions.add(region);
                  });
                },
                onRythmTap: (rythm) {
                  setState(() {
                    selectedRythm = selectedRythm == rythm ? null : rythm;
                  });
                },
                onVideoTypeTap: (type) {
                  setState(() {
                    selectedVideoType = selectedVideoType == type ? null : type;
                  });
                },
                onEnvironmentTap: (environment) {
                  setState(() {
                    selectedEnvironment =
                        selectedEnvironment == environment ? null : environment;
                  });
                },
              ),
              SizedBox(height: 34 * s),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${videos.length} Videos verfügbar',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.font(
                        theme.bodyFontStyle,
                        size: 24 * s,
                        weight: FontWeight.w700,
                        color: _photoTextColor(theme),
                      ),
                    ),
                  ),
                  if (searchQuery.trim().isNotEmpty || activeFilterCount > 0)
                    Text(
                      'Filter aktiv',
                      style: AppText.font(
                        theme.bodyFontStyle,
                        size: 17 * s,
                        weight: FontWeight.w700,
                        color: theme.themeColor,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 24 * s),
              if (videos.isEmpty)
                _EmptySearchState(scale: s)
              else
                ...videos.map(
                  (clip) => Padding(
                    padding: EdgeInsets.only(bottom: 28 * s),
                    child: _ExploreVideoCard(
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

class _SearchBox extends StatelessWidget {
  final double scale;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const _SearchBox({
    required this.scale,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 28,
      padding: EdgeInsets.zero,
      ninetiesCaliShowTitleBar: false,
      color: _adaptiveCardColor(theme),
      borderColor: _adaptiveBorderColor(theme),
      child: SizedBox(
        height: 72 * s,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20 * s),
          child: Row(
            children: [
              Icon(Icons.search_rounded, color: theme.themeColor, size: 28 * s),
              SizedBox(width: 14 * s),
              Expanded(
                child: TextField(
                  controller: controller,
                  onChanged: onChanged,
                  style: AppText.font(
                    theme.bodyFontStyle,
                    size: 21 * s,
                    weight: FontWeight.w600,
                    color: _adaptiveTextColor(theme),
                  ),
                  cursorColor: theme.themeColor,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Videos suchen',
                    hintStyle: AppText.font(
                      theme.bodyFontStyle,
                      size: 30 * s,
                      weight: FontWeight.w800,
                      color: _adaptiveMutedTextColor(theme),
                    ),
                  ),
                ),
              ),
              if (controller.text.isNotEmpty)
                IconButton(
                  onPressed: onClear,
                  icon: Icon(
                    Icons.close_rounded,
                    color: theme.themeColor,
                    size: 24 * s,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterPanel extends StatelessWidget {
  final double scale;
  final bool expanded;
  final int activeFilterCount;
  final Set<BodyRegion> selectedBodyRegions;
  final Rythm? selectedRythm;
  final VideoType? selectedVideoType;
  final VideoEnvironment? selectedEnvironment;
  final VoidCallback onToggleExpanded;
  final VoidCallback onClearFilters;
  final ValueChanged<BodyRegion> onBodyRegionTap;
  final ValueChanged<Rythm> onRythmTap;
  final ValueChanged<VideoType> onVideoTypeTap;
  final ValueChanged<VideoEnvironment> onEnvironmentTap;

  const _FilterPanel({
    required this.scale,
    required this.expanded,
    required this.activeFilterCount,
    required this.selectedBodyRegions,
    required this.selectedRythm,
    required this.selectedVideoType,
    required this.selectedEnvironment,
    required this.onToggleExpanded,
    required this.onClearFilters,
    required this.onBodyRegionTap,
    required this.onRythmTap,
    required this.onVideoTypeTap,
    required this.onEnvironmentTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: s,
      radius: 28,
      padding: EdgeInsets.zero,
      ninetiesCaliShowTitleBar: false,
      color: _adaptiveCardColor(theme),
      borderColor: _adaptiveBorderColor(theme),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        width: double.infinity,
        child: Column(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onToggleExpanded,
              child: Container(
                height: 72 * s,
                padding: EdgeInsets.symmetric(horizontal: 22 * s),
                child: Row(
                  children: [
                    Icon(
                      Icons.filter_alt_outlined,
                      color: theme.themeColor,
                      size: 28 * s,
                    ),
                    SizedBox(width: 14 * s),
                    Expanded(
                      child: Text(
                        activeFilterCount == 0
                            ? 'Filter'
                            : 'Filter ($activeFilterCount)',
                        style: AppText.font(
                          theme.bodyFontStyle,
                          size: 23 * s,
                          weight: FontWeight.w700,
                          color: theme.themeColor,
                        ),
                      ),
                    ),
                    if (activeFilterCount > 0)
                      TextButton(
                        onPressed: onClearFilters,
                        child: Text(
                          'Zurücksetzen',
                          style: TextStyle(color: theme.themeColor),
                        ),
                      ),
                    AnimatedRotation(
                      turns: expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 180),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: theme.themeColor,
                        size: 30 * s,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (expanded)
              Padding(
                padding: EdgeInsets.fromLTRB(22 * s, 0, 22 * s, 24 * s),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _FilterGroupTitle(scale: s, text: 'Körperregionen'),
                    SizedBox(height: 12 * s),
                    _BodyRegionChips(
                      scale: s,
                      selected: selectedBodyRegions,
                      onTap: onBodyRegionTap,
                    ),
                    SizedBox(height: 24 * s),
                    _FilterGroupTitle(scale: s, text: 'Rhythmus'),
                    SizedBox(height: 12 * s),
                    _RythmChips(
                      scale: s,
                      selected: selectedRythm,
                      onTap: onRythmTap,
                    ),
                    SizedBox(height: 24 * s),
                    _FilterGroupTitle(scale: s, text: 'Videoart'),
                    SizedBox(height: 12 * s),
                    _VideoTypeChips(
                      scale: s,
                      selected: selectedVideoType,
                      onTap: onVideoTypeTap,
                    ),
                    SizedBox(height: 24 * s),
                    _FilterGroupTitle(scale: s, text: 'Umgebung'),
                    SizedBox(height: 12 * s),
                    _EnvironmentChips(
                      scale: s,
                      selected: selectedEnvironment,
                      onTap: onEnvironmentTap,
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

class _FilterGroupTitle extends StatelessWidget {
  final double scale;
  final String text;

  const _FilterGroupTitle({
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
        size: 20 * scale,
        weight: FontWeight.w700,
        color: _adaptiveTextColor(theme),
      ),
    );
  }
}

class _BodyRegionChips extends StatelessWidget {
  final double scale;
  final Set<BodyRegion> selected;
  final ValueChanged<BodyRegion> onTap;

  const _BodyRegionChips({
    required this.scale,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 9 * scale,
      runSpacing: 10 * scale,
      children: BodyRegion.values.map((item) {
        return _FilterChipButton(
          scale: scale,
          label: item.name,
          selected: selected.contains(item),
          onTap: () => onTap(item),
        );
      }).toList(),
    );
  }
}

class _RythmChips extends StatelessWidget {
  final double scale;
  final Rythm? selected;
  final ValueChanged<Rythm> onTap;

  const _RythmChips({
    required this.scale,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 9 * scale,
      runSpacing: 10 * scale,
      children: Rythm.values.map((item) {
        return _FilterChipButton(
          scale: scale,
          label: item.name,
          selected: selected == item,
          onTap: () => onTap(item),
        );
      }).toList(),
    );
  }
}

class _VideoTypeChips extends StatelessWidget {
  final double scale;
  final VideoType? selected;
  final ValueChanged<VideoType> onTap;

  const _VideoTypeChips({
    required this.scale,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 9 * scale,
      runSpacing: 10 * scale,
      children: VideoType.values.map((item) {
        return _FilterChipButton(
          scale: scale,
          label: item.name,
          selected: selected == item,
          onTap: () => onTap(item),
        );
      }).toList(),
    );
  }
}

class _EnvironmentChips extends StatelessWidget {
  final double scale;
  final VideoEnvironment? selected;
  final ValueChanged<VideoEnvironment> onTap;

  const _EnvironmentChips({
    required this.scale,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 9 * scale,
      runSpacing: 10 * scale,
      children: VideoEnvironment.values.map((item) {
        return _FilterChipButton(
          scale: scale,
          label: item.name,
          selected: selected == item,
          onTap: () => onTap(item),
        );
      }).toList(),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  final double scale;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChipButton({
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
        padding: EdgeInsets.symmetric(horizontal: 13 * s, vertical: 8 * s),
        decoration: BoxDecoration(
          color: selected ? theme.themeColor : theme.surfaceColor,
          borderRadius: BorderRadius.circular(18 * s),
          border: Border.all(
            color: selected ? theme.themeColor : _adaptiveBorderColor(theme),
            width: 1.2,
          ),
        ),
        child: Text(
          label,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 16 * s,
            weight: FontWeight.w700,
            color: selected ? Colors.white : _adaptiveTextColor(theme),
          ),
        ),
      ),
    );
  }
}

class _EmptySearchState extends StatelessWidget {
  final double scale;

  const _EmptySearchState({required this.scale});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return GlassCard(
      scale: scale,
      radius: 30,
      ninetiesCaliTitle: 'No Results',
      padding: EdgeInsets.all(28 * scale),
      color: _adaptiveCardColor(theme),
      borderColor: _adaptiveBorderColor(theme),
      child: Text(
        'Keine passenden Videos gefunden.',
        style: AppText.font(
          theme.bodyFontStyle,
          size: 21 * scale,
          weight: FontWeight.w500,
          color: _adaptiveMutedTextColor(theme),
        ),
      ),
    );
  }
}

class _ExploreVideoCard extends StatelessWidget {
  final double scale;
  final VideoClip clip;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const _ExploreVideoCard({
    required this.scale,
    required this.clip,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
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
      child: GlassCard(
        scale: s,
        radius: 30,
        ninetiesCaliTitle: clip.title,
        padding: EdgeInsets.zero,
        color: _adaptiveCardColor(theme),
        borderColor: _adaptiveBorderColor(theme),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _RuntimeVideoThumbnail(
              clip: clip,
              scale: s,
              isFavorite: isFavorite,
              onFavoriteTap: onFavoriteTap,
            ),
            Padding(
              padding: EdgeInsets.all(20 * s),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    clip.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.font(
                      theme.headingFontStyle,
                      size: 26 * s,
                      weight: FontWeight.w700,
                      color: _adaptiveTextColor(theme),
                    ),
                  ),
                  SizedBox(height: 8 * s),
                  Text(
                    clip.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.font(
                      theme.bodyFontStyle,
                      size: 18 * s,
                      weight: FontWeight.w500,
                      color: _adaptiveTextColor(theme),
                    ),
                  ),
                  SizedBox(height: 12 * s),
                  Text(
                    'Creator: ${clip.creatorName}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.font(
                      theme.bodyFontStyle,
                      size: 16 * s,
                      weight: FontWeight.w500,
                      color: _adaptiveMutedTextColor(theme),
                    ),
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

class _RuntimeVideoThumbnail extends StatefulWidget {
  final VideoClip clip;
  final double scale;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const _RuntimeVideoThumbnail({
    required this.clip,
    required this.scale,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  State<_RuntimeVideoThumbnail> createState() => _RuntimeVideoThumbnailState();
}

class _RuntimeVideoThumbnailState extends State<_RuntimeVideoThumbnail> {
  VideoPlayerController? controller;
  VideoSourceHandle? _videoHandle;
  bool failed = false;

  @override
  void initState() {
    super.initState();
    _loadThumbnailFrame();
  }

  @override
  void didUpdateWidget(covariant _RuntimeVideoThumbnail oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.clip.videoAssetPath != widget.clip.videoAssetPath) {
      _disposeController();
      failed = false;
      _loadThumbnailFrame();
    }
  }

  @override
  void dispose() {
    _disposeController();
    super.dispose();
  }

  Future<void> _disposeController() async {
    final oldHandle = _videoHandle;
    controller = null;
    _videoHandle = null;
    await oldHandle?.dispose();
  }

  Future<void> _loadThumbnailFrame() async {
    if (widget.clip.thumbnailAssetPath != null) return;

    VideoSourceHandle? handle;
    try {
      final path = widget.clip.videoAssetPath;

      handle = await VideoSourceHandle.create(path);
      final videoController = handle.controller;

      await videoController.initialize();
      await videoController.pause();
      await videoController.seekTo(Duration.zero);

      if (!mounted) {
        await handle.dispose();
        return;
      }

      setState(() {
        _videoHandle = handle;
        controller = videoController;
        failed = false;
      });
    } catch (_) {
      await handle?.dispose();
      if (!mounted) return;
      setState(() => failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
    final theme = ThemeScope.of(context);
    final video = controller;

    return Container(
      height: 270 * s,
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colors.chip,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30 * s),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (widget.clip.thumbnailAssetPath != null)
            Image.asset(
              widget.clip.thumbnailAssetPath!,
              fit: BoxFit.cover,
            )
          else if (video != null && video.value.isInitialized)
            FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: video.value.size.width,
                height: video.value.size.height,
                child: VideoPlayer(video),
              ),
            )
          else
            Center(
              child: Icon(
                failed ? Icons.video_file_outlined : Icons.play_circle_fill_rounded,
                color: theme.themeColor,
                size: 72 * s,
              ),
            ),
          Center(
            child: Container(
              width: 76 * s,
              height: 76 * s,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.28),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 48 * s,
              ),
            ),
          ),
          Positioned(
            top: 14 * s,
            right: 14 * s,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(100),
                onTap: widget.onFavoriteTap,
                child: Container(
                  width: 46 * s,
                  height: 46 * s,
                  decoration: BoxDecoration(
                    color: _adaptiveCardColor(theme),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    widget.isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: theme.themeColor,
                    size: 28 * s,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
