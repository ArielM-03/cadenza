import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CadenzaApp());
}

class CadenzaApp extends StatelessWidget {
  const CadenzaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadenza',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF1A1714),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFFC4737A),
          secondary: const Color(0xFF8B3A42),
          surface: const Color(0xFF242020),
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontFamily: 'PlayfairDisplay',
            color: Color(0xFFF0EAE4),
            fontSize: 48,
            fontWeight: FontWeight.bold,
          ),
          bodyMedium: TextStyle(
            fontFamily: 'Inter',
            color: Color(0xFF9E8E8A),
            fontSize: 16,
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}