import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/app_theme.dart';

enum AppTextRole {
  normal,
  screenTitle,
  avatarInitials,
  navigationLabel,
}

class AppText {
  const AppText._();

  static double _textScaleFactor = 1.0;

  // Keep this range in sync with AppThemeConfig.
  static const double _minTextScaleFactor = 0.85;
  static const double _maxTextScaleFactor = 1.30;

  static void updateTextScaleFactor(double factor) {
    _textScaleFactor = _safeClamp(
      factor,
      _minTextScaleFactor,
      _maxTextScaleFactor,
    );
  }

  static double textScaleFactor({AppTextRole role = AppTextRole.normal}) {
    switch (role) {
      case AppTextRole.normal:
        return _textScaleFactor;
      case AppTextRole.screenTitle:
        return _screenTitleScaleFactor;
      case AppTextRole.avatarInitials:
        return 1.0;
      case AppTextRole.navigationLabel:
        return _navigationScaleFactor;
    }
  }

  static double get _navigationScaleFactor {
    // Bottom navigation reacts gently so labels never blow up inside compact bars.
    final shifted = 0.94 + ((_textScaleFactor - 1.0) * 0.42);
    return _safeClamp(shifted, 0.88, 1.06);
  }

  static double get _screenTitleScaleFactor {
    // Titles keep hierarchy but avoid overflow on narrow phones.
    final shifted = 1.02 + ((_textScaleFactor - 1.0) * 0.72);
    return _safeClamp(shifted, 0.96, 1.22);
  }

  static double scaledSize(
    double size, {
    AppTextRole role = AppTextRole.normal,
    double? minSize,
    double? maxSize,
  }) {
    return scaledSizeForFont(
      size,
      style: null,
      role: role,
      minSize: minSize,
      maxSize: maxSize,
    );
  }

  static double scaledSizeForFont(
    double size, {
    required AppFontStyle? style,
    AppTextRole role = AppTextRole.normal,
    double? minSize,
    double? maxSize,
  }) {
    final rawScale = textScaleFactor(role: role);
    final effectiveScale = _fontAwareScale(rawScale, style, role);

    // Avatar initials stay fixed so round avatars do not jump or overflow.
    final rawSize = role == AppTextRole.avatarInitials ? size : size * effectiveScale;

    final fallbackMin = _fontAwareMinSize(size, style, role);
    final fallbackMax = _fontAwareMaxSize(size, style, role);

    final effectiveMinSize = minSize ?? fallbackMin;
    final effectiveMaxSize = maxSize ?? fallbackMax;

    return _safeClamp(rawSize, effectiveMinSize, effectiveMaxSize);
  }

  static bool _isScriptFont(AppFontStyle? style) {
    switch (style) {
      case AppFontStyle.ballet:
      case AppFontStyle.pacifico:
      case AppFontStyle.dancingScript:
      case AppFontStyle.greatVibes:
      case AppFontStyle.satisfy:
        return true;
      default:
        return false;
    }
  }

  static bool _isBalletFont(AppFontStyle? style) {
    return style == AppFontStyle.ballet;
  }

  static bool _isDecorativeLargeFont(AppFontStyle? style) {
    switch (style) {
      case AppFontStyle.ballet:
      case AppFontStyle.greatVibes:
      case AppFontStyle.dancingScript:
      case AppFontStyle.satisfy:
      case AppFontStyle.pacifico:
      case AppFontStyle.bungee:
      case AppFontStyle.limelight:
      case AppFontStyle.permanentMarker:
      case AppFontStyle.anton:
      case AppFontStyle.bebasNeue:
      case AppFontStyle.orbitron:
        return true;
      default:
        return false;
    }
  }

