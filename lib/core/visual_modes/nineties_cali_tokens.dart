import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NinetiesCaliTokens {
  const NinetiesCaliTokens._();

  static const Color ink = Color(0xFF141124);
  static const Color mutedInk = Color(0xFF4C4661);
  static const Color hotPink = Color(0xFFFF3B8D);
  static const Color bubblePink = Color(0xFFFFB8D8);
  static const Color softPink = Color(0xFFFFD9EA);
  static const Color windowPink = Color(0xFFFFB6D3);
  static const Color titleMint = Color(0xFFBFEFDF);
  static const Color mint = Color(0xFFC3F2E4);
  static const Color mintDark = Color(0xFF8EDDC8);
  static const Color cream = Color(0xFFFFFBF6);
  static const Color line = Color(0xFF1B1826);
  static const Color taskbar = Color(0xFFFFC1DA);

  static const double pixelBorder = 1.6;
  static const double radius = 5;

  static TextStyle pixel({
    required double size,
    Color color = ink,
    FontWeight weight = FontWeight.w700,
    double height = 1.16,
  }) {
    return GoogleFonts.pressStart2p(
      fontSize: size,
      color: color,
      fontWeight: weight,
      height: height,
    );
  }

  static TextStyle soft({
    required double size,
    Color color = ink,
    FontWeight weight = FontWeight.w700,
    double height = 1.12,
  }) {
    return GoogleFonts.vt323(
      fontSize: size,
      color: color,
      fontWeight: weight,
      height: height,
    );
  }

  static BoxShadow get crispShadow {
    return BoxShadow(
      color: line.withValues(alpha: 0.34),
      blurRadius: 0,
      offset: const Offset(4, 4),
    );
  }
}
