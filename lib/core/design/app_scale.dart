import 'dart:math' as math;

import 'package:flutter/widgets.dart';

class AppScale {
  const AppScale._();

  static double of(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return ((math.min(width / 393, 1.12) * 0.70).clamp(0.58, 0.88))
        .toDouble();
  }

  static double designWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return math.min(width, 393);
  }
}