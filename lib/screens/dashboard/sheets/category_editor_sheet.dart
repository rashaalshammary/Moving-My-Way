part of '../../dashboard_screen.dart';

enum _UnsavedSheetAction { keepEditing, discard, save }

class _CategoryEditorSheet extends StatefulWidget {
  final double scale;
  final _PersonalPracticeCategory? category;
  final List<PracticePlaylist> practices;
  final List<VideoClip> videos;

  const _CategoryEditorSheet({
    required this.scale,
    required this.category,
    required this.practices,
    required this.videos,
  });

  @override
  State<_CategoryEditorSheet> createState() => _CategoryEditorSheetState();
}

class _CategoryEditorSheetState extends State<_CategoryEditorSheet> {
  static const List<IconData> _iconChoices = [
    Icons.self_improvement_rounded,
    Icons.spa_outlined,
    Icons.fitness_center_rounded,
    CupertinoIcons.moon_stars,
    CupertinoIcons.heart_fill,
    CupertinoIcons.sparkles,
    CupertinoIcons.flame_fill,
    Icons.air_rounded,
    Icons.wb_sunny_rounded,
    Icons.water_drop_rounded,
    Icons.bedtime_rounded,
    Icons.local_florist_rounded,
  ];

  late final TextEditingController _titleController;
  late IconData _selectedIcon;
  late Set<String> _selectedPracticeIds;
  late Set<String> _selectedVideoIds;

  @override
  void initState() {
    super.initState();
    final category = widget.category;
    _titleController = TextEditingController(text: category?.title ?? '');
    _selectedIcon = category?.icon ?? _iconChoices.first;
    _selectedPracticeIds = Set<String>.of(category?.practiceIds ?? const <String>{});
    _selectedVideoIds = Set<String>.of(category?.videoIds ?? const <String>{});
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  bool _save() {
    final title = _titleController.text.trim();

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bitte gib deiner Kategorie einen Titel.')),
      );
      return false;
    }

    final result = widget.category == null
        ? _PersonalPracticeCategory.create(
            title: title,
            icon: _selectedIcon,
            practiceIds: _selectedPracticeIds,
            videoIds: _selectedVideoIds,
          )
        : widget.category!.copyWith(
            title: title,
            icon: _selectedIcon,
            practiceIds: _selectedPracticeIds,
            videoIds: _selectedVideoIds,
          );