  static double _fontAwareScale(
    double scale,
    AppFontStyle? style,
    AppTextRole role,
  ) {
    if (role == AppTextRole.avatarInitials || role == AppTextRole.navigationLabel) {
      return scale;
    }

    if (_isBalletFont(style)) {
      // Ballet is dramatically more delicate and visually smaller than the
      // other script fonts. It gets its own stronger optical magnification,
      // while the max caps below still prevent layout-breaking overflow.
      final baselineBoost = role == AppTextRole.screenTitle ? 1.42 : 1.58;
      final sliderBoost = role == AppTextRole.screenTitle ? 2.10 : 2.55;
      final lifted = baselineBoost + ((scale - 1.0) * sliderBoost);
      return _safeClamp(
        lifted,
        role == AppTextRole.screenTitle ? 1.22 : 1.34,
        role == AppTextRole.screenTitle ? 2.05 : 2.30,
      );
    }

    if (_isScriptFont(style)) {
      // Script fonts read optically smaller than their numeric fontSize because
      // of thin strokes, ascenders and decorative curves. Give them a real
      // magnifying-glass curve: they are enlarged even at 100%, and the slider
      // has a stronger effect than it has for normal UI fonts.
      final baselineBoost = role == AppTextRole.screenTitle ? 1.18 : 1.24;
      final sliderBoost = role == AppTextRole.screenTitle ? 1.55 : 1.78;
      final lifted = baselineBoost + ((scale - 1.0) * sliderBoost);
      return _safeClamp(
        lifted,
        role == AppTextRole.screenTitle ? 1.05 : 1.10,
        role == AppTextRole.screenTitle ? 1.62 : 1.78,
      );
    }

    if (_isDecorativeLargeFont(style)) {
      final softened = 1.0 + ((scale - 1.0) * 0.92);
      return _safeClamp(softened, 0.86, role == AppTextRole.screenTitle ? 1.20 : 1.26);
    }

    return scale;
  }

  static double _fontAwareMinSize(
    double sourceSize,
    AppFontStyle? style,
    AppTextRole role,
  ) {
    switch (role) {
      case AppTextRole.navigationLabel:
        return 9.0;
      case AppTextRole.avatarInitials:
        return sourceSize;
      case AppTextRole.screenTitle:
        final base = _isBalletFont(style)
            ? sourceSize * 1.22
            : (_isScriptFont(style) ? sourceSize * 0.96 : sourceSize * 0.70);
        final maxMin = _isBalletFont(style) ? sourceSize * 1.38 : sourceSize * 1.08;
        return _safeClamp(base, 18.0, math.max(18.0, maxMin));
      case AppTextRole.normal:
        final base = _isBalletFont(style)
            ? sourceSize * 1.36
            : (_isScriptFont(style) ? sourceSize * 1.02 : sourceSize * 0.70);
        final maxMin = _isBalletFont(style) ? sourceSize * 1.52 : sourceSize * 1.12;
        return _safeClamp(base, 9.5, math.max(9.5, maxMin));
    }
  }

  static double _fontAwareMaxSize(
    double sourceSize,
    AppFontStyle? style,
    AppTextRole role,
  ) {
    switch (role) {
      case AppTextRole.navigationLabel:
        return 18.0;
      case AppTextRole.avatarInitials:
        return sourceSize;
      case AppTextRole.screenTitle:
        final multiplier = _isBalletFont(style)
            ? 2.18
            : (_isScriptFont(style) ? 1.72 : 1.20);
        final hardCap = _isBalletFont(style)
            ? 96.0
            : (_isScriptFont(style)
                ? 78.0
                : (_isDecorativeLargeFont(style) ? 58.0 : 64.0));
        return _safeClamp(sourceSize * multiplier, math.max(22.0, sourceSize), hardCap);
      case AppTextRole.normal:
        final multiplier = _isBalletFont(style)
            ? 2.46
            : (_isScriptFont(style) ? 1.88 : 1.30);
        final hardCap = _isBalletFont(style)
            ? 88.0
            : (_isScriptFont(style)
                ? 72.0
                : (_isDecorativeLargeFont(style) ? 50.0 : 52.0));
        return _safeClamp(sourceSize * multiplier, math.max(11.0, sourceSize), hardCap);
    }
  }

