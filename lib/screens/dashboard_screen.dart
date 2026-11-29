import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/design/app_scale.dart';
import '../core/design/app_text.dart';
import '../core/theme/theme_scope.dart';
import '../services/theme_service.dart';

import '../models/practice_playlist.dart';
import '../models/videoclip.dart';

import '../shared/widgets/app_gradient_background.dart';
import '../shared/widgets/glass_card.dart';
import '../shared/widgets/nineties_cali/nineties_cali_window.dart';
import '../shared/widgets/nineties_cali/nineties_cali_retro_icons.dart';

import 'practice_details_screen.dart' as practice_details;
import 'practice_player_screen.dart' as practice_player;
import 'videoclip_details_screen.dart' as videoclip_details;


part 'dashboard/dashboard_helpers.dart';
part 'dashboard/dashboard_category_models.dart';
part 'dashboard/widgets/dashboard_header.dart';
part 'dashboard/shared/dashboard_section.dart';
part 'dashboard/widgets/streak_card.dart';
part 'dashboard/widgets/streak_card_parts.dart';
part 'dashboard/widgets/continue_card.dart';
part 'dashboard/widgets/recommended_card.dart';
part 'dashboard/widgets/practice_card.dart';
part 'dashboard/widgets/category_row.dart';
part 'dashboard/widgets/empty_state.dart';
part 'dashboard/widgets/media_thumbnail.dart';
part 'dashboard/sheets/category_editor_sheet.dart';
part 'dashboard/sheets/category_details_sheet.dart';
part 'dashboard/shared/dashboard_buttons.dart';
part 'dashboard/shared/dashboard_dialog_widgets.dart';
part 'dashboard/shared/category_result_widgets.dart';

class DashboardScreen extends StatefulWidget {
  final List<PracticePlaylist> practices;
  final List<VideoClip> availableVideos;
  final VoidCallback onCreatePractice;
  final ValueChanged<String> onDeletePractice;
  final void Function(int oldIndex, int newIndex) onReorderPractices;
  final ValueChanged<PracticePlaylist> onUpdatePractice;
  final ValueChanged<VideoClip> onUpdateVideo;

  const DashboardScreen({
    super.key,
    required this.practices,
    required this.availableVideos,
    required this.onCreatePractice,
    required this.onDeletePractice,
    required this.onReorderPractices,
    required this.onUpdatePractice,
    required this.onUpdateVideo,
  });

  @override
  State<DashboardScreen> createState() => _MyPracticesScreenState();
}

class _MyPracticesScreenState extends State<DashboardScreen> {
  static const String _personalCategoriesPrefsKey =
      'feelgood_personal_practice_categories_v3';
  static const String _hiddenBuiltInCategoriesPrefsKey =
      'feelgood_hidden_builtin_practice_categories_v1';

  final List<_PersonalPracticeCategory> _personalCategories = [];
  final Set<String> _hiddenBuiltInCategoryIds = <String>{};

  @override
  void initState() {
    super.initState();
    _loadCategoryState();
  }

