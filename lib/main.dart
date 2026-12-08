import 'package:flutter/material.dart';
import 'screens/about_screen.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const GenTrackApp());
}

// Stateful: it remembers whether the app is in light or dark mode.
class GenTrackApp extends StatefulWidget {
  const GenTrackApp({super.key});

  @override
  State<GenTrackApp> createState() => _GenTrackAppState();
}

class _GenTrackAppState extends State<GenTrackApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GenTrack',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: HomeScreen(
        isDark: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
      routes: {
        '/about': (context) => const AboutScreen(),
      },
    );
  }
}
