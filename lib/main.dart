import 'package:flutter/material.dart';
import 'login.dart';
import 'dashboard.dart';
import 'lesson.dart';
import 'specimen.dart';
import 'projection.dart';

// --- NOTIFIER GLOBAL (Le cerveau du thème) ---
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const VisualTeachingApp());
}

class VisualTeachingApp extends StatelessWidget {
  const VisualTeachingApp({super.key});

  @override
  Widget build(BuildContext context) {
    // AJOUT : On enveloppe tout dans ce builder pour écouter le changement de thème
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          title: 'Enseignement Visuel',
          debugShowCheckedModeBanner: false,
          
          // --- GESTION DU MODE ---
          themeMode: currentMode, 

          // --- THÈME CLAIR ---
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF006677),
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: const Color(0xFFF1F5F9), // Fond clair réaliste
          ),

          // --- THÈME SOMBRE (AJOUTÉ) ---
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF006677),
              brightness: Brightness.dark,
            ),
            scaffoldBackgroundColor: const Color(0xFF0F172A), // Bleu nuit réaliste
            cardColor: const Color(0xFF1E293B),
          ),

          home: const LoginPage(),

          routes: {
            '/login': (context) => const LoginPage(),
            '/dashboard': (context) => const DashboardPage(),
          },
        );
      },
    );
  }
}