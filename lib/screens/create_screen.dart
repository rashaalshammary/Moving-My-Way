import 'package:flutter/foundation.dart';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

import '../services/web_video_storage.dart';

import 'package:flutter/material.dart';

import '../core/design/app_scale.dart';

import '../core/design/app_screen_layout.dart';

import '../core/design/app_text.dart';

import '../core/theme/theme_scope.dart';

import '../models/enums.dart';

import '../models/practice_playlist.dart';

import '../models/videoclip.dart';

String _videoMimeTypeForName(String? fileName) {

final extension = fileName?.split('.').last.toLowerCase();

  switch (extension) {

    case 'mov':

      return 'video/quicktime';

    case 'webm':

      return 'video/webm';

    case 'mp4':

    default:

      return 'video/mp4';

  }

}

class CreateScreen extends StatefulWidget {

final List<VideoClip> availableVideos;

final ValueChanged<VideoClip> onVideoCreated;

final ValueChanged<PracticePlaylist> onPracticeCreated;

final VoidCallback? onCancel;

final VoidCallback? onCreated;

const CreateScreen({

    super.key,

required this.availableVideos,

required this.onVideoCreated,

required this.onPracticeCreated,

    this.onCancel,

    this.onCreated,

  });

@override

  State<CreateScreen> createState() => _CreateScreenState();

}

class _CreateScreenState extends State<CreateScreen> {

final TextEditingController titleController = TextEditingController();

final TextEditingController descriptionController = TextEditingController();

  bool isPracticeMode = true;

  bool filtersExpanded = false;

  String? selectedVideoPath;

  String? selectedVideoName;

  Uint8List? selectedVideoBytes;

  String? selectedThumbnailPath;

  String? selectedThumbnailName;

final Set<String> selectedBodyRegions = {};

final Set<String> selectedClipIds = {};

  String? selectedRhythm;

  String? selectedVideoType;

  String? selectedEnvironment;

static const List<String> bodyRegions = [

    'neck',

    'shoulders',

    'arms',

    'elbows',

    'wrists',

    'fingers',

    'spine',

    'chest',

    'upperBack',

    'lowerBack',

    'waist',

    'hips',

    'pelvicFloor',

    'upperThighs',

    'knees',

    'lowerThighs',

    'ankles',

    'toes',

    'wholeBody',

  ];

static const List<String> rhythms = [

    'holding',

    'shifting',

    'pulsing',

    'shaking',

  ];

static const List<String> videoTypes = [

    'explanatory',

    'followAlong',

  ];

static const List<String> environments = [

    'minimalistic',

    'yogaStudio',

    'nature',

  ];

  int get selectedFilterCount {

    return selectedBodyRegions.length +

        (selectedRhythm == null ? 0 : 1) +

        (selectedVideoType == null ? 0 : 1) +

        (selectedEnvironment == null ? 0 : 1);

  }

@override

void dispose() {

    titleController.dispose();

    descriptionController.dispose();

    super.dispose();

  }

void _switchMode(bool value) {

    setState(() {

      isPracticeMode = value;

      filtersExpanded = false;

      selectedClipIds.clear();

      selectedVideoPath = null;

      selectedVideoName = null;

      selectedVideoBytes = null;

      selectedThumbnailPath = null;

      selectedThumbnailName = null;

    });

  }

  
Future<String?> _chooseMediaSource({
  required String title,
  required String galleryLabel,
  required String filesLabel,
}) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      final theme = ThemeScope.of(context);
      return SafeArea(
        child: Container(
          margin: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colors.surface,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Text(
                  title,
                  style: AppText.font(
                    theme.headingFontStyle,
                    size: 20,
                    weight: FontWeight.w700,
                    color: theme.colors.text,
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.photo_library_outlined,
                    color: theme.colors.primary),
                title: Text(galleryLabel),
                onTap: () => Navigator.pop(sheetContext, 'gallery'),
              ),
              ListTile(
                leading: Icon(Icons.folder_open_outlined,
                    color: theme.colors.primary),
                title: Text(filesLabel),
                onTap: () => Navigator.pop(sheetContext, 'files'),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      );
    },
  );
}

