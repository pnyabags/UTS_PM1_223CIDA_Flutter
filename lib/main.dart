import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData.light();
    return MaterialApp(
      title: 'UTS PEMMOB 2',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        useMaterial3: true,
        colorScheme: base.colorScheme.copyWith(
          primary: const Color(0xFF0B5FFF),
          secondary: const Color(0xFF00BFA6),
        ),
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 1),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
