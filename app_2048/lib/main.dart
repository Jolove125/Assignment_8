/* Latasha Glover
   COMP 6970-D02: Mobile Applications Development
   Assignment 8: Bonus Assignment
   Summer 2026

   2048 Game App
*/

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/game_provider.dart';
import 'screens/intro_screen.dart';

void main() {
  runApp(
    // Makes game state available throughout the app
    ChangeNotifierProvider(
      create: (context) => GameProvider(),
      child: const Game2048App(),
    ),
  );
}

class Game2048App extends StatelessWidget {
  const Game2048App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: '2048 Bonus Assignment',
      debugShowCheckedModeBanner: false,
      home: IntroScreen(),
    );
  }
}