Future<void> _pickVideoFile() async {
  final source = await _chooseMediaSource(
    title: 'Video auswählen',
    galleryLabel: 'Aus Galerie wählen',
    filesLabel: 'Aus Dateien wählen',
  );
  if (source == null) return;

  try {
    if (source == 'gallery') {
      final XFile? picked = await ImagePicker().pickVideo(
        source: ImageSource.gallery,
      );
      if (picked == null) return;

      final bytes = kIsWeb ? await picked.readAsBytes() : null;
      if (!mounted) return;
      setState(() {
        selectedVideoPath = picked.path;
        selectedVideoName = picked.name;
        selectedVideoBytes = bytes;
      });
      return;
    }

    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp4', 'mov', 'webm'],
      allowMultiple: false,
      withData: kIsWeb,
    );
    if (result == null || result.files.isEmpty) return;

    final pickedFile = result.files.single;
    if (pickedFile.path == null && pickedFile.bytes == null) {
      _showValidationMessage(
        'Die Videodatei konnte nicht vom Gerät gelesen werden.',
      );
      return;
    }
    if (kIsWeb && pickedFile.bytes == null) {
      _showValidationMessage(
        'Die Videodatei konnte im Browser nicht gelesen werden.',
      );
      return;
    }

    if (!mounted) return;
    setState(() {
      selectedVideoPath = pickedFile.path ??
          'web-upload://${DateTime.now().millisecondsSinceEpoch}/${pickedFile.name}';
      selectedVideoBytes = pickedFile.bytes;
      selectedVideoName = pickedFile.name;
    });
  } catch (error) {
    _showValidationMessage('Das Video konnte nicht ausgewählt werden: $error');
  }
}

Future<void> _pickThumbnailFile() async {
  final source = await _chooseMediaSource(
    title: 'Thumbnail auswählen',
    galleryLabel: 'Aus Galerie wählen',
    filesLabel: 'Aus Dateien wählen',
  );
  if (source == null) return;

  try {
    if (source == 'gallery') {
      final XFile? picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 92,
      );
      if (picked == null) return;

      if (!mounted) return;
      setState(() {
        selectedThumbnailPath = picked.path;
        selectedThumbnailName = picked.name;
      });
      return;
    }

    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
      allowMultiple: false,
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;

    final pickedFile = result.files.single;
    if (pickedFile.path == null && pickedFile.bytes == null) {
      _showValidationMessage(
        'Das Bild konnte nicht aus dem Gerätespeicher gelesen werden.',
      );
      return;
    }

    if (!mounted) return;
    setState(() {
      selectedThumbnailPath = pickedFile.path ??
          'web-upload://${DateTime.now().millisecondsSinceEpoch}/${pickedFile.name}';
      selectedThumbnailName = pickedFile.name;
    });
  } catch (error) {
    _showValidationMessage('Die Datei konnte nicht ausgewählt werden: $error');
  }
}

Future<void> _submit() async {

final title = titleController.text.trim();

final description = descriptionController.text.trim();

    if (title.isEmpty) {

      _showValidationMessage('Bitte gib einen Titel ein.');

      return;

    }

    if (selectedBodyRegions.isEmpty) {

      _showValidationMessage('Bitte wähle mindestens eine Körperregion aus.');

      return;

    }

    if (selectedRhythm == null) {

      _showValidationMessage('Bitte wähle einen Rhythmus aus.');

      return;

    }

    if (selectedVideoType == null) {

      _showValidationMessage('Bitte wähle eine Videoart aus.');

      return;

    }

    if (isPracticeMode) {

      if (selectedClipIds.length < 2) {

        _showValidationMessage(

          'Bitte wähle mindestens zwei Videos für deine Practice aus.',

        );

        return;

      }

final selectedClips = widget.availableVideos

          .where((clip) => selectedClipIds.contains(clip.id))

          .toList();

final newPractice = PracticePlaylist(

        id: 'practice-${DateTime.now().millisecondsSinceEpoch}',

        title: title,

        description:

            description.isEmpty ? 'Keine Beschreibung hinzugefügt.' : description,

        clips: selectedClips,

        createdAt: DateTime.now(),

        isDownloaded: false,

      );

      widget.onPracticeCreated(newPractice);

      widget.onCreated?.call();

      return;

    }

    if (selectedVideoPath == null || (kIsWeb && selectedVideoBytes == null)) {

      _showValidationMessage('Bitte lade eine Video-Datei hoch.');

      return;

    }

final videoId = 'video-${DateTime.now().millisecondsSinceEpoch}';

var videoPath = selectedVideoPath!;

    if (kIsWeb) {

      try {

        await WebVideoStorage.saveVideoBytes(

          videoId,

          selectedVideoBytes!,

          mimeType: _videoMimeTypeForName(selectedVideoName),

        );

        videoPath = WebVideoStorage.pathForVideo(videoId);

      } catch (error) {

        _showValidationMessage(

          'Das Video konnte nicht dauerhaft im Browser gespeichert werden: $error',

        );

        return;

      }

    }

final newVideo = VideoClip(

      id: videoId,

      title: title,

      description:

          description.isEmpty ? 'Keine Beschreibung hinzugefügt.' : description,

      creatorId: 'current-user',

      creatorName: 'You',

      videoAssetPath: videoPath,

      videoBytes: kIsWeb ? null : selectedVideoBytes,

      originalFileName: selectedVideoName,

      thumbnailAssetPath: selectedThumbnailPath,

      duration: const Duration(seconds: 45),

      bodyRegions: selectedBodyRegions.map(_bodyRegionFromString).toList(),

      rythm: _rhythmFromString(selectedRhythm!),

      videoType: _videoTypeFromString(selectedVideoType!),

      environment: selectedEnvironment == null

          ? VideoEnvironment.minimalistic

          : _environmentFromString(selectedEnvironment!),

      visibility: VisibilityStatus.private,

      isDownloaded: true,

    );

    widget.onVideoCreated(newVideo);

    widget.onCreated?.call();

  }