  Future<void> _loadCategoryState() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_personalCategoriesPrefsKey) ??
        prefs.getString('feelgood_personal_practice_categories_v2') ??
        prefs.getString('feelgood_personal_practice_categories_v1');
    final hidden = prefs.getStringList(_hiddenBuiltInCategoriesPrefsKey) ?? const <String>[];

    final loadedCategories = <_PersonalPracticeCategory>[];
    if (raw != null && raw.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          loadedCategories.addAll(
            decoded.whereType<Map<String, dynamic>>().map(_PersonalPracticeCategory.fromJson),
          );
        }
      } catch (_) {
        // Bad persisted category data should never break the dashboard.
      }
    }

    if (!mounted) return;
    setState(() {
      _personalCategories
        ..clear()
        ..addAll(loadedCategories);
      _hiddenBuiltInCategoryIds
        ..clear()
        ..addAll(hidden);
    });
  }

  Future<void> _saveCategoryState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _personalCategoriesPrefsKey,
      jsonEncode(_personalCategories.map((category) => category.toJson()).toList()),
    );
    await prefs.setStringList(
      _hiddenBuiltInCategoriesPrefsKey,
      _hiddenBuiltInCategoryIds.toList()..sort(),
    );
  }

  void _upsertCategory(_PersonalPracticeCategory category) {
    setState(() {
      final index = _personalCategories.indexWhere((item) => item.id == category.id);
      if (index >= 0) {
        _personalCategories[index] = category;
      } else {
        _personalCategories.add(category);
      }
      _hiddenBuiltInCategoryIds.remove(category.id);
    });
    _saveCategoryState();
  }

  void _deleteCategory(_PracticeCategoryBase category) {
    setState(() {
      _personalCategories.removeWhere((item) => item.id == category.id);
      if (category.id.startsWith('builtin:')) {
        _hiddenBuiltInCategoryIds.add(category.id);
      }
    });
    _saveCategoryState();
  }

  _PersonalPracticeCategory _editableCategoryFrom(_PracticeCategoryBase category) {
    if (category is _PersonalPracticeCategory) return category;

    return _PersonalPracticeCategory.fromCategory(
      category: category,
      practices: category.resolvePractices(widget.practices),
      videos: category.resolveVideos(widget.availableVideos),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);
    final media = MediaQuery.of(context);
    final isLandscape = media.orientation == Orientation.landscape;
    final horizontalPadding = (isLandscape ? 46.0 : 24.0) * s;
    final firstPractice = widget.practices.isNotEmpty ? widget.practices.first : null;
    final recommendedPractice = widget.practices.length > 1 ? widget.practices[1] : firstPractice;

    return AppGradientBackground(
      type: AppGradientBackgroundType.myPractices,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            26 * s,
            horizontalPadding,
            118 * s,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Header(scale: s),
                  SizedBox(height: 26 * s),
                  _NinetiesCaliSection(
                    title: 'Today',
                    scale: s,
                    child: _StreakCard(scale: s),
                  ),
                  SizedBox(height: 24 * s),
                  _NinetiesCaliSection(
                    title: 'Continue',
                    scale: s,
                    child: firstPractice == null
                        ? _EmptyState(
                            scale: s,
                            onCreatePractice: widget.onCreatePractice,
                          )
                        : _ContinueCard(
                            scale: s,
                            practice: firstPractice,
                            onPlay: () => _openPlayer(context, firstPractice),
                            onOpenDetails: () => _openDetails(context, firstPractice),
                          ),
                  ),
                  SizedBox(height: 24 * s),
                  _NinetiesCaliSection(
                    title: 'Categories',
                    scale: s,
                    child: _CategoryRow(
                      scale: s,
                      practices: widget.practices,
                      videos: widget.availableVideos,
                      personalCategories: _personalCategories,
                      hiddenBuiltInCategoryIds: _hiddenBuiltInCategoryIds,
                      onCreateCategory: () => _openCategoryEditor(context),
                      onOpenCategory: (category) => _openCategoryDetails(context, category),
                    ),
                  ),
                  SizedBox(height: 24 * s),
                  _NinetiesCaliSection(
                    title: 'Recommended',
                    scale: s,
                    child: recommendedPractice == null
                        ? _CreatePracticeButton(
                            scale: s,
                            onTap: widget.onCreatePractice,
                          )
                        : _RecommendedCard(
                            scale: s,
                            practice: recommendedPractice,
                            onStart: () => _openPlayer(context, recommendedPractice),
                            onOpenDetails: () => _openDetails(context, recommendedPractice),
                          ),
                  ),
                  if (widget.practices.isNotEmpty) ...[
                    SizedBox(height: 24 * s),
                    _NinetiesCaliSection(
                      title: 'My ${theme.practicePlural}',
                      scale: s,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton.icon(
                              onPressed: widget.onCreatePractice,
                              icon: Icon(CupertinoIcons.add, size: 18 * s),
                              label: Text(
                                'Neu',
                                style: _sans(context,
                                  size: 14 * s,
                                  color: theme.themeColor,
                                  weight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 8 * s),
                          ReorderableListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            buildDefaultDragHandles: false,
                            proxyDecorator: (child, index, animation) {
                              return Material(
                                color: Colors.transparent,
                                child: child,
                              );
                            },
                            itemCount: widget.practices.length,
                            onReorder: widget.onReorderPractices,
                            itemBuilder: (context, index) {
                              final practice = widget.practices[index];

                              return Padding(
                                key: ValueKey(practice.id),
                                padding: EdgeInsets.only(bottom: 12 * s),
                                child: _PracticeCard(
                                  index: index,
                                  scale: s,
                                  practice: practice,
                                  onDelete: () => widget.onDeletePractice(practice.id),
                                  onOpenDetails: () => _openDetails(context, practice),
                                  onPlay: () => _openPlayer(context, practice),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openCategoryEditor(
    BuildContext context, {
    _PracticeCategoryBase? category,
  }) async {
    final editableCategory = category == null ? null : _editableCategoryFrom(category);

    final result = await showModalBottomSheet<_PersonalPracticeCategory>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (_) => _CategoryEditorSheet(
        scale: AppScale.of(context),
        category: editableCategory,
        practices: widget.practices,
        videos: widget.availableVideos,
      ),
    );

    if (result == null) return;
    _upsertCategory(result);
  }

  void _updateCategory(_PersonalPracticeCategory category) {
    _upsertCategory(category);
  }

  void _openCategoryDetails(BuildContext context, _PracticeCategoryBase category) {
    final resolvedPractices = category.resolvePractices(widget.practices);
    final resolvedVideos = category.resolveVideos(widget.availableVideos);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _CategoryDetailsSheet(
        scale: AppScale.of(context),
        category: category,
        practices: resolvedPractices,
        videos: resolvedVideos,
        onEdit: () {
          Navigator.pop(context);
          _openCategoryEditor(context, category: category);
        },
        onDelete: () {
          Navigator.pop(context);
          _deleteCategory(category);
        },
        onCategoryChanged: _updateCategory,
        onOpenPractice: (practice) {
          Navigator.pop(context);
          _openDetails(context, practice);
        },
        onPlayPractice: (practice) {
          Navigator.pop(context);
          _openPlayer(context, practice);
        },
        onOpenVideo: (clip) async {
          Navigator.pop(context);
          final updatedClip = await Navigator.of(context).push<VideoClip>(
            MaterialPageRoute(
              builder: (_) => videoclip_details.VideoclipDetailsScreen(
                clip: clip,
                canEdit: true,
                onVideoChanged: widget.onUpdateVideo,
              ),
            ),
          );

          if (updatedClip != null) widget.onUpdateVideo(updatedClip);
        },
      ),
    );
  }

  void _openDetails(BuildContext context, PracticePlaylist practice) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => practice_details.PracticeDetailsScreen(
          practice: practice,
          availableVideos: widget.availableVideos,
          canEdit: true,
          onPracticeChanged: widget.onUpdatePractice,
          onVideoChanged: widget.onUpdateVideo,
        ),
      ),
    );
  }

  void _openPlayer(BuildContext context, PracticePlaylist practice) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => practice_player.PracticePlayerScreen(
          practice: practice,
        ),
      ),
    );
  }
}
