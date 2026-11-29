part of '../practice_player_screen.dart';

class _CoverVideo extends StatelessWidget {
  final VideoPlayerController controller;

  const _CoverVideo({required this.controller});

  @override
  Widget build(BuildContext context) {
    final videoSize = controller.value.size;
    final aspectRatio = controller.value.aspectRatio == 0
        ? 16 / 9
        : controller.value.aspectRatio;

    return LayoutBuilder(
      builder: (context, constraints) {
        final sourceSize = videoSize == Size.zero ? Size(aspectRatio, 1) : videoSize;

        return ClipRect(
          child: FittedBox(
            fit: BoxFit.cover,
            alignment: Alignment.center,
            child: SizedBox(
              width: sourceSize.width,
              height: sourceSize.height,
              child: VideoPlayer(controller),
            ),
          ),
        );
      },
    );
  }
}

class _StandardTopControls extends StatelessWidget {
  final double scale;
  final bool visible;
  final bool fullScreenVideo;
  final String title;
  final VoidCallback onBack;
  final VoidCallback onToggleUi;
  final VoidCallback onToggleFullScreen;

  const _StandardTopControls({
    required this.scale,
    required this.visible,
    required this.fullScreenVideo,
    required this.title,
    required this.onBack,
    required this.onToggleUi,
    required this.onToggleFullScreen,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Positioned.fill(
      child: IgnorePointer(
        ignoring: !visible,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 180),
          opacity: visible ? 1 : 0,
          child: Align(
            alignment: Alignment.topCenter,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(18 * s, 14 * s, 18 * s, 0),
                child: Row(
                  children: [
                    _FloatingStandardButton(
                      scale: s,
                      icon: Icons.arrow_back_rounded,
                      label: 'Back',
                      onTap: onBack,
                    ),
                    SizedBox(width: 12 * s),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 17 * s,
                          shadows: const [Shadow(color: Colors.black, blurRadius: 8)],
                        ),
                      ),
                    ),
                    SizedBox(width: 12 * s),
                    _FloatingStandardButton(
                      scale: s,
                      icon: Icons.visibility_off_rounded,
                      label: 'Hide',
                      onTap: onToggleUi,
                    ),
                    SizedBox(width: 8 * s),
                    _FloatingStandardButton(
                      scale: s,
                      icon: fullScreenVideo
                          ? Icons.fullscreen_exit_rounded
                          : Icons.fullscreen_rounded,
                      label: fullScreenVideo ? 'Fit' : 'Fill',
                      onTap: onToggleFullScreen,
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

class _StandardBottomControls extends StatelessWidget {
  final double scale;
  final bool visible;
  final bool landscape;
  final bool fullScreenVideo;
  final VideoClip clip;
  final VideoPlayerController controller;
  final List<VideoClip> clips;
  final int currentIndex;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onTogglePlayPause;
  final ValueChanged<int> onSelectClip;

  const _StandardBottomControls({
    required this.scale,
    required this.visible,
    required this.landscape,
    required this.fullScreenVideo,
    required this.clip,
    required this.controller,
    required this.clips,
    required this.currentIndex,
    required this.onPrevious,
    required this.onNext,
    required this.onTogglePlayPause,
    required this.onSelectClip,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Positioned.fill(
      child: IgnorePointer(
        ignoring: !visible,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 180),
          opacity: visible ? 1 : 0,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  landscape ? 22 * s : 31 * s,
                  0,
                  landscape ? 22 * s : 31 * s,
                  landscape ? 22 * s : 42 * s,
                ),
                child: SingleChildScrollView(
                  reverse: true,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.all(fullScreenVideo ? 14 * s : 20 * s),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: fullScreenVideo ? 0.54 : 0.45),
                          borderRadius: BorderRadius.circular(28 * s),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              clip.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: fullScreenVideo ? 18 * s : 24 * s,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            if (!fullScreenVideo) ...[
                              SizedBox(height: 8 * s),
                              Text(
                                clip.description,
                                maxLines: landscape ? 1 : 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16 * s,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                            SizedBox(height: fullScreenVideo ? 12 * s : 18 * s),
                            VideoProgressIndicator(
                              controller,
                              allowScrubbing: true,
                              padding: EdgeInsets.zero,
                            ),
                            SizedBox(height: fullScreenVideo ? 12 * s : 18 * s),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _PlayerButton(scale: s, icon: Icons.skip_previous_rounded, onTap: onPrevious),
                                SizedBox(width: 16 * s),
                                _PlayerButton(
                                  scale: s,
                                  icon: controller.value.isPlaying
                                      ? Icons.pause_rounded
                                      : Icons.play_arrow_rounded,
                                  large: true,
                                  onTap: onTogglePlayPause,
                                ),
                                SizedBox(width: 16 * s),
                                _PlayerButton(scale: s, icon: Icons.skip_next_rounded, onTap: onNext),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (clips.length > 1 && !fullScreenVideo) ...[
                        SizedBox(height: 12 * s),
                        SizedBox(
                          height: 76 * s,
                          child: _StandardPlaylistStrip(
                            scale: s,
                            clips: clips,
                            currentIndex: currentIndex,
                            onSelectClip: onSelectClip,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StandardPlaylistStrip extends StatelessWidget {
  final double scale;
  final List<VideoClip> clips;
  final int currentIndex;
  final ValueChanged<int> onSelectClip;

  const _StandardPlaylistStrip({
    required this.scale,
    required this.clips,
    required this.currentIndex,
    required this.onSelectClip,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: clips.length,
      separatorBuilder: (_, _) => SizedBox(width: 10 * s),
      itemBuilder: (context, index) {
        final clip = clips[index];
        final selected = index == currentIndex;

        return GestureDetector(
          onTap: () => onSelectClip(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: 124 * s,
            padding: EdgeInsets.all(4 * s),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: selected ? 0.70 : 0.44),
              borderRadius: BorderRadius.circular(14 * s),
              border: Border.all(
                color: selected ? Colors.white : Colors.white.withValues(alpha: 0.36),
                width: selected ? 2 : 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10 * s),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _StandardThumbnailImage(path: clip.thumbnailAssetPath),
                  ColoredBox(color: Colors.black.withValues(alpha: 0.16)),
                  Center(
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 30 * s,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StandardThumbnailImage extends StatelessWidget {
  final String? path;

  const _StandardThumbnailImage({required this.path});

  @override
  Widget build(BuildContext context) {
    final cleanPath = path?.trim();
    if (cleanPath == null || cleanPath.isEmpty) {
      return const ColoredBox(color: Color(0xFF333333));
    }

    if (cleanPath.startsWith('assets/')) {
      return Image.asset(cleanPath, fit: BoxFit.cover);
    }

    return VideoThumbnailImage(path: cleanPath);
  }
}

class _FloatingStandardButton extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _FloatingStandardButton({
    required this.scale,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Material(
      color: Colors.black.withValues(alpha: 0.52),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12 * s, vertical: 9 * s),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 19 * s),
              SizedBox(width: 6 * s),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13 * s,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlayerButton extends StatelessWidget {
  final double scale;
  final IconData icon;
  final VoidCallback onTap;
  final bool large;

  const _PlayerButton({
    required this.scale,
    required this.icon,
    required this.onTap,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Material(
      color: Colors.white.withValues(alpha: 0.14),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: large ? 76 * s : 56 * s,
          height: large ? 76 * s : 56 * s,
          alignment: Alignment.center,
          child: Icon(
            icon,
            color: Colors.white,
            size: large ? 38 * s : 30 * s,
          ),
        ),
      ),
    );
  }
}
