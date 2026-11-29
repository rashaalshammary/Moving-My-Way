import 'package:flutter/widgets.dart';
import 'package:movingmyway/services/theme_service.dart';


class ThemeScope extends InheritedWidget {
  final ThemeService service;

  const ThemeScope({
    super.key,
    required this.service,
    required super.child,
  });

  static ThemeService of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<ThemeScope>();

    assert(scope != null, 'ThemeScope was not found in the widget tree.');

    return scope!.service;
  }

  @override
  bool updateShouldNotify(ThemeScope oldWidget) {
    return true;
  }
}