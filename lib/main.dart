import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/age_selection.dart';
import 'screens/difficulty_selection.dart';
import 'screens/quiz_screen.dart';

void main() {
  runApp(const KidsMathApp());
}

class KidsMathApp extends StatelessWidget {
  const KidsMathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Math Explorers',
      theme: ThemeData(
        primarySwatch: Colors.lightBlue,
        fontFamily: 'ComicNeue',
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          bodyLarge: TextStyle(
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.yellow,
            foregroundColor: Colors.black87,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.green[50],
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: const HomeScreen(),
      routes: {
        '/age': (context) => const AgeSelectionScreen(),
        '/difficulty': (context) => const DifficultySelectionScreen(ageGroup: ''),
        '/quiz': (context) => const QuizScreen(ageGroup: '', difficulty: ''),
      },
    );
  }
}