void _showValidationMessage(String message) {

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(content: Text(message)),

    );

  }

  BodyRegion _bodyRegionFromString(String value) {

    return BodyRegion.values.firstWhere((region) => region.name == value);

  }

  Rythm _rhythmFromString(String value) {

    return Rythm.values.firstWhere((rhythm) => rhythm.name == value);

  }

  VideoType _videoTypeFromString(String value) {

    return VideoType.values.firstWhere((type) => type.name == value);

  }

  VideoEnvironment _environmentFromString(String value) {

    return VideoEnvironment.values.firstWhere(

      (environment) => environment.name == value,

      orElse: () => VideoEnvironment.minimalistic,

    );

  }

@override

  Widget build(BuildContext context) {

final s = AppScale.of(context);

final theme = ThemeScope.of(context);

    return Theme(

      data: Theme.of(context).copyWith(

        textSelectionTheme: TextSelectionThemeData(

          cursorColor: theme.colors.primary,

          selectionColor: theme.colors.primary.withValues(alpha: 0.28),

          selectionHandleColor: theme.colors.primary,

        ),

      ),

      child: Scaffold(

        backgroundColor: theme.colors.surface,

        body: SafeArea(

          bottom: false,

          child: Stack(

          children: [

            SingleChildScrollView(

              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

              padding: EdgeInsets.fromLTRB(

                AppScreenLayout.horizontalPadding(context, s),

                36 * s,

                AppScreenLayout.horizontalPadding(context, s),

                112 * s + MediaQuery.paddingOf(context).bottom,

              ),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  _Header(scale: s, onBack: widget.onCancel),

                  SizedBox(height: 34 * s),

                  _ModeSwitch(

                    scale: s,

                    isPracticeMode: isPracticeMode,

                    onChanged: _switchMode,

                  ),

                  SizedBox(height: 34 * s),

                  _WhiteCard(

                    scale: s,

                    child: Column(

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        _CardTitle(

                          text: isPracticeMode

                              ? 'Practice Details'

                              : 'Video Details',

                          scale: s,

                        ),

                        SizedBox(height: 28 * s),

                        _InputBox(

                          scale: s,

                          controller: titleController,

                          label: 'Titel *',

                          hint: isPracticeMode

                              ? 'z.B. Morgen-Practice'

                              : 'z.B. Nacken-Rotation für Anfänger',

                        ),

                        SizedBox(height: 26 * s),

                        _InputBox(

                          scale: s,

                          controller: descriptionController,

                          label: 'Beschreibung (optional)',

                          hint: isPracticeMode

                              ? 'Beschreibe deine Practice...'

                              : 'Beschreibe die Übung...',

                          height: 132,

                          alignTop: true,

                          maxLines: 4,

                        ),

                        SizedBox(height: 30 * s),

                      _UploadBox(

                        scale: s,

                        title: 'Thumbnail (optional)',

                        icon: Icons.upload_outlined,

                        mainText: selectedThumbnailName ??

                            'Tippen, um ein Bild auszuwählen',

                        subText: selectedThumbnailName == null

                            ? 'PNG, JPG oder WebP'

                            : 'Ausgewählt',

                        selected: selectedThumbnailPath != null,

                        onTap: _pickThumbnailFile,

                      ),

                      ],

                    ),

                  ),

                  SizedBox(height: 28 * s),

                  _PropertiesSection(

                    scale: s,

                    filtersExpanded: filtersExpanded,

                    selectedFilterCount: selectedFilterCount,

                    selectedBodyRegions: selectedBodyRegions,

                    selectedRhythm: selectedRhythm,

                    selectedVideoType: selectedVideoType,

                    selectedEnvironment: selectedEnvironment,

                    onToggleFilters: () {

                      setState(() => filtersExpanded = !filtersExpanded);

                    },

                    onBodyRegionTap: (region) {

                      setState(() {

                        selectedBodyRegions.contains(region)

                            ? selectedBodyRegions.remove(region)

                            : selectedBodyRegions.add(region);

                      });

                    },

                    onRhythmTap: (rhythm) {

                      setState(() {

                        selectedRhythm =

                            selectedRhythm == rhythm ? null : rhythm;

                      });

                    },

                    onVideoTypeTap: (type) {

                      setState(() {

                        selectedVideoType =

                            selectedVideoType == type ? null : type;

                      });

                    },

                    onEnvironmentTap: (environment) {

                      setState(() {

                        selectedEnvironment =

                            selectedEnvironment == environment

                                ? null

                                : environment;

                      });

                    },

                  ),

                  if (isPracticeMode) ...[

                    SizedBox(height: 28 * s),

                    _VideoSelectionSection(

                      scale: s,

                      clips: widget.availableVideos,

                      selectedClipIds: selectedClipIds,

                      onClipTap: (clipId) {

                        setState(() {

                          selectedClipIds.contains(clipId)

                              ? selectedClipIds.remove(clipId)

                              : selectedClipIds.add(clipId);

                        });

                      },

                    ),

                  ] else ...[

                    SizedBox(height: 28 * s),

                    _WhiteCard(

                      scale: s,

                      child: _UploadBox(

                        scale: s,

                        title: 'Video-Datei *',

                        icon: Icons.video_file_outlined,

                        mainText: selectedVideoName == null

                            ? 'Klicken zum Hochladen oder Datei hierher\nziehen'

                            : selectedVideoName!,

                        subText: selectedVideoName == null

                            ? 'MP4, MOV oder WebM'

                            : 'Bereit zum Hochladen',

                        selected: selectedVideoPath != null,

                        onTap: _pickVideoFile,

                      ),

                    ),

                  ],

                ],

              ),

            ),

            _BottomActionBar(

              scale: s,

              label: isPracticeMode ? 'Practice erstellen' : 'Video hochladen',

              onCancel: widget.onCancel,

              onSubmit: _submit,

            ),

          ],

        ),

      ),

      ),

    );

  }

}

