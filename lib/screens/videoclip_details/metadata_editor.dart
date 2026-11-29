import 'package:flutter/material.dart';

import '../../models/enums.dart';
import 'edit_widgets.dart';

class VideoMetadataEditor extends StatelessWidget {
  final double scale;

  final Set<BodyRegion> bodyRegions;
  final Rythm rythm;
  final VideoType videoType;
  final VideoEnvironment environment;

  final ValueChanged<BodyRegion> onBodyRegionTap;
  final ValueChanged<Rythm> onRythmSelected;
  final ValueChanged<VideoType> onVideoTypeSelected;
  final ValueChanged<VideoEnvironment> onEnvironmentSelected;

  const VideoMetadataEditor({
    super.key,
    required this.scale,
    required this.bodyRegions,
    required this.rythm,
    required this.videoType,
    required this.environment,
    required this.onBodyRegionTap,
    required this.onRythmSelected,
    required this.onVideoTypeSelected,
    required this.onEnvironmentSelected,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        VideoEditGroupTitle(
          scale: s,
          text: 'Körperregionen',
        ),
        SizedBox(height: 10 * s),
        _BodyRegionEditor(
          scale: s,
          selected: bodyRegions,
          onTap: onBodyRegionTap,
        ),
        SizedBox(height: 22 * s),

        VideoEditGroupTitle(
          scale: s,
          text: 'Rhythmus',
        ),
        SizedBox(height: 10 * s),
        VideoEnumChoiceRow<Rythm>(
          scale: s,
          values: Rythm.values,
          selected: rythm,
          labelBuilder: (item) => item.name,
          onSelected: onRythmSelected,
        ),
        SizedBox(height: 22 * s),

        VideoEditGroupTitle(
          scale: s,
          text: 'Videoart',
        ),
        SizedBox(height: 10 * s),
        VideoEnumChoiceRow<VideoType>(
          scale: s,
          values: VideoType.values,
          selected: videoType,
          labelBuilder: (item) => item.name,
          onSelected: onVideoTypeSelected,
        ),
        SizedBox(height: 22 * s),

        VideoEditGroupTitle(
          scale: s,
          text: 'Umgebung',
        ),
        SizedBox(height: 10 * s),
        VideoEnumChoiceRow<VideoEnvironment>(
          scale: s,
          values: VideoEnvironment.values,
          selected: environment,
          labelBuilder: (item) => item.name,
          onSelected: onEnvironmentSelected,
        ),
      ],
    );
  }
}

class _BodyRegionEditor extends StatelessWidget {
  final double scale;
  final Set<BodyRegion> selected;
  final ValueChanged<BodyRegion> onTap;

  const _BodyRegionEditor({
    required this.scale,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 9 * scale,
      runSpacing: 10 * scale,
      children: BodyRegion.values.map((region) {
        return VideoChoiceChipButton(
          scale: scale,
          label: region.name,
          selected: selected.contains(region),
          onTap: () => onTap(region),
        );
      }).toList(),
    );
  }
}