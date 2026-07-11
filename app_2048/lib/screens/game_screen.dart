/* Latasha Glover
   COMP 6970-D02: Mobile Applications Development
   Assignment 8: Bonus Assignment
   Summer 2026

   2048 Game App
*/

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../utils/constants.dart';
import '../widgets/tile_widget.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  double _dragDistanceX = 0;
  double _dragDistanceY = 0;

  void _handlePanUpdate(DragUpdateDetails details) {
    _dragDistanceX += details.delta.dx;
    _dragDistanceY += details.delta.dy;
  }

  void _handlePanEnd(BuildContext context, DragEndDetails details) {
    final provider = context.read<GameProvider>();
    if (provider.isGameOver) return;

    // Ignore very short drags to prevent accidental swipes
    if (_dragDistanceX.abs() < 30 && _dragDistanceY.abs() < 30) {
      _dragDistanceX = 0;
      _dragDistanceY = 0;
      return;
    }

    // Use the dominant drag direction as the swipe
    if (_dragDistanceX.abs() > _dragDistanceY.abs()) {
      provider.move(
        _dragDistanceX > 0 ? SwipeDirection.right : SwipeDirection.left,
      );
    } else {
      provider.move(
        _dragDistanceY > 0 ? SwipeDirection.down : SwipeDirection.up,
      );
    }

    _dragDistanceX = 0;
    _dragDistanceY = 0;
  }

  Widget _buildScoreBox(String label, int value, {int delta = 0}) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.board,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Column(
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFEEE4DA),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '$value',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),

        // Animate newly earned points above the score box
        if (delta > 0)
          TweenAnimationBuilder<double>(
            key: ValueKey(value),
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(milliseconds: 700),
            builder: (context, animValue, child) {
              return Positioned(
                bottom: 30 + (animValue * 50),
                child: Opacity(
                  opacity: 1.0 - animValue,
                  child: Text(
                    '+$delta',
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GameProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _buildScoreBox(
                        'SCORE',
                        provider.score,
                        delta: provider.scoreDelta,
                      ),
                      const SizedBox(width: 10),
                      _buildScoreBox('BEST', provider.bestScore),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '2048',
                      style: TextStyle(
                        fontSize: 52,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textDark,
                        height: 1.0,
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 10.0,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.textDark,
                          fontFamily: 'Roboto',
                        ),
                        children: [
                          TextSpan(
                            text: 'Swipe and merge the tiles to reach 2048!!!',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                GestureDetector(
                  onPanUpdate: _handlePanUpdate,
                  onPanEnd: (details) => _handlePanEnd(context, details),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.board,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    // Calculate tile size based on the available board width
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        double spacing = 10.0;
                        double tileSize =
                            (constraints.maxWidth - (spacing * 3)) / 4;

                        return SizedBox(
                          width: constraints.maxWidth,
                          height: constraints.maxWidth,
                          child: Stack(
                            children: [
                              for (int r = 0; r < 4; r++)
                                for (int c = 0; c < 4; c++)
                                  Positioned(
                                    left: c * (tileSize + spacing),
                                    top: r * (tileSize + spacing),
                                    width: tileSize,
                                    height: tileSize,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.emptyTile,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  ),

                              for (var tile in provider.tiles)
                                // Smoothly animate tiles to their new positions after each move
                                AnimatedPositioned(
                                  key: ValueKey(tile.id),
                                  duration: const Duration(milliseconds: 150),
                                  curve: Curves.easeInOut,
                                  left: tile.col * (tileSize + spacing),
                                  top: tile.row * (tileSize + spacing),
                                  width: tileSize,
                                  height: tileSize,
                                  child: TileWidget(value: tile.value),
                                ),

                              // Display an overlay when no more moves are available
                              if (provider.isGameOver)
                                Positioned.fill(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFFEEE4DA,
                                      ).withValues(alpha: 0.7),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Center(
                                      child: Text(
                                        'Game Over!',
                                        style: TextStyle(
                                          fontSize: 48,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.textDark,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  onPressed: () => context.read<GameProvider>().startNewGame(),
                  child: const Text(
                    'New Game',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
