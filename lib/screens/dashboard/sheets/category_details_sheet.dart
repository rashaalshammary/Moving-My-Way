part of '../../dashboard_screen.dart';

class _CategoryDetailsSheet extends StatefulWidget {
  final double scale;
  final _PracticeCategoryBase category;
  final List<PracticePlaylist> practices;
  final List<VideoClip> videos;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final ValueChanged<_PersonalPracticeCategory>? onCategoryChanged;
  final ValueChanged<PracticePlaylist> onOpenPractice;
  final ValueChanged<PracticePlaylist> onPlayPractice;
  final ValueChanged<VideoClip> onOpenVideo;

  const _CategoryDetailsSheet({
    required this.scale,
    required this.category,
    required this.practices,
    required this.videos,
    required this.onEdit,
    required this.onDelete,
    required this.onCategoryChanged,
    required this.onOpenPractice,
    required this.onPlayPractice,
    required this.onOpenVideo,
  });

  @override
  State<_CategoryDetailsSheet> createState() => _CategoryDetailsSheetState();
}

class _CategoryDetailsSheetState extends State<_CategoryDetailsSheet> {
  late List<PracticePlaylist> _practices;
  late List<VideoClip> _videos;

  bool get _canManage => true;

  @override
  void initState() {
    super.initState();
    _practices = List<PracticePlaylist>.of(widget.practices);
    _videos = List<VideoClip>.of(widget.videos);
  }

  void _persistPersonalCategoryOrder() {
    final category = widget.category;
    final editableCategory = widget.category is _PersonalPracticeCategory
        ? widget.category as _PersonalPracticeCategory
        : _PersonalPracticeCategory.fromCategory(
            category: widget.category,
            practices: widget.practices,
            videos: widget.videos,
          );

    widget.onCategoryChanged?.call(
      editableCategory.copyWith(
        practiceIds: _practices.map((practice) => practice.id),
        videoIds: _videos.map((clip) => clip.id),
      ),
    );
  }