class _Header extends StatelessWidget {

final double scale;

final VoidCallback? onBack;

const _Header({

required this.scale,

required this.onBack,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return Row(

      children: [

        GestureDetector(

          behavior: HitTestBehavior.opaque,

          onTap: onBack,

          child: Icon(

            Icons.arrow_back,

            color: theme.colors.primary,

            size: 32 * s,

          ),

        ),

        SizedBox(width: 28 * s),

        Expanded(

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(

                'Erstellen',

                maxLines: 1,

                overflow: TextOverflow.ellipsis,

                style: AppText.font(

                  theme.headingFontStyle,

                  size: 42 * s,

                  weight: FontWeight.w700,

                  color: theme.colors.text,

                ),

              ),

              Text(

                'Practice oder Video',

                maxLines: 1,

                overflow: TextOverflow.ellipsis,

                style: AppText.font(

                  theme.bodyFontStyle,

                  size: 25 * s,

                  weight: FontWeight.w500,

                  color: theme.colors.primary,

                ),

              ),

            ],

          ),

        ),

      ],

    );

  }

}

class _ModeSwitch extends StatelessWidget {

final double scale;

final bool isPracticeMode;

final ValueChanged<bool> onChanged;

const _ModeSwitch({

required this.scale,

required this.isPracticeMode,

required this.onChanged,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return Container(

      height: 92 * s,

      padding: EdgeInsets.all(8 * s),

      decoration: BoxDecoration(

        color: theme.colors.secondary.withValues(alpha: 0.28),

        borderRadius: BorderRadius.circular(46 * s),

      ),

      child: Row(

        children: [

          Expanded(

            child: _ModeButton(

              scale: s,

              label: 'Video hochladen',

              icon: Icons.upload_outlined,

              selected: !isPracticeMode,

              onTap: () => onChanged(false),

            ),

          ),

          SizedBox(width: 8 * s),

          Expanded(

            child: _ModeButton(

              scale: s,

              label: 'Practice erstellen',

              icon: Icons.playlist_add,

              selected: isPracticeMode,

              onTap: () => onChanged(true),

            ),

          ),

        ],

      ),

    );

  }

}

class _ModeButton extends StatelessWidget {

final double scale;

final String label;

final IconData icon;

final bool selected;

final VoidCallback onTap;

const _ModeButton({

required this.scale,

required this.label,

required this.icon,

required this.selected,

required this.onTap,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return GestureDetector(

      behavior: HitTestBehavior.opaque,

      onTap: onTap,

      child: Container(

        height: double.infinity,

        decoration: BoxDecoration(

          color: selected ? theme.colors.surface : Colors.transparent,

          borderRadius: BorderRadius.circular(40 * s),

        ),

        child: Row(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(

              icon,

              color: theme.colors.primary,

              size: 23 * s,

            ),

            SizedBox(width: 8 * s),

            Flexible(

              child: Text(

                label,

                maxLines: 1,

                overflow: TextOverflow.ellipsis,

                style: AppText.font(

                  theme.bodyFontStyle,

                  size: 21 * s,

                  weight: FontWeight.w700,

                  color: theme.colors.primary,

                ),

              ),

            ),

          ],

        ),

      ),

    );

  }

}

class _WhiteCard extends StatelessWidget {

final double scale;

final Widget child;

const _WhiteCard({

required this.scale,

required this.child,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return Container(

      width: double.infinity,

      padding: EdgeInsets.all(30 * s),

      decoration: BoxDecoration(

        color: theme.colors.surface,

        borderRadius: BorderRadius.circular(34 * s),

        border: Border.all(

          color: theme.colors.border,

          width: 1.2,

        ),

      ),

      child: child,

    );

  }

}

class _CardTitle extends StatelessWidget {

final String text;

final double scale;

const _CardTitle({

required this.text,

required this.scale,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return Text(

      text,

      style: AppText.font(

        theme.headingFontStyle,

        size: 28 * s,

        weight: FontWeight.w700,

        color: theme.colors.primary,

      ),

    );

  }

}

class _SectionTitle extends StatelessWidget {

final String text;

final double scale;

const _SectionTitle({

required this.text,

required this.scale,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return Text(

      text,

      style: AppText.font(

        theme.bodyFontStyle,

        size: 23 * s,

        weight: FontWeight.w600,

        color: theme.colors.primary,

      ),

    );

  }

}

class _InputBox extends StatefulWidget {

final double scale;

final TextEditingController controller;

final String label;

final String hint;

final double height;

final bool alignTop;

final int maxLines;

const _InputBox({

required this.scale,

required this.controller,

required this.label,

required this.hint,

    this.height = 70,

    this.alignTop = false,

    this.maxLines = 1,

  });

@override

