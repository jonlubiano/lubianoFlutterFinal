// main.dart

import 'package:flutter/material.dart';
// ❌ GOOGLE_FONTS IMPORT IS REMOVED

// --- RELATIVE IMPORTS ---
// This relies on your files being correctly placed in lib/pages, lib/models, etc.
import 'pages/home_page.dart';
import 'pages/add_task_page.dart';
import 'pages/settings_page.dart';
import 'models/task_model.dart';

void main() {
  runApp(const TaskFlowApp());
}

class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  // Custom Color Palette
  static const Color primaryColor = Color(0xFF1976D2); // A nice blue
  static const Color accentColor = Color(0xFFFFC107); // A touch of yellow
  static const Color backgroundColor =
      Color(0xFFF5F5F5); // Light grey background
  static const Color textColor = Color(0xFF333333); // Dark text

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TaskFlow',
      theme: ThemeData(
        // Theme Setup
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          brightness: Brightness.light,
          primary: primaryColor,
          secondary: accentColor,
        ),
        scaffoldBackgroundColor: backgroundColor,

        // 🟢 FONT FIX: Using the reliable default Material system font
        textTheme: Theme.of(context).textTheme.apply(
              bodyColor: textColor,
              displayColor: textColor,
            ),

        // AppBar Style (Requirement: AppBar)
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
        ),

        // Button Style (Requirement: Buttons)
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          ),
        ),
        useMaterial3: true,
      ),

      // *** ROUTING (Requirement: At least 3 routes) ***
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/add_task': (context) => const AddTaskPage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}
