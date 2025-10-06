import 'package:flutter/material.dart';
import 'package:somnia/opening/opening-screen.dart';
import 'package:somnia/settings/theme.dart';

void main() {
  runApp(const SomniaApp());
}

class SomniaApp extends StatefulWidget {
  const SomniaApp({Key? key}) : super(key: key);

  @override
  State<SomniaApp> createState() => _SomniaAppState();
}

class _SomniaAppState extends State<SomniaApp> {
  bool _isDarkMode = true;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Somnia',
      theme: SomniaTheme.lightTheme(),
      darkTheme: SomniaTheme.darkTheme(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      debugShowCheckedModeBanner: false,
      home: OpeningScreen(
        isDarkMode: _isDarkMode,
        onThemeToggle: _toggleTheme,
      ),
    );
  }
}