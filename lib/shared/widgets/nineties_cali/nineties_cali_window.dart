import 'package:flutter/material.dart';

import '../../../core/visual_modes/nineties_cali_tokens.dart';

/// Retro OS-style window for intentionally large sections.
///
/// Important: this widget is now constraint-aware. It never assumes that the
/// parent has enough height for a titlebar + body. If a parent gives it a small
/// or tight height, it automatically hides the chrome and clips/scrolls the body
/// instead of throwing RenderFlex overflow errors.

class NinetiesCaliChromeScope extends InheritedWidget {
  final bool suppressNestedTitleBars;

  const NinetiesCaliChromeScope({
    super.key,
    required this.suppressNestedTitleBars,
    required super.child,
  });

  static bool suppressNestedChrome(BuildContext context) {
    return context
            .dependOnInheritedWidgetOfExactType<NinetiesCaliChromeScope>()
            ?.suppressNestedTitleBars ??
        false;
  }

  @override
  bool updateShouldNotify(covariant NinetiesCaliChromeScope oldWidget) {
    return oldWidget.suppressNestedTitleBars != suppressNestedTitleBars;
  }
}

class NinetiesCaliWindow extends StatelessWidget {
  final Widget child;
  final String? title;
  final IconData? icon;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color titleColor;
  final Color bodyColor;
  final VoidCallback? onClose;

  const NinetiesCaliWindow({
    super.key,
    required this.child,
    this.title,
    this.icon,
    this.padding = const EdgeInsets.all(18),
    this.onTap,
    this.titleColor = NinetiesCaliTokens.windowPink,
    this.bodyColor = NinetiesCaliTokens.cream,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final content = LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        final maxHeight = constraints.maxHeight;
        final boundedHeight = maxHeight.isFinite;

        // The app uses GlassCard/NinetiesCaliWindow in many places: tiny icon
        // buttons, category tiles, short horizontal cards and full sections.
        // Full window chrome only belongs on genuinely large areas.
        final canShowChrome = title != null &&
            maxWidth.isFinite &&
            maxWidth >= 180 &&
            (!boundedHeight || maxHeight >= 150);

        return _RetroSurface(
          bodyColor: bodyColor,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(NinetiesCaliTokens.radius - 1),
            child: Column(
              mainAxisSize: boundedHeight ? MainAxisSize.max : MainAxisSize.min,
              children: [
                if (canShowChrome)
                  _WindowTitleBar(
                    title: title!,
                    icon: icon,
                    color: titleColor,
                    compact: maxWidth < 260,
                    onClose: onClose,
                  ),
                Flexible(
                  fit: boundedHeight ? FlexFit.tight : FlexFit.loose,
                  child: _SafeRetroBody(
                    padding: _adaptivePadding(
                      context: context,
                      padding: padding,
                      maxWidth: maxWidth,
                      maxHeight: maxHeight,
                      chromeVisible: canShowChrome,
                    ),
                    child: NinetiesCaliChromeScope(
                      suppressNestedTitleBars: true,
                      child: child,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: content,
      ),
    );
  }
}

/// Chrome-free retro panel for common app cards.
///
/// This is the correct replacement for GlassCard in 90s Cali mode. Full OS
/// windows are too heavy for small reusable cards and cause layout pressure.
class NinetiesCaliPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color bodyColor;

  const NinetiesCaliPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.onTap,
    this.bodyColor = NinetiesCaliTokens.cream,
  });

  @override
  Widget build(BuildContext context) {
    final content = LayoutBuilder(
      builder: (context, constraints) {
        return _RetroSurface(
          bodyColor: bodyColor,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(NinetiesCaliTokens.radius - 1),
            child: _SafeRetroBody(
              padding: _adaptivePadding(
                context: context,
                padding: padding,
                maxWidth: constraints.maxWidth,
                maxHeight: constraints.maxHeight,
                chromeVisible: false,
              ),
              child: child,
            ),
          ),
        );
      },
    );

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: content,
      ),
    );
  }
}

