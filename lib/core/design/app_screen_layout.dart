import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// Central screen width rules for the app content frame.
///
/// Liquid Glass / Original UI gets a smaller edge inset so glass cards can use
/// more of the available phone width. 90s Cali keeps its old larger desktop-like
/// spacing so the retro window layout does not visually change.
class AppScreenLayout {
  const AppScreenLayout._();

  static double horizontalPadding(
    BuildContext context,
    double scale, {
    double ninetiesPortrait = 31,
    double ninetiesLandscape = 46,
    double liquidPortrait = 14,
    double liquidLandscape = 22,
  }) {
    final theme = ThemeScope.of(context);
    final isLandscape = MediaQuery.orientationOf(context) == Orientation.landscape;

    if (theme.isNinetiesCaliAesthetic) {
      return (isLandscape ? ninetiesLandscape : ninetiesPortrait) * scale;
    }

    return (isLandscape ? liquidLandscape : liquidPortrait) * scale;
  }

  static double maxContentWidth(
    BuildContext context, {
    double nineties = 680,
    double liquid = 760,
  }) {
    final theme = ThemeScope.of(context);
    return theme.isNinetiesCaliAesthetic ? nineties : liquid;
  }
}
