import 'dart:io';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../../core/visual_modes/nineties_cali_tokens.dart';
import '../../../models/videoclip.dart';

class NinetiesCaliMediaPlayer extends StatefulWidget {
  final double scale;
  final List<VideoClip> clips;
  final int currentIndex;
  final VideoPlayerController controller;
  final VoidCallback onBack;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onTogglePlayPause;
  final ValueChanged<int> onSelectClip;

  const NinetiesCaliMediaPlayer({
    super.key,
    required this.scale,
    required this.clips,
    required this.currentIndex,
    required this.controller,
    required this.onBack,
    required this.onPrevious,
    required this.onNext,
    required this.onTogglePlayPause,
    required this.onSelectClip,
  });

  @override
  State<NinetiesCaliMediaPlayer> createState() =>
      _NinetiesCaliMediaPlayerState();
}

class _NinetiesCaliMediaPlayerState extends State<NinetiesCaliMediaPlayer> {
  bool immersiveLayout = false;
  bool immersiveOverlayVisible = true;

  VideoClip get currentClip => widget.clips[widget.currentIndex];

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;

    if (immersiveLayout) {
      return SizedBox.expand(
        child: _ImmersiveVideoOnly(
          scale: s,
          clips: widget.clips,
          currentIndex: widget.currentIndex,
          controller: widget.controller,
          onBack: widget.onBack,
          onRestore: () {
            setState(() {
              immersiveLayout = false;
              immersiveOverlayVisible = true;
            });
          },
          overlayVisible: immersiveOverlayVisible,
          onToggleOverlay: () {
            setState(() {
              immersiveOverlayVisible = !immersiveOverlayVisible;
            });
          },
          onPrevious: widget.onPrevious,
          onNext: widget.onNext,
          onTogglePlayPause: widget.onTogglePlayPause,
          onSelectClip: widget.onSelectClip,
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final landscape = constraints.maxWidth > constraints.maxHeight;

        final outerPadding = EdgeInsets.all(landscape ? 14 * s : 18 * s);
        final maxWidth = landscape ? 1120.0 : 720.0;
        final maxHeight = landscape ? 640.0 : constraints.maxHeight;

        return Padding(
          padding: outerPadding,
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: maxWidth,
                maxHeight: maxHeight,
              ),
              child: _MediaChrome(
                scale: s,
                immersive: false,
                title: 'Video Player',
                onBack: widget.onBack,
                onToggleImmersive: () {
                  setState(() {
                    immersiveLayout = true;
                    immersiveOverlayVisible = true;
                  });
                },
                child: landscape
                    ? _LandscapeBody(
                        scale: s,
                        immersive: false,
                        clips: widget.clips,
                        currentIndex: widget.currentIndex,
                        controller: widget.controller,
                        onBack: widget.onBack,
                        onPrevious: widget.onPrevious,
                        onNext: widget.onNext,
                        onTogglePlayPause: widget.onTogglePlayPause,
                        onSelectClip: widget.onSelectClip,
                      )
                    : _PortraitBody(
                        scale: s,
                        immersive: false,
                        clips: widget.clips,
                        currentIndex: widget.currentIndex,
                        controller: widget.controller,
                        onBack: widget.onBack,
                        onPrevious: widget.onPrevious,
                        onNext: widget.onNext,
                        onTogglePlayPause: widget.onTogglePlayPause,
                        onSelectClip: widget.onSelectClip,
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ImmersiveVideoOnly extends StatelessWidget {
  final double scale;
  final List<VideoClip> clips;
  final int currentIndex;
  final VideoPlayerController controller;
  final VoidCallback onBack;
  final VoidCallback onRestore;
  final bool overlayVisible;
  final VoidCallback onToggleOverlay;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onTogglePlayPause;
  final ValueChanged<int> onSelectClip;

  const _ImmersiveVideoOnly({
    required this.scale,
    required this.clips,
    required this.currentIndex,
    required this.controller,
    required this.onBack,
    required this.onRestore,
    required this.overlayVisible,
    required this.onToggleOverlay,
    required this.onPrevious,
    required this.onNext,
    required this.onTogglePlayPause,
    required this.onSelectClip,
  });

  VideoClip get currentClip => clips[currentIndex];

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return ColoredBox(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onToggleOverlay,
            child: _CoverVideo(controller: controller),
          ),
          AnimatedOpacity(
            duration: const Duration(milliseconds: 180),
            opacity: overlayVisible ? 1 : 0,
            child: const _ImmersiveVignette(),
          ),
          IgnorePointer(
            ignoring: !overlayVisible,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 180),
              opacity: overlayVisible ? 1 : 0,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned(
                    top: 10 * s,
                    left: 10 * s,
                    right: 10 * s,
                    child: SafeArea(
                      bottom: false,
                      child: _TapShield(
                        child: Row(
                          children: [
                            _FloatingButton(
                              scale: s,
                              icon: Icons.arrow_back_rounded,
                              label: 'Back',
                              onTap: onBack,
                            ),
                            SizedBox(width: 8 * s),
                            Expanded(
                              child: Text(
                                currentClip.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: NinetiesCaliTokens.pixel(
                                  size: 9 * s,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(width: 8 * s),
                            _FloatingButton(
                              scale: s,
                              icon: Icons.visibility_off_rounded,
                              label: 'Hide UI',
                              onTap: onToggleOverlay,
                            ),
                            SizedBox(width: 8 * s),
                            _FloatingButton(
                              scale: s,
                              icon: Icons.fullscreen_exit_rounded,
                              label: 'Restore',
                              onTap: onRestore,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 10 * s,
                    right: 10 * s,
                    bottom: 10 * s,
                    child: SafeArea(
                      top: false,
                      child: _TapShield(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _ImmersiveControls(
                              scale: s,
                              clip: currentClip,
                              controller: controller,
                              onPrevious: onPrevious,
                              onNext: onNext,
                              onTogglePlayPause: onTogglePlayPause,
                            ),
                            if (clips.length > 1) ...[
                              SizedBox(height: 8 * s),
                              SizedBox(
                                height: 68 * s,
                                child: _ImmersiveThumbnailStrip(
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
                ],
              ),
            ),
          ),
          if (!overlayVisible)
            Positioned(
              right: 10 * s,
              bottom: 10 * s,
              child: SafeArea(
                top: false,
                left: false,
                child: _FloatingButton(
                  scale: s,
                  icon: Icons.visibility_rounded,
                  label: 'Show UI',
                  onTap: onToggleOverlay,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TapShield extends StatelessWidget {
  final Widget child;

  const _TapShield({required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {},
      child: child,
    );
  }
}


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
        final sourceSize = videoSize == Size.zero
            ? Size(aspectRatio, 1)
            : videoSize;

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

class _ImmersiveVignette extends StatelessWidget {
  const _ImmersiveVignette();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withValues(alpha: 0.44),
            Colors.transparent,
            Colors.transparent,
            Colors.black.withValues(alpha: 0.58),
          ],
          stops: const [0.0, 0.25, 0.58, 1.0],
        ),
      ),
    );
  }
}

class _ImmersiveControls extends StatelessWidget {
  final double scale;
  final VideoClip clip;
  final VideoPlayerController controller;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onTogglePlayPause;

  const _ImmersiveControls({
    required this.scale,
    required this.clip,
    required this.controller,
    required this.onPrevious,
    required this.onNext,
    required this.onTogglePlayPause,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10 * s, vertical: 8 * s),
      decoration: BoxDecoration(
        color: const Color(0xFF24131F).withValues(alpha: 0.78),
        border: Border.all(
          color: NinetiesCaliTokens.hotPink.withValues(alpha: 0.90),
          width: 1.3,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  clip.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: NinetiesCaliTokens.pixel(
                    size: 8.5 * s,
                    color: NinetiesCaliTokens.bubblePink,
                  ),
                ),
              ),
              SizedBox(width: 8 * s),
              _SmallControl(scale: s, icon: Icons.skip_previous_rounded, onTap: onPrevious),
              SizedBox(width: 6 * s),
              _SmallControl(
                scale: s,
                icon: controller.value.isPlaying
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
                onTap: onTogglePlayPause,
                primary: true,
              ),
              SizedBox(width: 6 * s),
              _SmallControl(scale: s, icon: Icons.skip_next_rounded, onTap: onNext),
            ],
          ),
          SizedBox(height: 8 * s),
          VideoProgressIndicator(
            controller,
            allowScrubbing: true,
            padding: EdgeInsets.zero,
            colors: const VideoProgressColors(
              playedColor: Color(0xFFFF3B8D),
              bufferedColor: Color(0xFFFF9AC8),
              backgroundColor: Color(0xFFFFFBF6),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImmersiveThumbnailStrip extends StatelessWidget {
  final double scale;
  final List<VideoClip> clips;
  final int currentIndex;
  final ValueChanged<int> onSelectClip;

  const _ImmersiveThumbnailStrip({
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
      separatorBuilder: (_, _) => SizedBox(width: 8 * s),
      itemBuilder: (context, index) {
        final clip = clips[index];
        final selected = index == currentIndex;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onSelectClip(index),
          child: Container(
            width: 112 * s,
            padding: EdgeInsets.all(4 * s),
            decoration: BoxDecoration(
              color: selected
                  ? NinetiesCaliTokens.hotPink.withValues(alpha: 0.84)
                  : const Color(0xFF24131F).withValues(alpha: 0.70),
              border: Border.all(
                color: selected ? Colors.white : NinetiesCaliTokens.hotPink,
                width: selected ? 1.8 : 1.1,
              ),
            ),
            child: _VideoThumb(
              scale: s,
              compact: true,
              clip: clip,
              selected: selected,
            ),
          ),
        );
      },
    );
  }
}

class _FloatingButton extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _FloatingButton({
    required this.scale,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 9 * scale, vertical: 7 * scale),
        decoration: BoxDecoration(
          color: const Color(0xFF24131F).withValues(alpha: 0.76),
          border: Border.all(
            color: NinetiesCaliTokens.hotPink.withValues(alpha: 0.88),
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 17 * scale),
            SizedBox(width: 5 * scale),
            Text(
              label,
              style: NinetiesCaliTokens.soft(
                size: 15 * scale,
                color: Colors.white,
                weight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MediaChrome extends StatelessWidget {
  final double scale;
  final bool immersive;
  final String title;
  final VoidCallback onBack;
  final VoidCallback onToggleImmersive;
  final Widget child;

  const _MediaChrome({
    required this.scale,
    required this.immersive,
    required this.title,
    required this.onBack,
    required this.onToggleImmersive,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final borderWidth = immersive ? 1.5 : 2.0;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFC1DA),
        border: Border.all(color: NinetiesCaliTokens.line, width: borderWidth),
        boxShadow: immersive
            ? const []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 0,
                  offset: Offset(5 * s, 5 * s),
                ),
              ],
      ),
      child: Column(
        children: [
          Container(
            height: immersive ? 28 * s : 34 * s,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFFF43A0),
                  Color(0xFFE4007C),
                  Color(0xFFFF7EC3),
                ],
              ),
              border: Border(
                bottom: BorderSide(color: NinetiesCaliTokens.line, width: 2),
              ),
            ),
            child: Row(
              children: [
                SizedBox(width: 8 * s),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onBack,
                  child: Icon(
                    Icons.arrow_back_rounded,
                    size: immersive ? 14 * s : 16 * s,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 8 * s),
                Icon(
                  Icons.favorite_rounded,
                  size: immersive ? 13 * s : 15 * s,
                  color: Colors.white,
                ),
                SizedBox(width: 8 * s),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: NinetiesCaliTokens.pixel(
                      size: immersive ? 8.5 * s : 9.5 * s,
                      color: Colors.white,
                    ),
                  ),
                ),
                _ChromeButton(
                  scale: s,
                  label: immersive ? '□' : '▣',
                  onTap: onToggleImmersive,
                ),
                SizedBox(width: 5 * s),
                _ChromeButton(scale: s, label: '×', onTap: onBack),
                SizedBox(width: 8 * s),
              ],
            ),
          ),
          if (!immersive)
            Container(
              height: 29 * s,
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.symmetric(horizontal: 14 * s),
              decoration: const BoxDecoration(
                color: Color(0xFFFFF8FB),
                border: Border(
                  bottom: BorderSide(color: NinetiesCaliTokens.line, width: 1.5),
                ),
              ),
              child: Text(
                'File    View    Play    Playlist    Help',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: NinetiesCaliTokens.soft(
                  size: 17 * s,
                  color: NinetiesCaliTokens.ink,
                  weight: FontWeight.w700,
                ),
              ),
            ),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _LandscapeBody extends StatelessWidget {
  final double scale;
  final bool immersive;
  final List<VideoClip> clips;
  final int currentIndex;
  final VideoPlayerController controller;
  final VoidCallback onBack;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onTogglePlayPause;
  final ValueChanged<int> onSelectClip;

  const _LandscapeBody({
    required this.scale,
    required this.immersive,
    required this.clips,
    required this.currentIndex,
    required this.controller,
    required this.onBack,
    required this.onPrevious,
    required this.onNext,
    required this.onTogglePlayPause,
    required this.onSelectClip,
  });

  VideoClip get currentClip => clips[currentIndex];

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final outerPadding = immersive ? 6 * s : 14 * s;
    final gap = immersive ? 7 * s : 12 * s;
    final detailsWidth = immersive ? 156 * s : 190 * s;
    final thumbnailsWidth = immersive ? 136 * s : 170 * s;

    return Container(
      color: const Color(0xFFC95B8B),
      padding: EdgeInsets.all(outerPadding),
      child: Row(
        children: [
          SizedBox(
            width: detailsWidth,
            child: _DetailsPane(
              scale: s,
              compact: immersive,
              clip: currentClip,
              index: currentIndex,
              total: clips.length,
              onBack: onBack,
            ),
          ),
          SizedBox(width: gap),
          Expanded(
            child: _VideoStage(
              scale: s,
              immersive: immersive,
              clip: currentClip,
              controller: controller,
              onPrevious: onPrevious,
              onNext: onNext,
              onTogglePlayPause: onTogglePlayPause,
            ),
          ),
          SizedBox(width: gap),
          SizedBox(
            width: thumbnailsWidth,
            child: _ThumbnailPane(
              scale: s,
              compact: immersive,
              clips: clips,
              currentIndex: currentIndex,
              onSelectClip: onSelectClip,
            ),
          ),
        ],
      ),
    );
  }
}

class _PortraitBody extends StatelessWidget {
  final double scale;
  final bool immersive;
  final List<VideoClip> clips;
  final int currentIndex;
  final VideoPlayerController controller;
  final VoidCallback onBack;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onTogglePlayPause;
  final ValueChanged<int> onSelectClip;

  const _PortraitBody({
    required this.scale,
    required this.immersive,
    required this.clips,
    required this.currentIndex,
    required this.controller,
    required this.onBack,
    required this.onPrevious,
    required this.onNext,
    required this.onTogglePlayPause,
    required this.onSelectClip,
  });

  VideoClip get currentClip => clips[currentIndex];

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final padding = immersive ? 8 * s : 14 * s;

    return Container(
      color: const Color(0xFFC95B8B),
      padding: EdgeInsets.all(padding),
      child: Column(
        children: [
          Expanded(
            child: _VideoStage(
              scale: s,
              immersive: immersive,
              clip: currentClip,
              controller: controller,
              onPrevious: onPrevious,
              onNext: onNext,
              onTogglePlayPause: onTogglePlayPause,
            ),
          ),

          SizedBox(height: 10 * s),

          SizedBox(
            height: immersive ? 118 * s : 170 * s,
            child: _DetailsPane(
              scale: s,
              compact: immersive,
              clip: currentClip,
              index: currentIndex,
              total: clips.length,
              onBack: onBack,
            ),
          ),

          SizedBox(height: 10 * s),

          SizedBox(
            height: immersive ? 132 * s : 156 * s,
            child: _ThumbnailPane(
              scale: s,
              compact: immersive,
              clips: clips,
              currentIndex: currentIndex,
              onSelectClip: onSelectClip,
              horizontal: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _VideoStage extends StatelessWidget {
  final double scale;
  final bool immersive;
  final VideoClip clip;
  final VideoPlayerController controller;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onTogglePlayPause;

  const _VideoStage({
    required this.scale,
    required this.immersive,
    required this.clip,
    required this.controller,
    required this.onPrevious,
    required this.onNext,
    required this.onTogglePlayPause,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF24131F),
        border: Border.all(color: NinetiesCaliTokens.line, width: immersive ? 1.5 : 2),
      ),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: controller.value.aspectRatio,
                child: ColoredBox(
                  color: Colors.black,
                  child: VideoPlayer(controller),
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 10 * s,
              vertical: immersive ? 5 * s : 7 * s,
            ),
            decoration: const BoxDecoration(
              color: Color(0xFF4B263C),
              border: Border(
                top: BorderSide(color: NinetiesCaliTokens.line, width: 1.5),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    clip.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: NinetiesCaliTokens.pixel(
                      size: immersive ? 8.5 * s : 9.5 * s,
                      color: NinetiesCaliTokens.hotPink,
                    ),
                  ),
                ),
                SizedBox(width: 8 * s),
                _SmallControl(scale: s, icon: Icons.skip_previous_rounded, onTap: onPrevious),
                SizedBox(width: 6 * s),
                _SmallControl(
                  scale: s,
                  icon: controller.value.isPlaying
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded,
                  onTap: onTogglePlayPause,
                  primary: true,
                ),
                SizedBox(width: 6 * s),
                _SmallControl(scale: s, icon: Icons.skip_next_rounded, onTap: onNext),
              ],
            ),
          ),
          Container(
            color: const Color(0xFFFFD7E8),
            padding: EdgeInsets.all(immersive ? 5 * s : 7 * s),
            child: VideoProgressIndicator(
              controller,
              allowScrubbing: true,
              padding: EdgeInsets.zero,
              colors: const VideoProgressColors(
                playedColor: Color(0xFFFF3B8D),
                bufferedColor: Color(0xFFFF9AC8),
                backgroundColor: Color(0xFFFFFBF6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailsPane extends StatelessWidget {
  final double scale;
  final bool compact;
  final VideoClip clip;
  final int index;
  final int total;
  final VoidCallback onBack;

  const _DetailsPane({
    required this.scale,
    required this.compact,
    required this.clip,
    required this.index,
    required this.total,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return _InsetPane(
      scale: s,
      compact: compact,
      title: 'Now Playing',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!compact) ...[
            _PinkButton(scale: s, label: 'Back', icon: Icons.arrow_back, onTap: onBack),
            SizedBox(height: 14 * s),
          ],
          Text(
            clip.title,
            maxLines: compact ? 2 : 3,
            overflow: TextOverflow.ellipsis,
            style: NinetiesCaliTokens.pixel(size: compact ? 8.5 * s : 10 * s),
          ),
          SizedBox(height: 10 * s),
          Expanded(
            child: Text(
              clip.description,
              maxLines: compact ? 5 : 8,
              overflow: TextOverflow.ellipsis,
              style: NinetiesCaliTokens.soft(
                size: compact ? 15 * s : 18 * s,
                color: NinetiesCaliTokens.mutedInk,
                height: 1.05,
              ),
            ),
          ),
          SizedBox(height: 8 * s),
          Text(
            '${index + 1} / $total',
            style: NinetiesCaliTokens.pixel(
              size: compact ? 8 * s : 9 * s,
              color: NinetiesCaliTokens.hotPink,
            ),
          ),
        ],
      ),
    );
  }
}

class _ThumbnailPane extends StatelessWidget {
  final double scale;
  final bool compact;
  final List<VideoClip> clips;
  final int currentIndex;
  final ValueChanged<int> onSelectClip;
  final bool horizontal;

  const _ThumbnailPane({
    required this.scale,
    required this.compact,
    required this.clips,
    required this.currentIndex,
    required this.onSelectClip,
    this.horizontal = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return _InsetPane(
      scale: s,
      compact: compact,
      title: 'Playlist',
      child: ListView.separated(
        scrollDirection: horizontal ? Axis.horizontal : Axis.vertical,
        itemCount: clips.length,
        separatorBuilder: (_, _) => SizedBox(
          width: horizontal ? 8 * s : 0,
          height: horizontal ? 0 : 8 * s,
        ),
        itemBuilder: (context, index) {
          final clip = clips[index];
          final selected = index == currentIndex;

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onSelectClip(index),
            child: Container(
              width: horizontal
                  ? (compact ? 120 * s : 142 * s)
                  : double.infinity,
              padding: EdgeInsets.all(compact ? 5 * s : 7 * s),
              decoration: BoxDecoration(
                color: selected
                    ? NinetiesCaliTokens.bubblePink
                    : NinetiesCaliTokens.cream,
                border: Border.all(
                  color: selected
                      ? NinetiesCaliTokens.hotPink
                      : NinetiesCaliTokens.line,
                  width: selected ? 2 : 1.3,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _VideoThumb(
                    scale: s,
                    compact: compact,
                    clip: clip,
                    selected: selected,
                  ),

                  SizedBox(height: compact ? 3 * s : 5 * s),

                  Text(
                    clip.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: NinetiesCaliTokens.soft(
                      size: compact ? 12.5 * s : 14 * s,
                      color: NinetiesCaliTokens.ink,
                      weight: FontWeight.w800,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _VideoThumb extends StatelessWidget {
  final double scale;
  final bool compact;
  final VideoClip clip;
  final bool selected;

  const _VideoThumb({
    required this.scale,
    required this.compact,
    required this.clip,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final height = compact ? 43 * s : 54 * s;
    final path = clip.thumbnailAssetPath;

    return Container(
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF4B263C),
        border: Border.all(
          color: NinetiesCaliTokens.line,
          width: 1,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (path != null && path.trim().isNotEmpty)
            _ThumbnailImage(path: path)
          else
            const _GeneratedThumbnailBackdrop(),

          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.14),
                  Colors.transparent,
                  NinetiesCaliTokens.hotPink.withValues(alpha: 0.22),
                ],
              ),
            ),
          ),

          Center(
            child: Container(
              width: compact ? 24 * s : 30 * s,
              height: compact ? 24 * s : 30 * s,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected
                    ? NinetiesCaliTokens.hotPink
                    : NinetiesCaliTokens.cream.withValues(alpha: 0.88),
                border: Border.all(
                  color: NinetiesCaliTokens.line,
                  width: 1.2,
                ),
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: selected
                    ? Colors.white
                    : NinetiesCaliTokens.hotPink,
                size: compact ? 18 * s : 22 * s,
              ),
            ),
          ),

          Positioned(
            top: 4 * s,
            right: 4 * s,
            child: Container(
              width: 7 * s,
              height: 7 * s,
              decoration: BoxDecoration(
                color: selected
                    ? NinetiesCaliTokens.hotPink
                    : NinetiesCaliTokens.mint,
                border: Border.all(
                  color: NinetiesCaliTokens.line,
                  width: 0.8,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ThumbnailImage extends StatelessWidget {
  final String path;

  const _ThumbnailImage({required this.path});

  @override
  Widget build(BuildContext context) {
    final cleanPath = path.trim();
    final image = cleanPath.startsWith('assets/')
        ? Image.asset(cleanPath, fit: BoxFit.cover)
        : Image.file(File(cleanPath), fit: BoxFit.cover);

    return image;
  }
}

class _GeneratedThumbnailBackdrop extends StatelessWidget {
  const _GeneratedThumbnailBackdrop();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _GeneratedThumbnailPainter());
  }
}

class _GeneratedThumbnailPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF27152A), Color(0xFFFF83BE), Color(0xFFC5F1E3)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bg);

    final grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.24)
      ..strokeWidth = 1;

    for (double y = size.height * 0.60; y < size.height; y += 7) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    for (double x = 0; x < size.width; x += 13) {
      canvas.drawLine(Offset(size.width / 2, size.height * 0.60), Offset(x, size.height), grid);
    }

    final palm = Paint()
      ..color = const Color(0xFF24131F).withValues(alpha: 0.62)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final base = Offset(size.width * 0.22, size.height * 0.90);
    final top = Offset(size.width * 0.26, size.height * 0.32);
    canvas.drawLine(base, top, palm);
    for (final end in [
      const Offset(-14, -2),
      const Offset(-9, -10),
      const Offset(0, -15),
      const Offset(10, -10),
      const Offset(15, -2),
    ]) {
      canvas.drawLine(top, top + end, palm);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _InsetPane extends StatelessWidget {
  final double scale;
  final bool compact;
  final String title;
  final Widget child;

  const _InsetPane({
    required this.scale,
    required this.compact,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8FB),
        border: Border.all(color: NinetiesCaliTokens.line, width: 1.5),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: 9 * s,
              vertical: compact ? 5 * s : 7 * s,
            ),
            decoration: const BoxDecoration(
              color: Color(0xFFFFD1E5),
              border: Border(
                bottom: BorderSide(color: NinetiesCaliTokens.line, width: 1.3),
              ),
            ),
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: NinetiesCaliTokens.pixel(size: compact ? 7.5 * s : 8.5 * s),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(compact ? 6 * s : 9 * s),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChromeButton extends StatelessWidget {
  final double scale;
  final String label;
  final VoidCallback? onTap;

  const _ChromeButton({
    required this.scale,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 23 * scale,
        height: 23 * scale,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: NinetiesCaliTokens.cream,
          border: Border.all(color: NinetiesCaliTokens.line, width: 1.4),
        ),
        child: Text(
          label,
          style: NinetiesCaliTokens.soft(
            size: 18 * scale,
            color: NinetiesCaliTokens.line,
            weight: FontWeight.w900,
            height: 0.9,
          ),
        ),
      ),
    );
  }
}

class _SmallControl extends StatelessWidget {
  final double scale;
  final IconData icon;
  final VoidCallback onTap;
  final bool primary;

  const _SmallControl({
    required this.scale,
    required this.icon,
    required this.onTap,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: primary ? 34 * scale : 28 * scale,
          height: primary ? 34 * scale : 28 * scale,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: primary ? NinetiesCaliTokens.hotPink : NinetiesCaliTokens.cream,
              border: Border.all(color: NinetiesCaliTokens.line, width: 1.3),
            ),
            child: Center(
              child: Icon(
                icon,
                size: primary ? 22 * scale : 18 * scale,
                color: primary ? Colors.white : NinetiesCaliTokens.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PinkButton extends StatelessWidget {
  final double scale;
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _PinkButton({
    required this.scale,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 9 * scale, vertical: 8 * scale),
        decoration: BoxDecoration(
          color: NinetiesCaliTokens.bubblePink,
          border: Border.all(color: NinetiesCaliTokens.line, width: 1.3),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16 * scale, color: NinetiesCaliTokens.hotPink),
            SizedBox(width: 6 * scale),
            Text(label, style: NinetiesCaliTokens.pixel(size: 8 * scale)),
          ],
        ),
      ),
    );
  }
}
