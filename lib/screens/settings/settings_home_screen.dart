import 'package:flutter/material.dart';

import '../../core/design/app_scale.dart';
import '../../core/design/app_screen_layout.dart';
import '../../core/design/app_text.dart';
import '../../core/theme/theme_scope.dart';
import '../../models/app_theme.dart';
import '../../shared/widgets/app_gradient_background.dart';
import 'settings_models.dart';

part 'widgets/settings_home_card.dart';
part 'widgets/settings_search_field.dart';

class SettingsHomeScreen extends StatelessWidget {
  final ValueChanged<SettingsPageKey> onPageSelected;
  final VoidCallback? onBack;
  final Future<void> Function() onResetAllLocalData;

  const SettingsHomeScreen({
    super.key,
    required this.onPageSelected,
    required this.onResetAllLocalData,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final s = AppScale.of(context);
    final theme = ThemeScope.of(context);

    final locked = theme.locksDesignCustomization;
    final color = theme.backgroundPhotosEnabled ? Colors.white : theme.textColor;
    final muted = theme.backgroundPhotosEnabled
        ? Colors.white.withValues(alpha: 0.84)
        : theme.mutedTextColor;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppGradientBackground(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              AppScreenLayout.horizontalPadding(context, s),
              34 * s,
              AppScreenLayout.horizontalPadding(context, s),
              140 * s,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: AppScreenLayout.maxContentWidth(context),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SettingsHeader(
                      scale: s,
                      title: 'Settings',
                      color: color,
                      muted: muted,
                      onBack: onBack,
                    ),
                    SizedBox(height: 26 * s),
                    _AppUiModeCard(scale: s),
                    SizedBox(height: 20 * s),
                    _SearchField(scale: s),
                    SizedBox(height: 22 * s),
                    _SettingsTile(
                      scale: s,
                      icon: Icons.notes_rounded,
                      title: 'Profil & App-Begriffe',
                      subtitle:
                          'Passe deinen Namen und Wörter wie Practice und Practices an.',
                      onTap: () => onPageSelected(SettingsPageKey.appTerms),
                    ),
                    SizedBox(height: 12 * s),
                    _SettingsTile(
                      scale: s,
                      icon: Icons.text_fields_rounded,
                      title: 'Schriftgröße',
                      subtitle: 'Regle die Textgröße der gesamten App.',
                      onTap: () => onPageSelected(SettingsPageKey.textSize),
                    ),
                    SizedBox(height: 12 * s),
                    _SettingsTile(
                      scale: s,
                      icon: Icons.palette_outlined,
                      title: 'Themes & Farben',
                      subtitle: locked
                          ? 'Nur im Modus Classic Themes verfügbar.'
                          : 'Wähle Theme-Presets oder erstelle eigene Themes.',
                      locked: locked,
                      onTap: locked
                          ? null
                          : () => onPageSelected(SettingsPageKey.design),
                    ),
                    SizedBox(height: 12 * s),
                    _SettingsTile(
                      scale: s,
                      icon: Icons.auto_awesome_rounded,
                      title: 'Effekte & Hintergrund',
                      subtitle: locked
                          ? 'In diesem UI-Modus fest eingestellt.'
                          : 'Steuere Glassmorphism und Background-Fotos.',
                      locked: locked,
                      onTap: locked
                          ? null
                          : () => onPageSelected(SettingsPageKey.background),
                    ),
                    SizedBox(height: 12 * s),
                    _SettingsTile(
                      scale: s,
                      icon: Icons.title_rounded,
                      title: 'Typografie',
                      subtitle: locked
                          ? 'Fonts sind in diesem UI-Modus gesperrt.'
                          : 'Wähle Fonts, Font-Pairs oder eigene Kombinationen.',
                      locked: locked,
                      onTap: locked
                          ? null
                          : () => onPageSelected(SettingsPageKey.typography),
                    ),

                    SizedBox(height: 24 * s),
                    _DangerZoneCard(
                      scale: s,
                      onResetAllLocalData: onResetAllLocalData,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class _DangerZoneCard extends StatefulWidget {
  final double scale;
  final Future<void> Function() onResetAllLocalData;

  const _DangerZoneCard({
    required this.scale,
    required this.onResetAllLocalData,
  });

  @override
  State<_DangerZoneCard> createState() => _DangerZoneCardState();
}

class _DangerZoneCardState extends State<_DangerZoneCard> {
  bool isResetting = false;

  Future<void> _confirmAndReset() async {
    final theme = ThemeScope.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: !isResetting,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: theme.solidCardColor,
          surfaceTintColor: Colors.transparent,
          title: Text(
            'Alle lokalen Daten zurücksetzen?',
            style: AppText.font(
              theme.headingFontStyle,
              size: 22 * widget.scale,
              weight: FontWeight.w900,
              color: theme.textColor,
            ),
          ),
          content: Text(
            'Dadurch werden lokal gespeicherte Practices, importierte Videos, Favoriten, Kategorien, App-Begriffe, Themes, Fonts und Setup-Daten von diesem Gerät gelöscht. Die Explore-Basisbibliothek wird danach frisch wiederhergestellt.',
            style: AppText.font(
              theme.bodyFontStyle,
              size: 15 * widget.scale,
              weight: FontWeight.w700,
              color: theme.mutedTextColor,
              height: 1.28,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Abbrechen'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFE53935),
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Zurücksetzen'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() => isResetting = true);

    try {
      await widget.onResetAllLocalData();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Alle lokalen Daten wurden zurückgesetzt.'),
        ),
      );
    } finally {
      if (mounted) setState(() => isResetting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
    final theme = ThemeScope.of(context);

    return Container(
      padding: EdgeInsets.all(16 * s),
      decoration: BoxDecoration(
        color: theme.glassEffectsEnabled
            ? Colors.white.withValues(alpha: 0.14)
            : theme.cardColor.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(theme.isNinetiesCaliAesthetic ? 4 * s : 26 * s),
        border: Border.all(
          color: const Color(0xFFE53935).withValues(alpha: 0.52),
          width: theme.isNinetiesCaliAesthetic ? 2 : 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Lokale Daten',
            style: AppText.font(
              theme.headingFontStyle,
              size: 20 * s,
              weight: FontWeight.w900,
              color: theme.glassEffectsEnabled ? Colors.white : theme.textColor,
            ),
          ),
          SizedBox(height: 6 * s),
          Text(
            'Setze die App auf diesem Gerät zurück, ohne Cloud- oder Store-Daten anzufassen.',
            style: AppText.font(
              theme.bodyFontStyle,
              size: 13.5 * s,
              weight: FontWeight.w700,
              height: 1.25,
              color: theme.glassEffectsEnabled
                  ? Colors.white.withValues(alpha: 0.78)
                  : theme.mutedTextColor,
            ),
          ),
          SizedBox(height: 14 * s),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: isResetting ? null : _confirmAndReset,
            child: Opacity(
              opacity: isResetting ? 0.62 : 1,
              child: Container(
                width: double.infinity,
                height: 50 * s,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFE53935),
                  borderRadius: BorderRadius.circular(theme.isNinetiesCaliAesthetic ? 4 * s : 24 * s),
                ),
                child: isResetting
                    ? SizedBox(
                        width: 20 * s,
                        height: 20 * s,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2.4,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        'Alle lokalen Daten zurücksetzen',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.font(
                          theme.bodyFontStyle,
                          size: 14.5 * s,
                          weight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsHeader extends StatelessWidget {
  final double scale;
  final String title;
  final Color color;
  final Color muted;
  final VoidCallback? onBack;

  const _SettingsHeader({
    required this.scale,
    required this.title,
    required this.color,
    required this.muted,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (onBack != null) ...[
              _SettingsBackButton(
                scale: s,
                color: color,
                onTap: onBack!,
              ),
              SizedBox(width: 14 * s),
            ],
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.font(
                  theme.headingFontStyle,
                  size: 40 * s,
                  weight: FontWeight.w900,
                  color: color,
                  role: AppTextRole.screenTitle,
                  maxSize: 54,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8 * s),
        Text(
          'Wähle den UI-Modus und passe nur die Dinge an, die in diesem Modus freigegeben sind.',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppText.font(
            theme.bodyFontStyle,
            size: 15 * s,
            weight: FontWeight.w700,
            color: muted,
            height: 1.25,
          ),
        ),
      ],
    );
  }
}


class _SettingsBackButton extends StatelessWidget {
  final double scale;
  final Color color;
  final VoidCallback onTap;

  const _SettingsBackButton({
    required this.scale,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);

    return Semantics(
      button: true,
      label: 'Zurück',
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Container(
            width: 42 * s,
            height: 42 * s,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.glassEffectsEnabled
                  ? Colors.white.withValues(alpha: 0.10)
                  : theme.solidCardColor.withValues(alpha: 0.12),
              border: Border.all(
                color: theme.glassEffectsEnabled
                    ? Colors.white.withValues(alpha: 0.22)
                    : theme.borderColor.withValues(alpha: 0.36),
              ),
            ),
            child: Icon(
              Icons.arrow_back_rounded,
              color: color,
              size: 28 * s,
            ),
          ),
        ),
      ),
    );
  }
}

class _AppUiModeCard extends StatelessWidget {
  final double scale;

  const _AppUiModeCard({required this.scale});

  @override
  Widget build(BuildContext context) {
    final s = scale;
    final theme = ThemeScope.of(context);
    final isNineties = theme.isNinetiesCaliAesthetic;

    return _ModeSurface(
      scale: s,
      title: 'App Design Mode',
      subtitle: _modeSubtitle(theme),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _UiModeButton(
                  scale: s,
                  label: '90s Cali',
                  selected: theme.visualMode == AppVisualMode.ninetiesCaliAesthetic,
                  onTap: () => theme.updateVisualMode(
                    AppVisualMode.ninetiesCaliAesthetic,
                  ),
                ),
              ),
              SizedBox(width: 10 * s),
              Expanded(
                child: _UiModeButton(
                  scale: s,
                  label: 'Polished Pink Shōjo',
                  selected: theme.visualMode == AppVisualMode.polishedPinkShojo,
                  onTap: () => theme.updateVisualMode(
                    AppVisualMode.polishedPinkShojo,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10 * s),
          _UiModeButton(
            scale: s,
            label: 'Classic Themes',
            selected: theme.isClassicThemeMode,
            fullWidth: true,
            onTap: () => theme.updateVisualMode(AppVisualMode.classicThemes),
          ),
          if (isNineties) ...[
            SizedBox(height: 10 * s),
            _LockedHint(
              scale: s,
              text:
                  '90s Cali sperrt Theme, Fonts, Light/Dark, Background und Card-Design.',
            ),
          ] else if (theme.isPolishedPinkShojo) ...[
            SizedBox(height: 10 * s),
            _LockedHint(
              scale: s,
              text:
                  'Polished Pink Shōjo sperrt Theme, Fonts, Light/Dark, Background und Glass-Card-Design.',
            ),
          ] else ...[
            SizedBox(height: 10 * s),
            _LockedHint(
              scale: s,
              text:
                  'Classic Themes gibt Themes, Typografie, Light/Dark, Backgrounds und Glassmorphism frei.',
            ),
          ],
        ],
      ),
    );
  }

  String _modeSubtitle(theme) {
    if (theme.isNinetiesCaliAesthetic) {
      return '90s Cali ist aktiv. Alle Design-Microfunktionen sind gesperrt, aber nicht gelöscht.';
    }
    if (theme.isPolishedPinkShojo) {
      return 'Polished Pink Shōjo ist aktiv. Liquid Pink, Glassmorphism und die passende Typografie sind fest gesetzt.';
    }
    return 'Classic Themes ist aktiv. Alle Theme-, Farb-, Font-, Glass- und Background-Einstellungen sind verfügbar.';
  }
}

