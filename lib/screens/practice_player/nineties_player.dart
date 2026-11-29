part of '../practice_player_screen.dart';

/// 90s Cali player shell restored to the original shared
/// `NinetiesCaliMediaPlayer` UI.
///
/// The refactor had replaced the player with a custom shell, which changed the
/// visual language and sometimes made the playlist player feel inconsistent.
/// This shell keeps the newer robust loading/error handling from
/// `PracticePlayerScreen`, but once the controller is ready it renders the
/// original 90s California media player again.
class _NinetiesPlayerShell extends StatelessWidget {
  final double scale;
  final PracticePlaylist practice;
  final VideoClip clip;
  final int currentIndex;
  final VideoPlayerController? controller;
  final bool isLoading;
  final String? loadError;
  final VoidCallback onBack;
  final VoidCallback onRetry;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onTogglePlayPause;
  final ValueChanged<int> onSelectClip;

  const _NinetiesPlayerShell({
    required this.scale,
    required this.practice,
    required this.clip,
    required this.currentIndex,
    required this.controller,
    required this.isLoading,
    required this.loadError,
    required this.onBack,
    required this.onRetry,
    required this.onPrevious,
    required this.onNext,
    required this.onTogglePlayPause,
    required this.onSelectClip,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final video = controller;
    final ready = video != null && video.value.isInitialized;

    return Scaffold(
      backgroundColor: Colors.black,
      body: ready
          ? NinetiesCaliMediaPlayer(
              scale: scale,
              clips: practice.clips,
              currentIndex: currentIndex,
              controller: video,
              onBack: onBack,
              onPrevious: onPrevious,
              onNext: onNext,
              onTogglePlayPause: onTogglePlayPause,
              onSelectClip: onSelectClip,
            )
          : AppGradientBackground(
              child: SafeArea(
                child: _NinetiesPlayerLoadingState(
                  scale: scale,
                  title: clip.title,
                  error: loadError,
                  onBack: onBack,
                  onRetry: onRetry,
                ),
              ),
            ),
    );
  }
}

class _NinetiesPlayerLoadingState extends StatelessWidget {
  final double scale;
  final String title;
  final String? error;
  final VoidCallback onBack;
  final VoidCallback onRetry;

  const _NinetiesPlayerLoadingState({
    required this.scale,
    required this.title,
    required this.error,
    required this.onBack,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Padding(
          padding: EdgeInsets.all(16 * s),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBF6),
              border: Border.all(color: const Color(0xFF1B1826), width: 2),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1B1826).withValues(alpha: 0.34),
                  blurRadius: 0,
                  offset: Offset(5 * s, 5 * s),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 44 * s,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFB8D8),
                    border: Border(
                      bottom: BorderSide(color: Color(0xFF1B1826), width: 2),
                    ),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 12 * s),
                      Icon(Icons.favorite_rounded, color: theme.themeColor, size: 20 * s),
                      SizedBox(width: 8 * s),
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16 * s,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF141124),
                          ),
                        ),
                      ),
                      _NinetiesSmallButton(scale: s, icon: Icons.close_rounded, onTap: onBack),
                      SizedBox(width: 6 * s),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(22 * s, 28 * s, 22 * s, 30 * s),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (error == null) ...[
                        SizedBox(
                          width: 42 * s,
                          height: 42 * s,
                          child: CircularProgressIndicator(
                            color: theme.themeColor,
                            strokeWidth: 4 * s,
                          ),
                        ),
                        SizedBox(height: 16 * s),
                        Text(
                          'Lade Video…',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF141124),
                            fontWeight: FontWeight.w900,
                            fontSize: 16 * s,
                          ),
                        ),
                      ] else ...[
                        Icon(Icons.warning_rounded, color: theme.themeColor, size: 38 * s),
                        SizedBox(height: 12 * s),
                        Text(
                          error!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF141124),
                            fontWeight: FontWeight.w900,
                            fontSize: 16 * s,
                            height: 1.18,
                          ),
                        ),
                        SizedBox(height: 18 * s),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: onRetry,
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 18 * s, vertical: 10 * s),
                            decoration: BoxDecoration(
                              color: theme.themeColor,
                              border: Border.all(color: const Color(0xFF1B1826), width: 1.6),
                            ),
                            child: Text(
                              'Erneut laden',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 14 * s,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NinetiesSmallButton extends StatelessWidget {
  final double scale;
  final IconData icon;
  final VoidCallback onTap;

  const _NinetiesSmallButton({
    required this.scale,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 32 * s,
        height: 32 * s,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFBF6),
          border: Border.all(color: const Color(0xFF1B1826), width: 1.5),
        ),
        child: Icon(icon, color: const Color(0xFF141124), size: 20 * s),
      ),
    );
  }
}