class _RetroSurface extends StatelessWidget {
  final Widget child;
  final Color bodyColor;

  const _RetroSurface({
    required this.child,
    required this.bodyColor,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: bodyColor.withValues(alpha: 0.94),
        border: Border.all(
          color: NinetiesCaliTokens.line,
          width: NinetiesCaliTokens.pixelBorder,
        ),
        borderRadius: BorderRadius.circular(NinetiesCaliTokens.radius),
        boxShadow: [NinetiesCaliTokens.crispShadow],
      ),
      child: child,
    );
  }
}

class _SafeRetroBody extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const _SafeRetroBody({
    required this.child,
    required this.padding,
  });

  @override
  Widget build(BuildContext context) {
    // SingleChildScrollView prevents Column overflow in tight parent boxes.
    // NeverScrollableScrollPhysics keeps the card feeling like a clipped panel
    // rather than an accidental nested scroll area.
    return ClipRect(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: padding,
        child: child,
      ),
    );
  }
}

EdgeInsetsGeometry _adaptivePadding({
  required BuildContext context,
  required EdgeInsetsGeometry padding,
  required double maxWidth,
  required double maxHeight,
  required bool chromeVisible,
}) {
  final resolved = padding.resolve(Directionality.of(context));

  if ((maxWidth.isFinite && maxWidth < 70) ||
      (maxHeight.isFinite && maxHeight < 70)) {
    return const EdgeInsets.all(4);
  }

  if ((maxWidth.isFinite && maxWidth < 130) ||
      (maxHeight.isFinite && maxHeight < 120)) {
    return const EdgeInsets.all(8);
  }

  if (chromeVisible) return resolved;

  return resolved;
}

class _WindowTitleBar extends StatelessWidget {
  final String title;
  final IconData? icon;
  final Color color;
  final bool compact;
  final VoidCallback? onClose;

  const _WindowTitleBar({
    required this.title,
    required this.icon,
    required this.color,
    required this.compact,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: compact ? 28 : 34,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          border: const Border(
            bottom: BorderSide(
              color: NinetiesCaliTokens.line,
              width: NinetiesCaliTokens.pixelBorder,
            ),
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: compact ? 6 : 10),
            Icon(
              icon ?? Icons.favorite,
              size: compact ? 13 : 16,
              color: NinetiesCaliTokens.hotPink,
            ),
            SizedBox(width: compact ? 5 : 8),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
                style: NinetiesCaliTokens.pixel(size: compact ? 8 : 10),
              ),
            ),
            if (!compact) ...[
              const _WindowControl(icon: Icons.minimize),
              const SizedBox(width: 5),
              const _WindowControl(icon: Icons.crop_square),
              const SizedBox(width: 5),
              _WindowControl(icon: Icons.close, onTap: onClose),
              const SizedBox(width: 8),
            ] else
              const SizedBox(width: 6),
          ],
        ),
      ),
    );
  }
}

class _WindowControl extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _WindowControl({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    final button = Container(
      width: 20,
      height: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: NinetiesCaliTokens.cream,
        border: Border.all(color: NinetiesCaliTokens.line, width: 1.2),
      ),
      child: Icon(icon, size: 12, color: NinetiesCaliTokens.line),
    );

    if (onTap == null) return button;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: button,
    );
  }
}

class NinetiesCaliButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool filled;

  const NinetiesCaliButton({
    super.key,
    required this.label,
    this.onTap,
    this.icon,
    this.filled = true,
  });

  @override
  Widget build(BuildContext context) {
    final bg = filled ? NinetiesCaliTokens.bubblePink : NinetiesCaliTokens.cream;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 46),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: NinetiesCaliTokens.line, width: 1.4),
          boxShadow: [NinetiesCaliTokens.crispShadow],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18, color: NinetiesCaliTokens.hotPink),
              const SizedBox(width: 10),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
                style: NinetiesCaliTokens.pixel(size: 10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