  static double _safeClamp(double value, double lowerLimit, double upperLimit) {
    final lower = math.min(lowerLimit, upperLimit);
    final upper = math.max(lowerLimit, upperLimit);
    return value.clamp(lower, upper).toDouble();
  }

  static TextStyle font(
    AppFontStyle style, {
    required double size,
    required FontWeight weight,
    required Color color,
    AppTextRole role = AppTextRole.normal,
    double? minSize,
    double? maxSize,
    double height = 1.18,
    double letterSpacing = 0,
  }) {
    final safeSize = scaledSizeForFont(
      size,
      style: style,
      role: role,
      minSize: minSize,
      maxSize: maxSize,
    );

    final base = TextStyle(
      fontSize: safeSize,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );

    switch (style) {
      case AppFontStyle.inter:
        return GoogleFonts.inter(textStyle: base);
      case AppFontStyle.poppins:
        return GoogleFonts.poppins(textStyle: base);
      case AppFontStyle.roboto:
        return GoogleFonts.roboto(textStyle: base);
      case AppFontStyle.lato:
        return GoogleFonts.lato(textStyle: base);
      case AppFontStyle.montserrat:
        return GoogleFonts.montserrat(textStyle: base);
      case AppFontStyle.raleway:
        return GoogleFonts.raleway(textStyle: base);
      case AppFontStyle.cardo:
        return GoogleFonts.cardo(textStyle: base);
      case AppFontStyle.varelaRound:
        return GoogleFonts.varelaRound(textStyle: base);
      case AppFontStyle.ballet:
        return GoogleFonts.ballet(textStyle: base);
      case AppFontStyle.limelight:
        return GoogleFonts.limelight(textStyle: base);
      case AppFontStyle.bungee:
        return GoogleFonts.bungee(textStyle: base);
      case AppFontStyle.playfairDisplay:
        return GoogleFonts.playfairDisplay(textStyle: base);
      case AppFontStyle.cormorantGaramond:
        return GoogleFonts.cormorantGaramond(textStyle: base);
      case AppFontStyle.pacifico:
        return GoogleFonts.pacifico(textStyle: base);
      case AppFontStyle.dancingScript:
        return GoogleFonts.dancingScript(textStyle: base);
      case AppFontStyle.greatVibes:
        return GoogleFonts.greatVibes(textStyle: base);
      case AppFontStyle.satisfy:
        return GoogleFonts.satisfy(textStyle: base);
      case AppFontStyle.jetBrainsMono:
        return GoogleFonts.jetBrainsMono(textStyle: base);
      case AppFontStyle.orbitron:
        return GoogleFonts.orbitron(textStyle: base);
      case AppFontStyle.bebasNeue:
        return GoogleFonts.bebasNeue(textStyle: base);
      case AppFontStyle.cinzel:
        return GoogleFonts.cinzel(textStyle: base);
      case AppFontStyle.permanentMarker:
        return GoogleFonts.permanentMarker(textStyle: base);
      case AppFontStyle.oswald:
        return GoogleFonts.oswald(textStyle: base);
      case AppFontStyle.spaceGrotesk:
        return GoogleFonts.spaceGrotesk(textStyle: base);
      case AppFontStyle.anton:
        return GoogleFonts.anton(textStyle: base);
    }
  }

  static Widget safeText(
    String text, {
    required AppFontStyle style,
    required double size,
    required FontWeight weight,
    required Color color,
    AppTextRole role = AppTextRole.normal,
    int maxLines = 1,
    TextAlign? textAlign,
    TextOverflow overflow = TextOverflow.ellipsis,
    double? minSize,
    double? maxSize,
    double height = 1.18,
  }) {
    return Text(
      text,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: maxLines > 1,
      textAlign: textAlign,
      style: font(
        style,
        size: size,
        weight: weight,
        color: color,
        role: role,
        minSize: minSize,
        maxSize: maxSize,
        height: height,
      ),
    );
  }
}