    Navigator.pop(context, result);
    return true;
  }

  bool get _hasUnsavedChanges {
    final category = widget.category;
    final title = _titleController.text.trim();

    if (category == null) {
      return title.isNotEmpty ||
          _selectedIcon != _iconChoices.first ||
          _selectedPracticeIds.isNotEmpty ||
          _selectedVideoIds.isNotEmpty;
    }

    return title != category.title ||
        _selectedIcon != category.icon ||
        !_setEquals(_selectedPracticeIds, category.practiceIds) ||
        !_setEquals(_selectedVideoIds, category.videoIds);
  }

  bool _setEquals(Set<String> a, Set<String> b) {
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
          backgroundColor: _themedDialogBackground(theme),
          surfaceTintColor: Colors.transparent,
          title: Text(
            'Änderungen speichern?',
            style: _sans(context,
              size: 20,
              color: _themedDialogTextColor(theme),
              weight: FontWeight.w900,
            ),
          ),
          content: Text(
            'Du hast ungespeicherte Änderungen. Möchtest du sie speichern, verwerfen oder weiter bearbeiten?',
            style: _sans(context,
              size: 15,
              color: theme.isPolishedPinkShojo ? theme.themeColor : theme.textColor,
              weight: FontWeight.w600,
              height: 1.28,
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
    final s = widget.scale;
    final theme = ThemeScope.of(context);
    final media = MediaQuery.of(context);
    final bottom = media.viewInsets.bottom + media.padding.bottom;
    final top = media.padding.top;
    final rawMaxHeight = theme.isNinetiesCaliAesthetic
        ? media.size.height - top - bottom - 112 * s
        : theme.isPolishedPinkShojo
            ? media.size.height * 0.90
            : media.size.height * 0.84;
    final maxSheetHeight = rawMaxHeight.clamp(340 * s, media.size.height * 0.92).toDouble();

    return WillPopScope(
      onWillPop: _confirmCloseForSystemBack,
      child: SafeArea(
        top: true,
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(14 * s, 8 * s, 14 * s, 14 * s + bottom),
          child: GlassCard(
            scale: s,
            radius: theme.isPolishedPinkShojo ? 34 : 32,
            padding: EdgeInsets.fromLTRB(20 * s, 18 * s, 20 * s, 20 * s),
            color: theme.isPolishedPinkShojo
                ? const Color(0xFFFFD6E4).withValues(alpha: 0.96)
                : _themedDialogBackground(theme),
            borderColor: theme.isPolishedPinkShojo
                ? const Color(0xFF82E7E7)
                : _glassBorder(theme, alpha: 0.36),
            ninetiesCaliTitle: widget.category == null ? 'New Category' : 'Edit Category',
            ninetiesCaliOnClose: _requestClose,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: maxSheetHeight),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _SheetTopBar(
                            scale: s,
                            title: widget.category == null
                                ? 'Neue Kategorie'
                                : 'Kategorie bearbeiten',
                            showClose: !theme.isNinetiesCaliAesthetic,
                            onBack: _requestClose,
                            onClose: _requestClose,
                          ),
                          SizedBox(height: _liquidCompactGap(theme, s, 12, minGap: 5)),
                          Text(
                            widget.category == null
                                ? 'Neue Kategorie'
                                : 'Kategorie bearbeiten',
                            style: _sans(context,
                              size: 22 * s,
                              color: theme.isPolishedPinkShojo ? theme.themeColor : _primaryText(theme),
                              weight: FontWeight.w900,
                            ),
                          ),
                          SizedBox(height: 16 * s),
                          TextField(
                            controller: _titleController,
                            style: _sans(context,
                              size: 16 * s,
                              color: theme.isPolishedPinkShojo ? theme.themeColor : theme.textColor,
                              weight: FontWeight.w700,
                            ),
                            cursorColor: theme.themeColor,
                            decoration: InputDecoration(
                              labelText: 'Titel',
                              labelStyle: _sans(context,
                                size: 14 * s,
                                color: theme.isPolishedPinkShojo ? const Color(0xFF00A7A1) : theme.mutedTextColor,
                                weight: FontWeight.w700,
                              ),
                              filled: true,
                              fillColor: theme.isPolishedPinkShojo ? Colors.white.withValues(alpha: 0.88) : Colors.white.withValues(alpha: 0.92),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20 * s),
                                borderSide: BorderSide(
                                  color: theme.isPolishedPinkShojo ? const Color(0xFF82E7E7) : theme.borderColor.withValues(alpha: 0.45),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20 * s),
                                borderSide: BorderSide(color: theme.isPolishedPinkShojo ? const Color(0xFF82E7E7) : theme.themeColor, width: 1.6),
                              ),
                            ),
                          ),
                          SizedBox(height: 18 * s),
                          _SheetSectionTitle(scale: s, text: 'Icon wählen'),
                          SizedBox(height: 10 * s),
                          Wrap(
                            spacing: 10 * s,
                            runSpacing: 10 * s,
                            children: _iconChoices.map((icon) {
                              final selected = icon == _selectedIcon;
                              return GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => setState(() => _selectedIcon = icon),
                                child: Container(
                                  padding: EdgeInsets.all(6 * s),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16 * s),
                                    border: Border.all(
                                      color: selected ? theme.themeColor : Colors.transparent,
                                      width: 1.6,
                                    ),
                                  ),
                                  child: _CategoryIconBadge(
                                    scale: s,
                                    icon: icon,
                                    personal: selected,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          SizedBox(height: 20 * s),
                          _SheetSectionTitle(scale: s, text: theme.practicePlural),
                          SizedBox(height: 10 * s),
                          if (widget.practices.isEmpty)
                            _SmallMutedText(
                              scale: s,
                              text: 'Noch keine ${theme.practicePlural} vorhanden.',
                            )
                          else
                            ...widget.practices.map((practice) {
                              final selected = _selectedPracticeIds.contains(practice.id);
                              return Padding(
                                padding: EdgeInsets.only(bottom: 8 * s),
                                child: _SelectableContentRow(
                                  scale: s,
                                  title: practice.title,
                                  subtitle: '${practice.clipCount} Clips • ${practice.totalDuration.inMinutes} min',
                                  selected: selected,
                                  onTap: () {
                                    setState(() {
                                      selected
                                          ? _selectedPracticeIds.remove(practice.id)
                                          : _selectedPracticeIds.add(practice.id);
                                    });
                                  },
                                ),
                              );
                            }),
                          SizedBox(height: 14 * s),
                          _SheetSectionTitle(scale: s, text: 'Videos'),
                          SizedBox(height: 10 * s),
                          if (widget.videos.isEmpty)
                            _SmallMutedText(scale: s, text: 'Noch keine Videos verfügbar.')
                          else
                            ...widget.videos.map((clip) {
                              final selected = _selectedVideoIds.contains(clip.id);
                              return Padding(
                                padding: EdgeInsets.only(bottom: 8 * s),
                                child: _SelectableContentRow(
                                  scale: s,
                                  title: clip.title,
                                  subtitle: '${clip.creatorName} • ${clip.duration.inSeconds}s',
                                  selected: selected,
                                  onTap: () {
                                    setState(() {
                                      selected
                                          ? _selectedVideoIds.remove(clip.id)
                                          : _selectedVideoIds.add(clip.id);
                                    });
                                  },
                                ),
                              );
                            }),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 14 * s),
                  Row(
                    children: [
                      Expanded(
                        child: _SheetButton(
                          scale: s,
                          label: 'Abbrechen',
                          filled: false,
                          onTap: _requestClose,
                        ),
                      ),
                      SizedBox(width: 12 * s),
                      Expanded(
                        child: _SheetButton(
                          scale: s,
                          label: 'Speichern',
                          filled: true,
                          onTap: () => _save(),
                        ),
                      ),
                    ],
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
