import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/main_navigation_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: SzeMenetApp()));
}

class SzeMenetApp extends StatelessWidget {
  const SzeMenetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SzeMenet',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const MainNavigationScreen(),
      // Hibás navigáció kezelése (onUnknownRoute / onGenerateRoute)
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Hiba')),
            body: const Center(child: Text('Az oldal nem található!')),
          ),
        );
      },
    );
  }
}
