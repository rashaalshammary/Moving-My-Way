

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/videoclip.dart';
import '../../services/video_source_resolver.dart';

class VideoPlayerSection extends StatefulWidget {
  final VideoClip clip;
  final double scale;

  const VideoPlayerSection({
    super.key,
    required this.clip,
    required this.scale,
  });

  @override
  State<VideoPlayerSection> createState() => _VideoPlayerSectionState();
}

class _VideoPlayerSectionState extends State<VideoPlayerSection> {
  VideoPlayerController? controller;
  VideoSourceHandle? _videoHandle;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadVideo();
  }

  @override
  void didUpdateWidget(covariant VideoPlayerSection oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.clip.id != widget.clip.id ||
        oldWidget.clip.videoAssetPath != widget.clip.videoAssetPath) {
      _resetAndLoadVideo();
    }
  }

  @override
  void dispose() {
    _videoHandle?.dispose();
    _videoHandle = null;
    super.dispose();
  }

  Future<void> _resetAndLoadVideo() async {
    await _videoHandle?.dispose();
    _videoHandle = null;
    controller = null;

    if (!mounted) return;

    setState(() {
      controller = null;
      isLoading = true;
      errorMessage = null;
    });

    await _loadVideo();
  }

  Future<void> _loadVideo() async {
    VideoSourceHandle? handle;
    try {
      final path = widget.clip.videoAssetPath;

      handle = await VideoSourceHandle.create(path);
      final videoController = handle.controller;

      await videoController.initialize();
      await videoController.setLooping(true);

      if (!mounted) {
        await handle.dispose();
        return;
      }

      setState(() {
        _videoHandle = handle;
        controller = videoController;
        isLoading = false;
      });
    } catch (_) {
      await handle?.dispose();
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = 'Dieses Video konnte nicht geladen werden.';
      });
    }
  }

  void _togglePlayback() {
    final video = controller;
    if (video == null || !video.value.isInitialized) return;

    setState(() {
      video.value.isPlaying ? video.pause() : video.play();
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
    final theme = ThemeScope.of(context);
    final video = controller;

    return Column(
      children: [
        GestureDetector(
          onTap: _togglePlayback,
          child: Container(
            height: 330 * s,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(36 * s),
            ),
            clipBehavior: Clip.antiAlias,
            child: _VideoBody(
              scale: s,
              controller: video,
              isLoading: isLoading,
              errorMessage: errorMessage,
            ),
          ),
        ),
        SizedBox(height: 18 * s),
        if (video != null && video.value.isInitialized)
          VideoProgressIndicator(
            video,
            allowScrubbing: true,
            colors: VideoProgressColors(
              playedColor: theme.themeColor,
              bufferedColor: theme.borderColor,
              backgroundColor: theme.colors.chip,
            ),
          ),
      ],
    );
  }
}

class _VideoBody extends StatelessWidget {
  final double scale;
  final VideoPlayerController? controller;
  final bool isLoading;
  final String? errorMessage;

  const _VideoBody({
    required this.scale,
    required this.controller,
    required this.isLoading,
    required this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(color: theme.themeColor),
      );
    }

    if (errorMessage != null) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(24 * s),
          child: Text(
            errorMessage!,
            textAlign: TextAlign.center,
            style: AppText.font(
              theme.bodyFontStyle,
              size: 20 * s,
              weight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      );
    }

    final video = controller;
    if (video == null || !video.value.isInitialized) {
      return const SizedBox();
    }

    return Stack(
      alignment: Alignment.center,
      children: [
        Center(
          child: AspectRatio(
            aspectRatio: video.value.aspectRatio,
            child: VideoPlayer(video),
          ),
        ),
        if (!video.value.isPlaying)
          Container(
            width: 82 * s,
            height: 82 * s,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.play_arrow_rounded,
              color: theme.themeColor,
              size: 54 * s,
            ),
          ),
      ],
    );
  }
}