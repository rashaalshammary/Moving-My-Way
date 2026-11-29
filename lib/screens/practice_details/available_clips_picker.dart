
//diese datei kreiert den clips picker im practice edit sheet (playlist bearbeiten screen)
//der clips picker bezieht seine farben vom farbschema/theme/design der app (siehe app_theme.dart) wie folgt:
//
// suchleistenhintergrund: surface färbe des themes
//Suchleisten rahmen: color.transparent
//such icon: border farbe des themes
//placeholder Clips suchen: grau 
//normale clip Zeile Hintergrund: surface
//normale clip Zeile rahmen: border des themes
//ausgewählte clip Zeile rahmen: primary
//ausgewählte clipzeile Hintergrund: primary aber mit verringerter Deckkraft 
//check/Add icon: primary farbe
//clip-titel: text farbe des themes
//body-regionen unter Titel: muted text farbe des ThemeScope

import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/videoclip.dart';
import 'practice_edit_widgets.dart';

class AvailableClipsPicker extends StatelessWidget {
  final double scale;
  final TextEditingController searchController;
  final List<VideoClip> availableVideos;
  final String searchQuery;
  final bool Function(String clipId) containsClip;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<VideoClip> onToggleClip;

  const AvailableClipsPicker({
    super.key,
    required this.scale,
    required this.searchController,
    required this.availableVideos,
    required this.searchQuery,
    required this.containsClip,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onToggleClip,
  });

  List<VideoClip> get filteredAvailableVideos {
    final query = searchQuery.trim().toLowerCase();

    if (query.isEmpty) return availableVideos;

    return availableVideos.where((clip) {
      final searchableText = [
        clip.title,
        clip.description,
        clip.creatorName,
        clip.bodyRegions.map((region) => region.name).join(' '),
        clip.rythm.name,
        clip.videoType.name,
        clip.environment.name,
      ].join(' ').toLowerCase();

      return searchableText.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PracticeSectionTitle(
          scale: s,
          text: 'Clips hinzufügen oder entfernen',
        ),
        SizedBox(height: 12 * s),
        _ClipSearchField(
          scale: s,
          controller: searchController,
          onChanged: onSearchChanged,
          onClear: onClearSearch,
        ),
        SizedBox(height: 14 * s),
        if (availableVideos.isEmpty)
          PracticeInfoBox(
            scale: s,
            text: 'Keine Videos verfügbar.',
          )
        else if (filteredAvailableVideos.isEmpty)
          PracticeInfoBox(
            scale: s,
            text: 'Keine passenden Clips gefunden.',
          )
        else
          ...filteredAvailableVideos.map(
            (clip) => Padding(
              padding: EdgeInsets.only(bottom: 10 * s),
              child: _SelectableClipRow(
                scale: s,
                clip: clip,
                selected: containsClip(clip.id),
                onTap: () => onToggleClip(clip),
              ),
            ),
          ),
      ],
    );
  }
}

class _ClipSearchField extends StatelessWidget {
  final double scale;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const _ClipSearchField({
    required this.scale,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    final searchBackgroundColor = theme.colors.surface;
    final searchBorderColor = Colors.transparent;
    final searchIconColor = theme.colors.border;
    final searchTextColor = theme.colors.text;
    final placeholderColor = Colors.grey;

    return Container(
      height: 58 * s,
      padding: EdgeInsets.symmetric(horizontal: 16 * s),
      decoration: BoxDecoration(
        color: searchBackgroundColor,
        borderRadius: BorderRadius.circular(22 * s),
        border: Border.all(
          color: searchBorderColor,
          width: 1.1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            color: searchIconColor,
            size: 24 * s,
          ),
          SizedBox(width: 10 * s),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              style: AppText.font(
                theme.bodyFontStyle,
                size: 16 * s,
                weight: FontWeight.w600,
                color: searchTextColor,
              ),
              cursorColor: theme.colors.primary,
              decoration: InputDecoration(
                border: InputBorder.none,
                filled: false,
                fillColor: Colors.transparent,
                hintText: 'Clips suchen',
                hintStyle: AppText.font(
                  theme.bodyFontStyle,
                  size: 16 * s,
                  weight: FontWeight.w500,
                  color: placeholderColor,
                ),
              ),
            ),
          ),
          if (controller.text.isNotEmpty)
            IconButton(
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(
                minWidth: 34 * s,
                minHeight: 34 * s,
              ),
              onPressed: onClear,
              icon: Icon(
                Icons.close_rounded,
                color: searchIconColor,
                size: 22 * s,
              ),
            ),
        ],
      ),
    );
  }
}

class _SelectableClipRow extends StatelessWidget {
  final double scale;
  final VideoClip clip;
  final bool selected;
  final VoidCallback onTap;

  const _SelectableClipRow({
    required this.scale,
    required this.clip,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    final normalRowBackgroundColor = theme.colors.surface;
    final normalRowBorderColor = theme.colors.border;
    final selectedRowBackgroundColor = theme.colors.primary.withValues(
      alpha: 0.22,
    );
    final selectedRowBorderColor = theme.colors.primary;
    final iconColor = theme.colors.primary;
    final clipTitleColor = theme.colors.text;
    final bodyRegionsColor = theme.colors.mutedText;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: EdgeInsets.all(14 * s),
        decoration: BoxDecoration(
          color: selected
              ? selectedRowBackgroundColor
              : normalRowBackgroundColor,
          borderRadius: BorderRadius.circular(22 * s),
          border: Border.all(
            color: selected ? selectedRowBorderColor : normalRowBorderColor,
            width: selected ? 1.8 : 1.1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.check_circle_rounded
                  : Icons.add_circle_outline_rounded,
              color: iconColor,
              size: 26 * s,
            ),
            SizedBox(width: 12 * s),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    clip.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.font(
                      theme.bodyFontStyle,
                      size: 16 * s,
                      weight: FontWeight.w800,
                      color: clipTitleColor,
                    ),
                  ),
                  SizedBox(height: 4 * s),
                  Text(
                    clip.bodyRegions.map((region) => region.name).join(', '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.font(
                      theme.bodyFontStyle,
                      size: 14 * s,
                      weight: FontWeight.w600,
                      color: bodyRegionsColor,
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