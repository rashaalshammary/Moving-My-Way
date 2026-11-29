import 'package:flutter/material.dart';

import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/videoclip.dart';
import 'practice_edit_widgets.dart';

class SelectedClipsEditor extends StatelessWidget {
  final double scale;
  final List<VideoClip> clips;
  final void Function(int index) onMoveUp;
  final void Function(int index) onMoveDown;
  final ValueChanged<VideoClip> onRemove;

  const SelectedClipsEditor({
    super.key,
    required this.scale,
    required this.clips,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PracticeSectionTitle(
          scale: s,
          text: 'Ausgewählte Clips',
        ),
        SizedBox(height: 12 * s),
        if (clips.isEmpty)
          PracticeInfoBox(
            scale: s,
            text: 'Noch keine Clips ausgewählt.',
          )
        else
          ...clips.asMap().entries.map(
                (entry) => Padding(
                  padding: EdgeInsets.only(bottom: 10 * s),
                  child: _SelectedClipEditorRow(
                    scale: s,
                    clip: entry.value,
                    index: entry.key,
                    count: clips.length,
                    onMoveUp: () => onMoveUp(entry.key),
                    onMoveDown: () => onMoveDown(entry.key),
                    onRemove: () => onRemove(entry.value),
                  ),
                ),
              ),
      ],
    );
  }
}

class _SelectedClipEditorRow extends StatelessWidget {
  final double scale;
  final VideoClip clip;
  final int index;
  final int count;
  final VoidCallback onMoveUp;
  final VoidCallback onMoveDown;
  final VoidCallback onRemove;

  const _SelectedClipEditorRow({
    required this.scale,
    required this.clip,
    required this.index,
    required this.count,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Container(
      padding: EdgeInsets.all(14 * s),
      decoration: BoxDecoration(
        color: theme.surfaceColor,
        borderRadius: BorderRadius.circular(22 * s),
        border: Border.all(color: theme.borderColor),
      ),
      child: Row(
        children: [
          Text(
            '${index + 1}',
            style: AppText.font(
              theme.bodyFontStyle,
              size: 16 * s,
              weight: FontWeight.w800,
              color: theme.themeColor,
            ),
          ),
          SizedBox(width: 12 * s),
          Expanded(
            child: Text(
              clip.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.font(
                theme.bodyFontStyle,
                size: 16 * s,
                weight: FontWeight.w700,
                color: theme.textColor,
              ),
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            onPressed: index == 0 ? null : onMoveUp,
            icon: Icon(
              Icons.keyboard_arrow_up_rounded,
              color: index == 0
                  ? theme.mutedTextColor.withValues(alpha: 0.35)
                  : theme.themeColor,
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            onPressed: index == count - 1 ? null : onMoveDown,
            icon: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: index == count - 1
                  ? theme.mutedTextColor.withValues(alpha: 0.35)
                  : theme.themeColor,
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            onPressed: onRemove,
            icon: Icon(
              Icons.close_rounded,
              color: theme.themeColor,
            ),
          ),
        ],
      ),
    );
  }
}