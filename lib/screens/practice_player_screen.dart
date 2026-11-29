import 'dart:async';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../services/video_source_resolver.dart';
import '../services/video_thumbnail_image.dart';

import '../core/design/app_scale.dart';
import '../core/design/app_text.dart';
import '../core/theme/theme_scope.dart';
import '../models/practice_playlist.dart';
import '../models/videoclip.dart';
import '../shared/widgets/app_gradient_background.dart';
import '../shared/widgets/nineties_cali/nineties_cali_media_player.dart';

part 'practice_player/nineties_player.dart';
part 'practice_player/standard_player.dart';

class PracticePlayerScreen extends StatefulWidget {
  final PracticePlaylist practice;

  const PracticePlayerScreen({
    super.key,
    required this.practice,
  });

  @override
  State<PracticePlayerScreen> createState() => _PracticePlayerScreenState();
}

class _PracticePlayerScreenState extends State<PracticePlayerScreen> {
  int currentIndex = 0;
  VideoPlayerController? controller;
  VideoSourceHandle? _videoHandle;
  bool isLoading = true;
  String? loadError;
  int _loadGeneration = 0;
  bool _advanceLocked = false;

  bool fullScreenVideo = false;
  bool playerUiVisible = true;

  VideoClip get currentClip => widget.practice.clips[currentIndex];

  @override
  void initState() {
    super.initState();
    if (widget.practice.clips.isEmpty) {
      isLoading = false;
      return;
    }
    unawaited(_loadVideo());
  }

  @override
  void dispose() {
    final oldController = controller;
    controller = null;
    oldController?.removeListener(_videoListener);
    unawaited(_videoHandle?.dispose() ?? Future<void>.value());
    _videoHandle = null;
    super.dispose();
  }

