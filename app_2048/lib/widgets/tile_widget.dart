/* Latasha Glover
   COMP 6970-D02: Mobile Applications Development
   Assignment 8: Bonus Assignment
   Summer 2026

   2048 Game App
*/

import 'package:flutter/material.dart';
import '../utils/constants.dart';

class TileWidget extends StatelessWidget {
  final int value;

  const TileWidget({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: AppColors.getTileColor(value),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          value == 0 ? '' : '$value',
          style: TextStyle(
             // Smaller font keeps larger tile values from overflowing
            fontSize: value > 512 ? 24 : 32,
            fontWeight: FontWeight.bold,
            color: value < 8 ? AppColors.textDark : AppColors.textLight,
          ),
        ),
      ),
    );
  }
}