  State<_InputBox> createState() => _InputBoxState();

}

class _InputBoxState extends State<_InputBox> {

late final FocusNode focusNode;

@override

void initState() {

    super.initState();

    focusNode = FocusNode()..addListener(_handleFocusChange);

  }

@override

void dispose() {

    focusNode

      ..removeListener(_handleFocusChange)

      ..dispose();

    super.dispose();

  }

void _handleFocusChange() {

    if (mounted) setState(() {});

  }

@override

  Widget build(BuildContext context) {

final s = widget.scale;

final theme = ThemeScope.of(context);

final borderColor =

        focusNode.hasFocus ? theme.colors.primary : theme.colors.border;

final borderWidth = focusNode.hasFocus ? 2.0 : 1.5;

    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        _SectionTitle(text: widget.label, scale: s),

        SizedBox(height: 12 * s),

        AnimatedContainer(

          duration: const Duration(milliseconds: 140),

          height: widget.height * s,

          width: double.infinity,

          padding: EdgeInsets.symmetric(horizontal: 22 * s),

          alignment: widget.alignTop ? Alignment.topLeft : Alignment.centerLeft,

          decoration: BoxDecoration(

            color: Colors.white,

            borderRadius: BorderRadius.circular(30 * s),

            border: Border.all(color: borderColor, width: borderWidth),

          ),

          child: TextField(

            controller: widget.controller,

            focusNode: focusNode,

            cursorColor: theme.colors.primary,

            maxLines: widget.maxLines,

            textAlignVertical: widget.alignTop

                ? TextAlignVertical.top

                : TextAlignVertical.center,

            decoration: InputDecoration(

              border: InputBorder.none,

              hintText: widget.hint,

              hintStyle: AppText.font(

                theme.bodyFontStyle,

                size: 21 * s,

                weight: FontWeight.w500,

                color: theme.colors.border,

              ),

            ),

            style: AppText.font(

              theme.bodyFontStyle,

              size: 21 * s,

              weight: FontWeight.w600,

              color: theme.colors.primary,

            ),

          ),

        ),

      ],

    );

  }

}

class _PropertiesSection extends StatelessWidget {

final double scale;

final bool filtersExpanded;

final int selectedFilterCount;

final Set<String> selectedBodyRegions;

final String? selectedRhythm;

final String? selectedVideoType;

final String? selectedEnvironment;

final VoidCallback onToggleFilters;

final ValueChanged<String> onBodyRegionTap;

final ValueChanged<String> onRhythmTap;

final ValueChanged<String> onVideoTypeTap;

final ValueChanged<String> onEnvironmentTap;

const _PropertiesSection({

required this.scale,

required this.filtersExpanded,

required this.selectedFilterCount,

required this.selectedBodyRegions,

required this.selectedRhythm,

required this.selectedVideoType,

required this.selectedEnvironment,

required this.onToggleFilters,

required this.onBodyRegionTap,

required this.onRhythmTap,

required this.onVideoTypeTap,

required this.onEnvironmentTap,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

    return _WhiteCard(

      scale: s,

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          _CardTitle(text: 'Eigenschaften *', scale: s),

          SizedBox(height: 18 * s),

          _SectionTitle(

            text: 'Körperregion *, Rhythmus * und Videoart *',

            scale: s,

          ),

          SizedBox(height: 22 * s),

          _ExpandableFilterBox(

            scale: s,

            expanded: filtersExpanded,

            selectedCount: selectedFilterCount,

            onTap: onToggleFilters,

            selectedBodyRegions: selectedBodyRegions,

            selectedRhythm: selectedRhythm,

            selectedVideoType: selectedVideoType,

            selectedEnvironment: selectedEnvironment,

            onBodyRegionTap: onBodyRegionTap,

            onRhythmTap: onRhythmTap,

            onVideoTypeTap: onVideoTypeTap,

            onEnvironmentTap: onEnvironmentTap,

          ),

        ],

      ),

    );

  }

}

class _ExpandableFilterBox extends StatelessWidget {

final double scale;

final bool expanded;

final int selectedCount;

final VoidCallback onTap;

final Set<String> selectedBodyRegions;

final String? selectedRhythm;

final String? selectedVideoType;

final String? selectedEnvironment;

final ValueChanged<String> onBodyRegionTap;

final ValueChanged<String> onRhythmTap;

final ValueChanged<String> onVideoTypeTap;

final ValueChanged<String> onEnvironmentTap;

const _ExpandableFilterBox({

required this.scale,

required this.expanded,

required this.selectedCount,

required this.onTap,

required this.selectedBodyRegions,

required this.selectedRhythm,

required this.selectedVideoType,

required this.selectedEnvironment,

required this.onBodyRegionTap,

required this.onRhythmTap,

required this.onVideoTypeTap,

required this.onEnvironmentTap,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return AnimatedContainer(

      duration: const Duration(milliseconds: 220),

      curve: Curves.easeOut,

      width: double.infinity,

      decoration: BoxDecoration(

        color: theme.colors.secondary.withValues(alpha: 0.28),

        borderRadius: BorderRadius.circular(28 * s),

        border: Border.all(

          color: theme.borderColor,

          width: 1.2,

        ),

      ),

      child: Column(

        children: [

          GestureDetector(

            behavior: HitTestBehavior.opaque,

            onTap: onTap,

            child: Container(

              height: 72 * s,

              padding: EdgeInsets.symmetric(horizontal: 20 * s),

              child: Row(

                children: [

                  Icon(

                    Icons.filter_alt_outlined,

                    color: theme.themeColor,

                    size: 25 * s,

                  ),

                  SizedBox(width: 14 * s),

                  Expanded(

                    child: Text(

                      selectedCount == 0 ? 'Filter' : 'Filter ($selectedCount)',

                      maxLines: 1,

                      overflow: TextOverflow.ellipsis,

                      style: AppText.font(

                        theme.bodyFontStyle,

                        size: 30 * s,

                        weight: FontWeight.w900,

                        color: theme.themeColor,

                      ),

                    ),

                  ),

                  AnimatedRotation(

                    turns: expanded ? 0.5 : 0,

                    duration: const Duration(milliseconds: 220),

                    child: Icon(

                      Icons.keyboard_arrow_down_rounded,

                      color: theme.themeColor,

                      size: 30 * s,

                    ),

                  ),

                ],

              ),

            ),

          ),

          if (expanded)

            Padding(

              padding: EdgeInsets.fromLTRB(20 * s, 4 * s, 20 * s, 24 * s),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  _FilterGroupTitle(scale: s, text: 'Körperregionen *'),

                  SizedBox(height: 12 * s),

                  _ChipWrap(

                    scale: s,

                    items: _CreateScreenState.bodyRegions,

                    selectedItems: selectedBodyRegions,

                    onTap: onBodyRegionTap,

                  ),

                  SizedBox(height: 24 * s),

                  _FilterGroupTitle(scale: s, text: 'Rhythmus *'),

                  SizedBox(height: 12 * s),

                  _SingleSelectWrap(

                    scale: s,

                    items: _CreateScreenState.rhythms,

                    selectedItem: selectedRhythm,

                    onTap: onRhythmTap,

                  ),

                  SizedBox(height: 24 * s),

                  _FilterGroupTitle(scale: s, text: 'Videoart *'),

                  SizedBox(height: 12 * s),

                  _SingleSelectWrap(

                    scale: s,

                    items: _CreateScreenState.videoTypes,

                    selectedItem: selectedVideoType,

                    onTap: onVideoTypeTap,

                  ),

                  SizedBox(height: 24 * s),

                  _FilterGroupTitle(scale: s, text: 'Umgebung (optional)'),

                  SizedBox(height: 12 * s),

                  _SingleSelectWrap(

                    scale: s,

                    items: _CreateScreenState.environments,

                    selectedItem: selectedEnvironment,

                    onTap: onEnvironmentTap,

                  ),

                ],

              ),

            ),

        ],

      ),

    );

  }

}

