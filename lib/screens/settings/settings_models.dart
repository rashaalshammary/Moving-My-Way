import 'package:flutter/material.dart';

enum SettingsPageKey {
  appTerms,
  design,
  background,
  textSize,
  typography,
}

enum SettingsDesignTab {
  templates,
  custom,
}

enum SettingsDesignMode {
  automatic,
  light,
  dark,
}

class SettingsHomeItem {
  final SettingsPageKey key;
  final String title;
  final String description;
  final IconData icon;

  const SettingsHomeItem({
    required this.key,
    required this.title,
    required this.description,
    required this.icon,
  });
}

const List<SettingsHomeItem> settingsHomeItems = [
  SettingsHomeItem(
    key: SettingsPageKey.appTerms,
    title: 'Profil & App-Begriffe',
    description: 'Passe deinen Namen und Wörter wie Practice und Practices an.',
    icon: Icons.edit_note_rounded,
  ),
  SettingsHomeItem(
    key: SettingsPageKey.design,
    title: 'Themes & Farben',
    description: 'Wähle Theme-Presets oder erstelle eigene Themes.',
    icon: Icons.palette_outlined,
  ),
  SettingsHomeItem(
    key: SettingsPageKey.background,
    title: 'Effekte & Hintergrund',
    description: 'Steuere Glassmorphism und Background-Fotos.',
    icon: Icons.auto_awesome_rounded,
  ),
  SettingsHomeItem(
    key: SettingsPageKey.textSize,
    title: 'Schriftgröße',
    description: 'Regle die Textgröße der gesamten App.',
    icon: Icons.format_size_rounded,
  ),
  SettingsHomeItem(
    key: SettingsPageKey.typography,
    title: 'Typografie',
    description: 'Wähle Fonts, Font-Pairs oder eigene Kombinationen.',
    icon: Icons.text_fields_rounded,
  ),
];