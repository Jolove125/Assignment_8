/* Latasha Glover
   COMP 6970-D02: Mobile Applications Development
   Assignment 8: Bonus Assignment
   Summer 2026

   2048 Game App
*/

import 'package:flutter/material.dart';
import 'game_screen.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background_2048.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            children: [
              const Spacer(),
              Image.asset(
                'assets/images/title_2048.png',
                width: 275,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 8),

              const Text(
                'The Mobile Game',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,

                  shadows: [
                    Shadow(offset: Offset(-1.5, -1.5), color: Colors.black),
                    Shadow(offset: Offset(1.5, -1.5), color: Colors.black),
                    Shadow(offset: Offset(1.5, 1.5), color: Colors.black),
                    Shadow(offset: Offset(-1.5, 1.5), color: Colors.black),
                  ],
                ),
              ),

              const Spacer(),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 229, 140, 57),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 12,
                  shadowColor: Colors.black87,
                ),
                onPressed: () {
                  // Replace the intro screen so users can't navigate back to it
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const GameScreen()),
                  );
                },
                child: const Text(
                  'Start Game',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 200),
            ],
          ),
        ),
      ),
    );
  }
}
