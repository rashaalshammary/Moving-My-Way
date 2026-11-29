import 'package:flutter/material.dart';

import '../../core/design/app_scale.dart';
import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/practice_playlist.dart';
import '../../models/videoclip.dart';
import 'available_clips_picker.dart';
import 'practice_edit_widgets.dart';
import 'selected_clips_editor.dart';

//diese datei kreiert das edit sheet im practice detail screen.
//das edit sheet bezieht seine farben vom farbschema/theme/design (siehe app_theme.dart) der app  wie folgt:
//
//sheet hintergrund: surface farbe des themes
//border: border 
//textfelder innen: weiß
//muted text: text
//text: text
//drag handle: primary color
//cursor: primary color
//
//DIE ZWEITE FARBE IST DIE AUS DEM THEME UND DIE ERSTE DIE DIE FÜRS SHEET.
//


class EditPracticeSheet extends StatefulWidget {
  final PracticePlaylist practice;
  final List<VideoClip> availableVideos;

  const EditPracticeSheet({
    super.key,
    required this.practice,
    required this.availableVideos,
  });

  @override
  State<EditPracticeSheet> createState() => _EditPracticeSheetState();
}

enum _UnsavedSheetAction { keepEditing, discard, save }

class _EditPracticeSheetState extends State<EditPracticeSheet> {
  late final TextEditingController titleController;
  late final TextEditingController descriptionController;
  late final TextEditingController clipSearchController;

  late List<VideoClip> selectedClips;
  String clipSearchQuery = '';

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.practice.title);
    descriptionController = TextEditingController(text: widget.practice.description);
    clipSearchController = TextEditingController();
    selectedClips = List<VideoClip>.of(widget.practice.clips);
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    clipSearchController.dispose();
    super.dispose();
  }

  bool _containsClip(String clipId) {
    return selectedClips.any((clip) => clip.id == clipId);
  }

  void _toggleClip(VideoClip clip) {
    setState(() {
      if (_containsClip(clip.id)) {
        selectedClips.removeWhere((item) => item.id == clip.id);
      } else {
        selectedClips.add(clip);
      }
    });
  }

  void _moveClipUp(int index) {
    if (index <= 0) return;

    setState(() {
      final item = selectedClips.removeAt(index);
      selectedClips.insert(index - 1, item);
    });
  }

  void _moveClipDown(int index) {
    if (index >= selectedClips.length - 1) return;

    setState(() {
      final item = selectedClips.removeAt(index);
      selectedClips.insert(index + 1, item);
    });
  }

  bool _save() {
    final title = titleController.text.trim();
    final description = descriptionController.text.trim();

    if (title.isEmpty || description.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bitte Titel und Beschreibung ausfüllen.')),
      );
      return false;
    }

    Navigator.pop(
      context,
      widget.practice.copyWith(
        title: title,
        description: description,
        clips: selectedClips,
      ),
    );
    return true;
  }

  bool get _hasUnsavedChanges {
    return titleController.text.trim() != widget.practice.title ||
        descriptionController.text.trim() != widget.practice.description ||
        !_clipIdsEqual(selectedClips, widget.practice.clips);
  }

  bool _clipIdsEqual(List<VideoClip> a, List<VideoClip> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i].id != b[i].id) return false;
    }
    return true;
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

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    final sheetBackgroundColor = theme.colors.surface;
    final borderColor = theme.colors.border;
    final textColor = theme.colors.text;
    final mutedTextColor = theme.colors.text;
    final dragHandleColor = theme.colors.primary;
    final cursorColor = theme.colors.primary;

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
            color: sheetBackgroundColor,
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
              textSelectionTheme: TextSelectionThemeData(
                cursorColor: cursorColor,
                selectionColor: cursorColor.withValues(alpha: 0.28),
                selectionHandleColor: cursorColor,
              ),
              textTheme: Theme.of(context).textTheme.apply(
                    bodyColor: textColor,
                    displayColor: textColor,
                  ),
              inputDecorationTheme: Theme.of(context).inputDecorationTheme.copyWith(
                    filled: true,
                    fillColor: Colors.white,
                    labelStyle: TextStyle(color: textColor),
                    hintStyle: TextStyle(color: mutedTextColor),
                    helperStyle: TextStyle(color: mutedTextColor),
                    errorStyle: TextStyle(color: theme.colors.primary),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22 * s),
                      borderSide: BorderSide(color: borderColor, width: 1.3),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22 * s),
                      borderSide: BorderSide(color: cursorColor, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22 * s),
                      borderSide: BorderSide(color: cursorColor, width: 1.5),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22 * s),
                      borderSide: BorderSide(color: cursorColor, width: 2),
                    ),
                  ),
            ),
            child: DefaultTextStyle(
              style: TextStyle(color: textColor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 54 * s,
                      height: 5 * s,
                      decoration: BoxDecoration(
                        color: dragHandleColor,
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                  ),
                  SizedBox(height: 18 * s),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${theme.practiceSingular} bearbeiten',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.font(
                            theme.headingFontStyle,
                            size: 30 * s,
                            weight: FontWeight.w700,
                            color: textColor,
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
                          PracticeEditTextField(
                            scale: s,
                            label: 'Titel',
                            controller: titleController,
                            maxLines: 1,
                          ),
                          SizedBox(height: 14 * s),
                          PracticeEditTextField(
                            scale: s,
                            label: 'Beschreibung',
                            controller: descriptionController,
                            maxLines: 5,
                          ),
                          SizedBox(height: 28 * s),
                          SelectedClipsEditor(
                            scale: s,
                            clips: selectedClips,
                            onMoveUp: _moveClipUp,
                            onMoveDown: _moveClipDown,
                            onRemove: _toggleClip,
                          ),
                          SizedBox(height: 26 * s),
                          AvailableClipsPicker(
                            scale: s,
                            searchController: clipSearchController,
                            availableVideos: widget.availableVideos,
                            searchQuery: clipSearchQuery,
                            containsClip: _containsClip,
                            onSearchChanged: (value) {
                              setState(() => clipSearchQuery = value);
                            },
                            onClearSearch: () {
                              clipSearchController.clear();
                              setState(() => clipSearchQuery = '');
                            },
                            onToggleClip: _toggleClip,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 18 * s),
                  PracticeSaveButton(
                    scale: s,
                    label: 'Änderungen speichern',
                    onTap: () => _save(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