  Future<void> _loadVideo() async {
    if (widget.practice.clips.isEmpty) return;

    final generation = ++_loadGeneration;

    if (mounted) {
      setState(() {
        isLoading = true;
        loadError = null;
        playerUiVisible = true;
      });
    }

    final oldController = controller;
    final oldHandle = _videoHandle;
    controller = null;
    _videoHandle = null;

    oldController?.removeListener(_videoListener);
    await oldController?.pause();
    await oldHandle?.dispose();

    final path = currentClip.videoAssetPath.trim();
    VideoSourceHandle? newHandle;
    VideoPlayerController? newController;

    try {
      newHandle = await VideoSourceHandle.create(path);
      newController = newHandle.controller;
      await newController.initialize().timeout(const Duration(seconds: 12));
      await newController.setLooping(false);

      if (!mounted || generation != _loadGeneration) {
        await newHandle.dispose();
        return;
      }

      newController.addListener(_videoListener);
      setState(() {
        controller = newController;
        _videoHandle = newHandle;
        isLoading = false;
      });

      // Start after the first rendered frame. This makes the 90s player shell
      // appear immediately instead of staying on a spinner while play() waits.
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted || generation != _loadGeneration) return;
        try {
          await newController?.play();
        } catch (_) {
          // The controller is already visible; playback can be retried manually.
        }
        if (mounted) setState(() {});
      });
    } catch (error) {
      await newHandle?.dispose();
      if (!mounted || generation != _loadGeneration) return;
      setState(() {
        isLoading = false;
        loadError = 'Dieses Video konnte nicht geladen werden.';
      });
    }
  }

  void _videoListener() {
    final video = controller;
    if (video == null || !video.value.isInitialized || !mounted) return;

    final ended = video.value.duration != Duration.zero &&
        video.value.position >= video.value.duration - const Duration(milliseconds: 250);

    if (ended && !video.value.isPlaying && !_advanceLocked) {
      _advanceLocked = true;
      unawaited(_nextVideo());
      Future<void>.delayed(const Duration(milliseconds: 700), () {
        _advanceLocked = false;
      });
      return;
    }

    setState(() {});
  }

  Future<void> _nextVideo() async {
    if (currentIndex >= widget.practice.clips.length - 1) return;

    setState(() {
      currentIndex++;
      playerUiVisible = true;
    });

    await _loadVideo();
  }

  Future<void> _previousVideo() async {
    if (currentIndex <= 0) return;

    setState(() {
      currentIndex--;
      playerUiVisible = true;
    });

    await _loadVideo();
  }

  Future<void> _jumpToVideo(int index) async {
    if (index == currentIndex || index < 0 || index >= widget.practice.clips.length) {
      return;
    }

    setState(() {
      currentIndex = index;
      playerUiVisible = true;
    });

    await _loadVideo();
  }

  Future<void> _togglePlayPause() async {
    final video = controller;
    if (video == null || !video.value.isInitialized) return;

    if (video.value.isPlaying) {
      await video.pause();
    } else {
      await video.play();
    }

    if (mounted) setState(() {});
  }

  void _toggleFullScreenVideo() {
    setState(() {
      fullScreenVideo = !fullScreenVideo;
      playerUiVisible = true;
    });
  }

  void _togglePlayerUi() {
    setState(() => playerUiVisible = !playerUiVisible);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);
    final video = controller;

    if (widget.practice.clips.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Text(
            'Diese Playlist enthält keine Videos.',
            style: AppText.font(
              theme.bodyFontStyle,
              size: 18 * s,
              weight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      );
    }

    if (theme.isNinetiesCaliAesthetic) {
      return _NinetiesPlayerShell(
        scale: s,
        practice: widget.practice,
        clip: currentClip,
        currentIndex: currentIndex,
        controller: video,
        isLoading: isLoading,
        loadError: loadError,
        onBack: () => Navigator.pop(context),
        onRetry: _loadVideo,
        onPrevious: _previousVideo,
        onNext: _nextVideo,
        onTogglePlayPause: _togglePlayPause,
        onSelectClip: _jumpToVideo,
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: AppGradientBackground(
        child: SafeArea(
          child: isLoading || video == null || !video.value.isInitialized
              ? Center(child: CircularProgressIndicator(color: theme.themeColor))
              : OrientationBuilder(
                  builder: (context, orientation) {
                    final landscape = orientation == Orientation.landscape;

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _togglePlayerUi,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          fullScreenVideo
                              ? _CoverVideo(controller: video)
                              : Center(
                                  child: AspectRatio(
                                    aspectRatio: video.value.aspectRatio,
                                    child: VideoPlayer(video),
                                  ),
                                ),
                          if (fullScreenVideo)
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black.withValues(alpha: playerUiVisible ? 0.44 : 0.14),
                                    Colors.transparent,
                                    Colors.transparent,
                                    Colors.black.withValues(alpha: playerUiVisible ? 0.62 : 0.18),
                                  ],
                                  stops: const [0, 0.24, 0.62, 1],
                                ),
                              ),
                            ),
                          _StandardTopControls(
                            scale: s,
                            visible: playerUiVisible,
                            fullScreenVideo: fullScreenVideo,
                            title: currentClip.title,
                            onBack: () => Navigator.pop(context),
                            onToggleUi: _togglePlayerUi,
                            onToggleFullScreen: _toggleFullScreenVideo,
                          ),
                          _StandardBottomControls(
                            scale: s,
                            visible: playerUiVisible,
                            landscape: landscape,
                            fullScreenVideo: fullScreenVideo,
                            clip: currentClip,
                            controller: video,
                            clips: widget.practice.clips,
                            currentIndex: currentIndex,
                            onPrevious: _previousVideo,
                            onNext: _nextVideo,
                            onTogglePlayPause: _togglePlayPause,
                            onSelectClip: _jumpToVideo,
                          ),
                          if (!playerUiVisible)
                            Positioned(
                              right: 14 * s,
                              bottom: 14 * s,
                              child: SafeArea(
                                top: false,
                                left: false,
                                child: _FloatingStandardButton(
                                  scale: s,
                                  icon: Icons.visibility_rounded,
                                  label: 'Show controls',
                                  onTap: _togglePlayerUi,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}


