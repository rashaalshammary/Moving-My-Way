import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/theme/theme_scope.dart';
import 'nineties_cali/nineties_cali_window.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double scale;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final Color? color;
  final Color? borderColor;
  final VoidCallback? onTap;
  final double blur;
  final double? width;
  final double? height;
  final bool? ninetiesCaliShowTitleBar;
  final String? ninetiesCaliTitle;
  final VoidCallback? ninetiesCaliOnClose;

  const GlassCard({
    super.key,
    required this.child,
    required this.scale,
    this.padding,
    this.radius = 28,
    this.color,
    this.borderColor,
    this.onTap,
    this.blur = 18,
    this.width,
    this.height,
    this.ninetiesCaliShowTitleBar,
    this.ninetiesCaliTitle,
    this.ninetiesCaliOnClose,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final s = scale;

    // 90s Cali professional chrome rule:
    // - Regular cards on normal screens get title bars again.
    // - Search bars / intentionally compact controls can opt out.
    // - Cards nested inside a section window automatically become chrome-free
    //   panels so section title bars do not duplicate on every object.
    if (theme.isNinetiesCaliAesthetic) {
      final nestedInsideWindow = NinetiesCaliChromeScope.suppressNestedChrome(context);
      final showTitleBar = (ninetiesCaliShowTitleBar ?? true) && !nestedInsideWindow;

      Widget card = showTitleBar
          ? NinetiesCaliWindow(
              title: ninetiesCaliTitle ?? 'Settings for',
              icon: Icons.favorite_rounded,
              padding: padding ?? EdgeInsets.all(18 * s),
              onTap: onTap,
              onClose: ninetiesCaliOnClose,
              child: child,
            )
          : NinetiesCaliPanel(
              padding: padding ?? EdgeInsets.all(18 * s),
              onTap: onTap,
              child: child,
            );

      if (width != null || height != null) {
        card = SizedBox(width: width, height: height, child: card);
      }

      return card;
    }

    final borderRadius = BorderRadius.circular(radius * s);
    final useGlass = theme.glassEffectsEnabled;

    final content = DecoratedBox(
      decoration: BoxDecoration(
        color: useGlass
            ? (color ?? Colors.white.withValues(alpha: 0.22))
            : theme.solidCardColor,
        borderRadius: borderRadius,
        border: Border.all(
          color: useGlass
              ? (borderColor ?? Colors.white.withValues(alpha: 0.35))
              : theme.borderColor,
          width: 1.1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: useGlass ? 0.10 : 0.06),
            blurRadius: useGlass ? 26 * s : 18 * s,
            spreadRadius: useGlass ? -10 * s : -9 * s,
            offset: Offset(0, useGlass ? 12 * s : 9 * s),
          ),
        ],
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.all(18 * s),
        child: child,
      ),
    );

    Widget surface = ClipRRect(
      borderRadius: borderRadius,
      child: useGlass
          ? BackdropFilter(
              filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
              child: content,
            )
          : content,
    );

    if (width != null || height != null) {
      surface = SizedBox(width: width, height: height, child: surface);
    }

    if (onTap == null) return surface;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onTap,
        child: surface,
      ),
    );
  }
}
