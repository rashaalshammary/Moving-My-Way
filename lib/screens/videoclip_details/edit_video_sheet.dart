import 'package:flutter/material.dart';

import '../../core/design/app_scale.dart';
import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/enums.dart';
import '../../models/videoclip.dart';
import 'edit_widgets.dart';
import 'metadata_editor.dart';

class EditVideoSheet extends StatefulWidget {
  final VideoClip clip;

  const EditVideoSheet({
    super.key,
    required this.clip,
  });

  @override
  State<EditVideoSheet> createState() => _EditVideoSheetState();
}

enum _UnsavedSheetAction { keepEditing, discard, save }

class _EditVideoSheetState extends State<EditVideoSheet> {
  late final TextEditingController titleController;
  late final TextEditingController descriptionController;

  late Set<BodyRegion> bodyRegions;
  late Rythm rythm;
  late VideoType videoType;
  late VideoEnvironment environment;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.clip.title);
    descriptionController = TextEditingController(text: widget.clip.description);
    bodyRegions = Set<BodyRegion>.of(widget.clip.bodyRegions);
    rythm = widget.clip.rythm;
    videoType = widget.clip.videoType;
    environment = widget.clip.environment;
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _toggleBodyRegion(BodyRegion region) {
    setState(() {
      bodyRegions.contains(region)
          ? bodyRegions.remove(region)
          : bodyRegions.add(region);
    });
  }

  bool _save() {
    final title = titleController.text.trim();
    final description = descriptionController.text.trim();

    if (title.isEmpty || description.isEmpty || bodyRegions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Bitte Titel, Beschreibung und mindestens eine Körperregion ausfüllen.',
          ),
        ),
      );
      return false;
    }

    Navigator.pop(
      context,
      widget.clip.copyWith(
        title: title,
        description: description,
        bodyRegions: bodyRegions.toList(),
        rythm: rythm,
        videoType: videoType,
        environment: environment,
      ),
    );
    return true;
  }

  bool get _hasUnsavedChanges {
    return titleController.text.trim() != widget.clip.title ||
        descriptionController.text.trim() != widget.clip.description ||
        rythm != widget.clip.rythm ||
        videoType != widget.clip.videoType ||
        environment != widget.clip.environment ||
        !_bodyRegionsEqual(bodyRegions, widget.clip.bodyRegions.toSet());
  }

  bool _bodyRegionsEqual(Set<BodyRegion> a, Set<BodyRegion> b) {
    if (a.length != b.length) return false;
    return a.every(b.contains);
  }

  Future<_UnsavedSheetAction?> _showUnsavedChangesDialog() {
    final theme = ThemeScope.of(context);

    return showDialog<_UnsavedSheetAction>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: theme.solidCardColor,
          surfaceTintColor: Colors.transparent,
          title: Text(
            'Änderungen speichern?',
            style: AppText.font(
              theme.headingFontStyle,
              size: 20,
              weight: FontWeight.w800,
              color: theme.textColor,
            ),
          ),
          content: Text(
            'Du hast ungespeicherte Änderungen. Möchtest du sie speichern, verwerfen oder weiter bearbeiten?',
            style: AppText.font(
              theme.bodyFontStyle,
              size: 15,
              weight: FontWeight.w600,
              color: theme.mutedTextColor,
              height: 1.25,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, _UnsavedSheetAction.keepEditing),
              child: const Text('Weiter bearbeiten'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, _UnsavedSheetAction.discard),
              child: const Text('Ohne Speichern schließen'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, _UnsavedSheetAction.save),
              child: const Text('Speichern'),
            ),
          ],
        );
      },
    );
  }

  Future<bool> _confirmCloseForSystemBack() async {
    if (!_hasUnsavedChanges) return true;

    final action = await _showUnsavedChangesDialog();
    if (!mounted) return false;

    switch (action) {
      case _UnsavedSheetAction.save:
        _save();
        return false;
      case _UnsavedSheetAction.discard:
        return true;
      case _UnsavedSheetAction.keepEditing:
      case null:
        return false;
    }
  }

  Future<void> _requestClose() async {
    if (!_hasUnsavedChanges) {
      Navigator.pop(context);
      return;
    }

    final action = await _showUnsavedChangesDialog();
    if (!mounted) return;

    switch (action) {
      case _UnsavedSheetAction.save:
        _save();
        break;
      case _UnsavedSheetAction.discard:
        Navigator.pop(context);
        break;
      case _UnsavedSheetAction.keepEditing:
      case null:
        break;
    }
  }

  Color _fieldFillColor(Color sheetColor) {
    final hsl = HSLColor.fromColor(sheetColor);
    final isDark = hsl.lightness < 0.35;

    return hsl
        .withSaturation((hsl.saturation * 0.55).clamp(0.06, 0.28))
        .withLightness(isDark ? 0.20 : 0.98)
        .toColor()
        .withAlpha(255);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    final sheetColor = theme.colors.surface;

    return WillPopScope(
      onWillPop: _confirmCloseForSystemBack,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottom),
        child: Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.92,
          ),
          padding: EdgeInsets.fromLTRB(24 * s, 20 * s, 24 * s, 26 * s),
          decoration: BoxDecoration(
            color: sheetColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(34 * s)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 28 * s,
                offset: Offset(0, -8 * s),
              ),
            ],
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              inputDecorationTheme: Theme.of(context).inputDecorationTheme.copyWith(
                    filled: true,
                    fillColor: _fieldFillColor(sheetColor),
                  ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 54 * s,
                    height: 5 * s,
                    decoration: BoxDecoration(
                      color: theme.borderColor.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                ),
                SizedBox(height: 18 * s),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Video bearbeiten',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.font(
                          theme.headingFontStyle,
                          size: 30 * s,
                          weight: FontWeight.w700,
                          color: theme.textColor,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Schließen',
                      onPressed: _requestClose,
                      icon: Icon(Icons.close_rounded, color: theme.themeColor),
                    ),
                  ],
                ),
                SizedBox(height: 16 * s),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        VideoEditTextField(
                          scale: s,
                          label: 'Titel',
                          controller: titleController,
                          maxLines: 1,
                        ),
                        SizedBox(height: 14 * s),
                        VideoEditTextField(
                          scale: s,
                          label: 'Beschreibung',
                          controller: descriptionController,
                          maxLines: 4,
                        ),
                        SizedBox(height: 22 * s),
                        VideoMetadataEditor(
                          scale: s,
                          bodyRegions: bodyRegions,
                          rythm: rythm,
                          videoType: videoType,
                          environment: environment,
                          onBodyRegionTap: _toggleBodyRegion,
                          onRythmSelected: (value) => setState(() => rythm = value),
                          onVideoTypeSelected: (value) => setState(() => videoType = value),
                          onEnvironmentSelected: (value) {
                            setState(() => environment = value);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 18 * s),
                VideoSaveButton(
                  scale: s,
                  label: 'Änderungen speichern',
                  onTap: () => _save(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