  void _reorderPractices(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final item = _practices.removeAt(oldIndex);
      _practices.insert(newIndex, item);
    });

    _persistPersonalCategoryOrder();
  }

  void _reorderVideos(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final item = _videos.removeAt(oldIndex);
      _videos.insert(newIndex, item);
    });

    _persistPersonalCategoryOrder();
  }

  void _removePracticeFromCategory(PracticePlaylist practice) {
    setState(() => _practices.removeWhere((item) => item.id == practice.id));
    _persistPersonalCategoryOrder();
  }

  void _removeVideoFromCategory(VideoClip clip) {
    setState(() => _videos.removeWhere((item) => item.id == clip.id));
    _persistPersonalCategoryOrder();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
    final theme = ThemeScope.of(context);
    final media = MediaQuery.of(context);
    final bottom = media.padding.bottom;
    final top = media.padding.top;
    final rawMaxHeight = theme.isNinetiesCaliAesthetic
        ? media.size.height - top - bottom - 112 * s
        : media.size.height * 0.78;
    final maxSheetHeight = rawMaxHeight.clamp(340 * s, media.size.height * 0.92).toDouble();

    return SafeArea(
      top: true,
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(14 * s, 8 * s, 14 * s, 14 * s + bottom),
        child: GlassCard(
          scale: s,
          radius: theme.isPolishedPinkShojo ? 28 : 32,
          padding: EdgeInsets.fromLTRB(20 * s, 18 * s, 20 * s, 20 * s),
          color: _categorySheetBackground(theme),
          borderColor: _categorySheetBorder(theme),
          ninetiesCaliTitle: widget.category.title,
          ninetiesCaliOnClose: () => Navigator.pop(context),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxSheetHeight),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _SheetTopBar(
                  scale: s,
                  title: widget.category.title,
                  showClose: !theme.isNinetiesCaliAesthetic,
                  onBack: () => Navigator.pop(context),
                  onClose: () => Navigator.pop(context),
                ),
                SizedBox(height: _liquidCompactGap(theme, s, 12, minGap: 5)),
                Row(
                  children: [
                    _CategoryIconBadge(
                      scale: s,
                      icon: widget.category.icon,
                      personal: widget.category.isPersonal,
                    ),
                    SizedBox(width: 12 * s),
                    Expanded(
                      child: Text(
                        widget.category.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: _sans(
                          context,
                          size: 22 * s,
                          color: _categorySheetPrimaryText(theme),
                          weight: FontWeight.w900,
                        ),
                      ),
                    ),
                    if (widget.onEdit != null)
                      IconButton(
                        onPressed: widget.onEdit,
                        icon: Icon(Icons.edit_rounded, color: theme.themeColor),
                      ),
                    if (widget.onDelete != null)
                      IconButton(
                        onPressed: widget.onDelete,
                        icon: Icon(CupertinoIcons.trash, color: theme.themeColor),
                      ),
                  ],
                ),
                if (_canManage) ...[
                  SizedBox(height: 8 * s),
                  Text(
                    'Halte den Griff rechts gedrückt, um die Reihenfolge zu ändern. Entfernen löscht nur die Kategorie-Verknüpfung, nicht das Video oder die Practice selbst.',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: _sans(
                      context,
                      size: 12.5 * s,
                      color: _categorySheetMutedText(theme),
                      weight: FontWeight.w700,
                      height: 1.18,
                    ),
                  ),
                ],
                SizedBox(height: 16 * s),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_practices.isEmpty && _videos.isEmpty)
                          Text(
                            'Noch keine Videos oder ${theme.practicePlural} ausgewählt.',
                            style: _sans(
                              context,
                              size: 15 * s,
                              color: _categorySheetMutedText(theme),
                              weight: FontWeight.w700,
                            ),
                          ),
                        if (_practices.isNotEmpty) ...[
                          _SheetSectionTitle(scale: s, text: theme.practicePlural),
                          SizedBox(height: 10 * s),
                          _buildPracticeList(context),
                        ],
                        if (_videos.isNotEmpty) ...[
                          SizedBox(height: _practices.isEmpty ? 0 : 10 * s),
                          _SheetSectionTitle(scale: s, text: 'Videos'),
                          SizedBox(height: 10 * s),
                          _buildVideoList(context),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPracticeList(BuildContext context) {
    final s = widget.scale;

    if (!_canManage) {
      return Column(
        children: _practices.map((practice) {
          return Padding(
            padding: EdgeInsets.only(bottom: 10 * s),
            child: _CategoryPracticeResult(
              scale: s,
              practice: practice,
              onOpen: () => widget.onOpenPractice(practice),
              onPlay: () => widget.onPlayPractice(practice),
            ),
          );
        }).toList(),
      );
    }

    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      proxyDecorator: (child, index, animation) => Material(
        color: Colors.transparent,
        child: child,
      ),
      itemCount: _practices.length,
      onReorder: _reorderPractices,
      itemBuilder: (context, index) {
        final practice = _practices[index];

        return Padding(
          key: ValueKey('category-practice-${practice.id}'),
          padding: EdgeInsets.only(bottom: 10 * s),
          child: _CategoryPracticeResult(
            scale: s,
            practice: practice,
            onOpen: () => widget.onOpenPractice(practice),
            onPlay: () => widget.onPlayPractice(practice),
            onRemove: () => _removePracticeFromCategory(practice),
            dragHandle: ReorderableDragStartListener(
              index: index,
              child: _CategoryManageButton(
                scale: s,
                icon: Icons.drag_handle_rounded,
                tooltip: 'Reihenfolge ändern',
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildVideoList(BuildContext context) {
    final s = widget.scale;

    if (!_canManage) {
      return Column(
        children: _videos.map((clip) {
          return Padding(
            padding: EdgeInsets.only(bottom: 10 * s),
            child: _CategoryVideoResult(
              scale: s,
              clip: clip,
              onOpen: () => widget.onOpenVideo(clip),
            ),
          );
        }).toList(),
      );
    }

    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      proxyDecorator: (child, index, animation) => Material(
        color: Colors.transparent,
        child: child,
      ),
      itemCount: _videos.length,
      onReorder: _reorderVideos,
      itemBuilder: (context, index) {
        final clip = _videos[index];

        return Padding(
          key: ValueKey('category-video-${clip.id}'),
          padding: EdgeInsets.only(bottom: 10 * s),
          child: _CategoryVideoResult(
            scale: s,
            clip: clip,
            onOpen: () => widget.onOpenVideo(clip),
            onRemove: () => _removeVideoFromCategory(clip),
            dragHandle: ReorderableDragStartListener(
              index: index,
              child: _CategoryManageButton(
                scale: s,
                icon: Icons.drag_handle_rounded,
                tooltip: 'Reihenfolge ändern',
              ),
            ),
          ),
        );
      },
    );
  }
}
