// ignore_for_file: unused_import

import 'package:flutter/material.dart';

import 'core/design/app_colors.dart';
import 'core/design/app_text.dart';
import 'package:movingmyway/core/theme/theme_scope.dart';

import 'data/mock/mock_data.dart';

import 'models/practice_playlist.dart';
import 'models/videoclip.dart';

import 'screens/create_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/following_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/my_profile_screen.dart';
import 'screens/startup/user_setup_screen.dart';
import 'package:movingmyway/screens/settings_screen.dart';

import 'services/local_storage_service.dart';
import 'services/theme_service.dart';
import 'shared/widgets/app_bottom_navigation.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageService.init();
  runApp(const FeelGoodStretchesApp());
}

class FeelGoodStretchesApp extends StatefulWidget {
  const FeelGoodStretchesApp({super.key});

  @override
  State<FeelGoodStretchesApp> createState() =>
      _FeelGoodStretchesAppState();
}

class _FeelGoodStretchesAppState extends State<FeelGoodStretchesApp> {
  final ThemeService themeService = ThemeService();

  @override
  void initState() {
    super.initState();
    themeService.addListener(_onThemeChanged);
    AppText.updateTextScaleFactor(themeService.textScaleFactor);
  }

  @override
  void dispose() {
    themeService.removeListener(_onThemeChanged);
    themeService.dispose();
    super.dispose();
  }

  void _onThemeChanged() {
    AppText.updateTextScaleFactor(themeService.textScaleFactor);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    AppText.updateTextScaleFactor(themeService.textScaleFactor);

    return ThemeScope(
      service: themeService,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Feel Good Stretches',
        builder: (context, child) {
          final media = MediaQuery.of(context);

          return MediaQuery(
            data: media.copyWith(
              textScaler: const TextScaler.linear(1.0),
            ),
            child: child ?? const SizedBox.shrink(),
          );
        },
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: themeService.backgroundColor,
          splashFactory: InkRipple.splashFactory,
        ),
        home: themeService.initialSetupCompleted
            ? const MainNavigationScreen()
            : const UserSetupScreen(),
      ),
    );
  }
}


class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int currentIndex = 0;

  List<PracticePlaylist> practices = [];
  List<VideoClip> videos = [];
  bool isLoadingLocalData = true;

  final Set<String> favoriteVideoIds = {};

  @override
  void initState() {
    super.initState();
    _loadLocalData();
  }

  Future<void> _loadLocalData() async {
    final loadedVideos = await LocalStorageService.getVideos();
    final loadedPractices = await LocalStorageService.getPractices();

    if (!mounted) return;

    setState(() {
      videos = loadedVideos;
      practices = loadedPractices;
      isLoadingLocalData = false;
    });
  }

  void _changeTab(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  void _addPractice(PracticePlaylist practice) async {
    final savedPractice = await LocalStorageService.savePractice(practice);

    if (!mounted) return;

    setState(() {
      practices.insert(0, savedPractice);
      currentIndex = 0;
    });

    await LocalStorageService.savePracticeOrder(practices);
  }

  void _deletePractice(String practiceId) async {
    await LocalStorageService.deletePractice(practiceId);

    if (!mounted) return;

    setState(() {
      practices.removeWhere((practice) => practice.id == practiceId);
    });

    await LocalStorageService.savePracticeOrder(practices);
  }

  void _reorderPractices(int oldIndex, int newIndex) async {
    setState(() {
      if (newIndex > oldIndex) {
        newIndex -= 1;
      }

      final item = practices.removeAt(oldIndex);
      practices.insert(newIndex, item);
    });

    await LocalStorageService.savePracticeOrder(practices);
  }

  void _addVideo(VideoClip video) async {
    final savedVideo = await LocalStorageService.saveVideo(video);

    if (!mounted) return;

    setState(() {
      videos.insert(0, savedVideo);
      currentIndex = 1;
    });
  }

  void _updatePractice(PracticePlaylist updatedPractice) async {
    await LocalStorageService.savePractice(updatedPractice);

    if (!mounted) return;

    setState(() {
      practices = practices.map((practice) {
        return practice.id == updatedPractice.id ? updatedPractice : practice;
      }).toList();
    });

    await LocalStorageService.savePracticeOrder(practices);
  }

  void _updateVideo(VideoClip updatedVideo) async {
    final savedVideo = await LocalStorageService.saveVideo(
      updatedVideo,
      copyFileToAppStorage: false,
    );

    if (!mounted) return;

    setState(() {
      videos = videos.map((video) {
        return video.id == savedVideo.id ? savedVideo : video;
      }).toList();

      practices = practices.map((practice) {
        final updatedClips = practice.clips.map((clip) {
          return clip.id == savedVideo.id ? savedVideo : clip;
        }).toList();

        return practice.copyWith(clips: updatedClips);
      }).toList();
    });

    for (final practice in practices) {
      if (practice.clips.any((clip) => clip.id == savedVideo.id)) {
        await LocalStorageService.savePractice(practice);
      }
    }
  }

  void _toggleFavoriteVideo(String videoId) {
    setState(() {
      if (favoriteVideoIds.contains(videoId)) {
        favoriteVideoIds.remove(videoId);
      } else {
        favoriteVideoIds.add(videoId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoadingLocalData) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    Widget currentScreen;

    switch (currentIndex) {
      case 0:
        currentScreen = DashboardScreen(
          practices: practices,
          availableVideos: videos,
          onCreatePractice: () {
            _changeTab(2);
          },
          onDeletePractice: _deletePractice,
          onReorderPractices: _reorderPractices,
          onUpdatePractice: _updatePractice,
          onUpdateVideo: _updateVideo,
        );
        break;

      case 1:
        currentScreen = ExploreScreen(
          videos: videos,
          favoriteVideoIds: favoriteVideoIds,
          onToggleFavorite: _toggleFavoriteVideo,
        );
        break;

      case 2:
        currentScreen = CreateScreen(
          availableVideos: videos,
          onVideoCreated: _addVideo,
          onPracticeCreated: _addPractice,
          onCancel: () {
            _changeTab(0);
          },
          onCreated: () {
            _changeTab(0);
          },
        );
        break;

      case 3:
        currentScreen = MyProfileScreen(
          uploadedVideos: videos.where((video) {
            return video.creatorId == 'current-user';
          }).toList(),
          favoriteVideos: videos.where((video) {
            return favoriteVideoIds.contains(video.id);
          }).toList(),
          favoriteVideoIds: favoriteVideoIds,
          onToggleFavorite: _toggleFavoriteVideo,
          onUploadVideo: () {
            _changeTab(2);
          },
        );
        break;

      case 4:
        currentScreen = const FollowingScreen();
        break;

      default:
        currentScreen = const SizedBox();
    }

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,

      body: currentScreen,
      
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: currentIndex,
        onTap: _changeTab,
      ),
    );
  }
}