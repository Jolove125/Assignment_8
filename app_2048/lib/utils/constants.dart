/* Latasha Glover
   COMP 6970-D02: Mobile Applications Development
   Assignment 8: Bonus Assignment
   Summer 2026

   2048 Game App
*/

import 'package:flutter/material.dart';

enum SwipeDirection { left, right, up, down }

class AppColors {
  static const Color background = Color(0xFFFAF8EF);
  static const Color board = Color(0xFFBBADA0);
  static const Color emptyTile = Color(0xFFCDC1B4);
  static const Color textDark = Color(0xFF776E65);
  static const Color textLight = Colors.white;

  static const Color buttonColor = Color(0xFF8F7A66);

  // Returns the tile color based on its current value
  static Color getTileColor(int value) {
    switch (value) {
      case 0:
        return emptyTile;
      case 2:
        return const Color(0xFFEEE4DA);
      case 4:
        return const Color(0xFFEDE0C8);
      case 8:
        return const Color(0xFFF2B179);
      case 16:
        return const Color(0xFFF59563);
      case 32:
        return const Color(0xFFF67C5F);
      case 64:
        return const Color(0xFFF65E3B);
      case 128:
        return const Color(0xFFEDCF72);
      case 256:
        return const Color(0xFFEDCC61);
      case 512:
        return const Color(0xFFEDC850);
      case 1024:
        return const Color(0xFFEDC53F);
      case 2048:
        return const Color(0xFFEDC22E);
      default:
        return const Color(0xFF3C3A32);
    }
  }
}
