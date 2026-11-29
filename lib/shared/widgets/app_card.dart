import 'package:flutter/material.dart';

import '../../core/theme/theme_scope.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);

    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: theme.solidCardColor,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: theme.borderColor),
      ),
      child: child,
    );
  }
}