class _FilterGroupTitle extends StatelessWidget {

final double scale;

final String text;

const _FilterGroupTitle({

required this.scale,

required this.text,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return Text(

      text,

      style: AppText.font(

        theme.bodyFontStyle,

        size: 20 * s,

        weight: FontWeight.w700,

        color: theme.textColor,

      ),

    );

  }

}

class _ChipWrap extends StatelessWidget {

final double scale;

final List<String> items;

final Set<String> selectedItems;

final ValueChanged<String> onTap;

const _ChipWrap({

required this.scale,

required this.items,

required this.selectedItems,

required this.onTap,

  });

@override

  Widget build(BuildContext context) {

    return Wrap(

      spacing: 9 * scale,

      runSpacing: 10 * scale,

      children: items.map((item) {

        return _FilterChipButton(

          scale: scale,

          label: item,

          selected: selectedItems.contains(item),

          onTap: () => onTap(item),

        );

      }).toList(),

    );

  }

}

class _SingleSelectWrap extends StatelessWidget {

final double scale;

final List<String> items;

final String? selectedItem;

final ValueChanged<String> onTap;

const _SingleSelectWrap({

required this.scale,

required this.items,

required this.selectedItem,

required this.onTap,

  });

@override

  Widget build(BuildContext context) {

    return Wrap(

      spacing: 9 * scale,

      runSpacing: 10 * scale,

      children: items.map((item) {

        return _FilterChipButton(

          scale: scale,

          label: item,

          selected: selectedItem == item,

          onTap: () => onTap(item),

        );

      }).toList(),

    );

  }

}

class _FilterChipButton extends StatelessWidget {

final double scale;

final String label;

final bool selected;

final VoidCallback onTap;

const _FilterChipButton({

required this.scale,

required this.label,

required this.selected,

required this.onTap,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return GestureDetector(

      behavior: HitTestBehavior.opaque,

      onTap: onTap,

      child: AnimatedContainer(

        duration: const Duration(milliseconds: 160),

        padding: EdgeInsets.symmetric(horizontal: 13 * s, vertical: 8 * s),

        decoration: BoxDecoration(

          color: selected ? theme.themeColor : theme.surfaceColor,

          borderRadius: BorderRadius.circular(18 * s),

          border: Border.all(

            color: selected ? theme.themeColor : theme.borderColor,

            width: 1.2,

          ),

        ),

        child: Text(

          label,

          style: AppText.font(

            theme.bodyFontStyle,

            size: 16 * s,

            weight: FontWeight.w700,

            color: selected ? Colors.white : theme.textColor,

          ),

        ),

      ),

    );

  }

}

class _VideoSelectionSection extends StatelessWidget {

final double scale;

final List<VideoClip> clips;

final Set<String> selectedClipIds;

final ValueChanged<String> onClipTap;

const _VideoSelectionSection({

required this.scale,

required this.clips,

required this.selectedClipIds,

required this.onClipTap,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return _WhiteCard(

      scale: s,

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          _CardTitle(text: 'Videos auswählen *', scale: s),

          SizedBox(height: 12 * s),

          Text(

            'Wähle mindestens zwei Videos für diese Practice aus.',

            style: AppText.font(

              theme.bodyFontStyle,

              size: 20 * s,

              weight: FontWeight.w500,

              color: theme.colors.text,

            ),

          ),

          SizedBox(height: 24 * s),

          Text(

            '${clips.length} Videos verfügbar · ${selectedClipIds.length} ausgewählt',

            style: AppText.font(

              theme.bodyFontStyle,

              size: 21 * s,

              weight: FontWeight.w700,

              color: theme.colors.text,

            ),

          ),

          SizedBox(height: 22 * s),

          if (clips.isEmpty)

            Text(

              'Noch keine Videos verfügbar.',

              style: AppText.font(

                theme.bodyFontStyle,

                size: 20 * s,

                weight: FontWeight.w500,

                color: theme.colors.text,

              ),

            )

          else

            ...clips.map(

              (clip) => Padding(

                padding: EdgeInsets.only(bottom: 24 * s),

                child: _SelectablePracticeVideoCard(

                  scale: s,

                  clip: clip,

                  selected: selectedClipIds.contains(clip.id),

                  onTap: () => onClipTap(clip.id),

                ),

              ),

            ),

        ],

      ),

    );

  }

}

class _SelectablePracticeVideoCard extends StatelessWidget {

final double scale;

final VideoClip clip;

final bool selected;

final VoidCallback onTap;

const _SelectablePracticeVideoCard({

required this.scale,

required this.clip,

required this.selected,

required this.onTap,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return GestureDetector(

      behavior: HitTestBehavior.opaque,

      onTap: onTap,

      child: AnimatedContainer(

        duration: const Duration(milliseconds: 160),

        width: double.infinity,

        padding: EdgeInsets.all(18 * s),

        decoration: BoxDecoration(

          color: selected

              ? theme.colors.primary.withValues(alpha: 0.28)

              : theme.colors.secondary.withValues(alpha: 0.28),

          borderRadius: BorderRadius.circular(26 * s),

          border: Border.all(

            color: selected ? theme.colors.primary : theme.colors.border,

            width: selected ? 2.4 : 1.2,

          ),

        ),

        child: Row(

          children: [

            Container(

              width: 54 * s,

              height: 54 * s,

              decoration: BoxDecoration(

                color: selected ? theme.colors.primary : theme.colors.secondary,

                shape: BoxShape.circle,

              ),

              child: Icon(

                selected ? Icons.check_rounded : Icons.play_arrow_rounded,

                color: selected ? Colors.white : theme.colors.primary,

                size: 30 * s,

              ),

            ),

            SizedBox(width: 16 * s),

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

                      size: 22 * s,

                      weight: FontWeight.w700,

                      color: theme.colors.text,

                    ),

                  ),

                  SizedBox(height: 5 * s),

                  Text(

                    clip.creatorName,

                    maxLines: 1,

                    overflow: TextOverflow.ellipsis,

                    style: AppText.font(

                      theme.bodyFontStyle,

                      size: 17 * s,

                      weight: FontWeight.w500,

                      color: theme.colors.text,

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

class _UploadBox extends StatelessWidget {

final double scale;

final String title;

final IconData icon;

final String mainText;

final String subText;

final bool selected;

final VoidCallback onTap;

const _UploadBox({

required this.scale,

required this.title,

required this.icon,

required this.mainText,

required this.subText,

required this.selected,

required this.onTap,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return GestureDetector(

      behavior: HitTestBehavior.opaque,

      onTap: onTap,

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          _SectionTitle(text: title, scale: s),

          SizedBox(height: 16 * s),

          Container(

            width: double.infinity,

            height: 235 * s,

            padding: EdgeInsets.symmetric(horizontal: 18 * s),

            decoration: BoxDecoration(

              borderRadius: BorderRadius.circular(30 * s),

              border: Border.all(

                color: selected ? theme.colors.primary : theme.colors.border,

                width: selected ? 2.4 : 2,

              ),

            ),

            child: Column(

              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                Icon(

                  selected ? Icons.check_circle_outline : icon,

                  color: selected ? theme.colors.primary : theme.colors.border,

                  size: 60 * s,

                ),

                SizedBox(height: 16 * s),

                Text(

                  mainText,

                  maxLines: 2,

                  overflow: TextOverflow.ellipsis,

                  textAlign: TextAlign.center,

                  style: AppText.font(

                    theme.bodyFontStyle,

                    size: 21 * s,

                    weight: FontWeight.w500,

                    color: theme.colors.text,

                  ),

                ),

                SizedBox(height: 10 * s),

                Text(

                  subText,

                  textAlign: TextAlign.center,

                  style: AppText.font(

                    theme.bodyFontStyle,

                    size: 17 * s,

                    weight: FontWeight.w500,

                    color: theme.colors.text,

                  ),

                ),

              ],

            ),

          ),

        ],

      ),

    );

  }

}

class _BottomActionBar extends StatelessWidget {

final double scale;

final String label;

final VoidCallback? onCancel;

final VoidCallback onSubmit;

const _BottomActionBar({

required this.scale,

required this.label,

required this.onCancel,

required this.onSubmit,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return Positioned(

      left: 16 * s,

      right: 16 * s,

      bottom: MediaQuery.paddingOf(context).bottom,

      child: Container(

        padding: EdgeInsets.all(12 * s),

        decoration: BoxDecoration(

          color: theme.colors.border,

          borderRadius: BorderRadius.circular(30 * s),

          border: Border.all(

            color: theme.colors.border,

          ),

          boxShadow: [

            BoxShadow(

              color: Colors.black.withValues(alpha: theme.glassEffectsEnabled ? 0.12 : 0.08),

              blurRadius: 24 * s,

              offset: Offset(0, 10 * s),

            ),

          ],

        ),

        child: Row(

          children: [

            Expanded(

              flex: 2,

              child: _ActionButton(

                label: label,

                filled: true,

                scale: s,

                onTap: onSubmit,

              ),

            ),

            SizedBox(width: 12 * s),

            Expanded(

              child: _ActionButton(

                label: 'Abbrechen',

                filled: false,

                scale: s,

                onTap: onCancel ?? () {},

              ),

            ),

          ],

        ),

      ),

    );

  }

}

class _ActionButton extends StatelessWidget {

final String label;

final bool filled;

final double scale;

final VoidCallback onTap;

const _ActionButton({

required this.label,

required this.filled,

required this.scale,

required this.onTap,

  });

@override

  Widget build(BuildContext context) {

final s = scale;

final theme = ThemeScope.of(context);

    return GestureDetector(

      behavior: HitTestBehavior.opaque,

      onTap: onTap,

      child: Container(

        height: 56 * s,

        decoration: BoxDecoration(

          color: filled ? theme.colors.primary : theme.colors.surface,

          borderRadius: BorderRadius.circular(22 * s),

          border:

              filled ? null : Border.all(color: theme.colors.secondary, width: 1.5),

        ),

        alignment: Alignment.center,

        child: Text(

          label,

          maxLines: 1,

          overflow: TextOverflow.ellipsis,

          style: AppText.font(

            theme.bodyFontStyle,

            size: 16 * s,

            weight: FontWeight.w800,

            color: filled ? theme.colors.surface : theme.colors.primary,

          ),

        ),

      ),

    );

  }

}
