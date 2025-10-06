// utils/dream_scaffold.dart
import 'package:flutter/material.dart';
import 'package:somnia/settings/background.dart';

class DreamScaffold extends StatelessWidget {
  final Widget child;
  final bool? forceDarkMode;
  final bool showBackgroundElements;
  final String? backgroundVariant;
  final bool showAppBar;
  final PreferredSizeWidget? appBar; // ✅ FIXED TYPE HERE
  final Color? backgroundColor;

  const DreamScaffold({
    Key? key,
    required this.child,
    this.forceDarkMode,
    this.showBackgroundElements = true,
    this.backgroundVariant,
    this.showAppBar = true,
    this.appBar,
    this.backgroundColor = Colors.transparent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedDreamBackground(
      forceDarkMode: forceDarkMode,
      showBackgroundElements: showBackgroundElements,
      backgroundVariant: backgroundVariant,
      child: Scaffold(
        backgroundColor: backgroundColor, // Usually transparent
        body: child,
      ),
    );
  }

  PreferredSizeWidget _buildDefaultAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(
        'Somnia',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
