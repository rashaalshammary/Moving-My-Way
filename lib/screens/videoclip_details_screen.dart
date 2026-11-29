import 'package:flutter/material.dart';

import '../core/design/app_scale.dart';
import '../core/design/app_screen_layout.dart';
import '../core/theme/theme_scope.dart';
import '../models/videoclip.dart';
import '../shared/widgets/app_gradient_background.dart';
import 'videoclip_details/edit_video_sheet.dart';
import 'videoclip_details/video_details_content.dart';
import 'videoclip_details/video_player_section.dart';

class VideoclipDetailsScreen extends StatefulWidget {
  final VideoClip clip;
  final bool canEdit;
  final ValueChanged<VideoClip>? onVideoChanged;

  const VideoclipDetailsScreen({
    super.key,
    required this.clip,
    this.canEdit = false,
    this.onVideoChanged,
  });

  @override
  State<VideoclipDetailsScreen> createState() => _VideoclipDetailsScreenState();
}

class _VideoclipDetailsScreenState extends State<VideoclipDetailsScreen> {
  late VideoClip clip;

  @override
  void initState() {
    super.initState();
    clip = widget.clip;
  }

  @override
  void didUpdateWidget(covariant VideoclipDetailsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.clip.id != widget.clip.id || oldWidget.clip != widget.clip) {
      clip = widget.clip;
    }
  }

  Future<void> _openEditSheet() async {
    final updatedClip = await showModalBottomSheet<VideoClip>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (_) => EditVideoSheet(clip: clip),
    );

    if (updatedClip == null) return;

    setState(() => clip = updatedClip);
    widget.onVideoChanged?.call(updatedClip);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);
    MediaQuery.of(context);
    final horizontalPadding = AppScreenLayout.horizontalPadding(context, s);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppGradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              34 * s,
              horizontalPadding,
              140 * s,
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
                    Row(
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          alignment: Alignment.centerLeft,
                          icon: Icon(
                            Icons.arrow_back,
                            color: theme.themeColor,
                            size: 34 * s,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Spacer(),
                        if (widget.canEdit)
                          IconButton(
                            tooltip: 'Video bearbeiten',
                            icon: Icon(
                              Icons.edit_rounded,
                              color: theme.themeColor,
                              size: 28 * s,
                            ),
                            onPressed: _openEditSheet,
                          ),
                      ],
                    ),
                    SizedBox(height: 24 * s),
                    VideoPlayerSection(
                      clip: clip,
                      scale: s,
                    ),
                    SizedBox(height: 34 * s),
                    VideoDetailsContent(
                      clip: clip,
                      scale: s,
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
