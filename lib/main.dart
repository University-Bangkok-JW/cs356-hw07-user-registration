import 'package:flutter/material.dart';
import 'landing_screen.dart'; // Import the Landing Screen

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LandingScreen(), // Set LandingScreen as the starting point
      theme: ThemeData(
        fontFamily: 'Sarabun',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), // Matched the purple from the PDF
      ),
    );
  }
}
