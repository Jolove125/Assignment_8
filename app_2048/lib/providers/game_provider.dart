/* Latasha Glover
   COMP 6970-D02: Mobile Applications Development
   Assignment 8: Bonus Assignment
   Summer 2026

   2048 Game App
*/

import 'package:flutter/material.dart';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/tile_model.dart';
import '../utils/constants.dart';

class GameProvider extends ChangeNotifier {
  List<TileModel> tiles = [];
  int score = 0;
  int bestScore = 0;
  int scoreDelta = 0;
  bool isGameOver = false;

  int _nextId = 0;
  final Random _random = Random();

  bool _isAnimating = false; // Prevents overlapping moves during animations

  GameProvider() {
    _loadBestScore();
    startNewGame();
  }
  Future<void> _loadBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    bestScore = prefs.getInt('bestScore') ?? 0;
    notifyListeners();
  }

  void startNewGame() {
    tiles.clear();
    score = 0;
    scoreDelta = 0;
    isGameOver = false;
    _isAnimating = false;
    _addRandomTile();
    _addRandomTile();
    notifyListeners();
  }

  void _addRandomTile() {
    List<Point<int>> emptySpots = [];
    for (int r = 0; r < 4; r++) {
      for (int c = 0; c < 4; c++) {
        if (!tiles.any((t) => t.row == r && t.col == c && !t.isDeleted)) {
          emptySpots.add(Point(r, c));
        }
      }
    }
    if (emptySpots.isNotEmpty) {
      Point<int> spot = emptySpots[_random.nextInt(emptySpots.length)];
      tiles.add(
        TileModel(
          id: _nextId++,
          value: _random.nextInt(10) < 9 ? 2 : 4,
          row: spot.x,
          col: spot.y,
        ),
      );
    }
  }

  Future<void> move(SwipeDirection direction) async {
    if (isGameOver || _isAnimating) return;

    bool changed = false;
    _isAnimating = true;
    scoreDelta = 0;

    for (var t in tiles) {
      // Reset merge state before processing the next swipe
      t.isMerged = false;
    }

    switch (direction) {
      case SwipeDirection.left:
        changed = _slideLeft();
        break;
      case SwipeDirection.right:
        changed = _slideRight();
        break;
      case SwipeDirection.up:
        changed = _slideUp();
        break;
      case SwipeDirection.down:
        changed = _slideDown();
        break;
    }

    if (changed) {
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 150));

      // Remove merged tile, then update the surviving tile values
      tiles.removeWhere((t) => t.isDeleted);
      for (var t in tiles) {
        if (t.isMerged) {
          t.value *= 2;
          t.isMerged = false;
        }
      }
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 300));

      // Spawn a new tile only after the merge animation finishes
      _addRandomTile();
      _checkGameOver();
      notifyListeners();
    }

    _isAnimating = false;
  }

  bool _slideLeft() {
    bool changed = false;
    for (int r = 0; r < 4; r++) {
      var rowTiles = tiles.where((t) => t.row == r && !t.isDeleted).toList()
        ..sort((a, b) => a.col.compareTo(b.col));
      int targetCol = 0;
      TileModel? lastTile;

      for (var tile in rowTiles) {
        // Merge matching tiles once per left move
        if (lastTile != null &&
            lastTile.value == tile.value &&
            !lastTile.isMerged) {
          tile.col = lastTile.col;
          tile.isDeleted = true;

          lastTile.isMerged = true;
          _updateScore(lastTile.value * 2);
          changed = true;
          lastTile = null;
        } else {
          if (tile.col != targetCol) {
            tile.col = targetCol;
            changed = true;
          }
          lastTile = tile;
          targetCol++;
        }
      }
    }
    return changed;
  }

  bool _slideRight() {
    bool changed = false;
    for (int r = 0; r < 4; r++) {
      var rowTiles = tiles.where((t) => t.row == r && !t.isDeleted).toList()
        ..sort((a, b) => b.col.compareTo(a.col));
      int targetCol = 3;
      TileModel? lastTile;

      for (var tile in rowTiles) {
        // Merge matching tiles once per right move
        if (lastTile != null &&
            lastTile.value == tile.value &&
            !lastTile.isMerged) {
          tile.col = lastTile.col;
          tile.isDeleted = true;
          lastTile.isMerged = true;
          _updateScore(lastTile.value * 2);
          changed = true;
          lastTile = null;
        } else {
          if (tile.col != targetCol) {
            tile.col = targetCol;
            changed = true;
          }
          lastTile = tile;
          targetCol--;
        }
      }
    }
    return changed;
  }

  bool _slideUp() {
    bool changed = false;
    for (int c = 0; c < 4; c++) {
      var colTiles = tiles.where((t) => t.col == c && !t.isDeleted).toList()
        ..sort((a, b) => a.row.compareTo(b.row));
      int targetRow = 0;
      TileModel? lastTile;

      for (var tile in colTiles) {
        // Merge matching tiles once per up move
        if (lastTile != null &&
            lastTile.value == tile.value &&
            !lastTile.isMerged) {
          tile.row = lastTile.row;
          tile.isDeleted = true;
          lastTile.isMerged = true;
          _updateScore(lastTile.value * 2);
          changed = true;
          lastTile = null;
        } else {
          if (tile.row != targetRow) {
            tile.row = targetRow;
            changed = true;
          }
          lastTile = tile;
          targetRow++;
        }
      }
    }
    return changed;
  }

  bool _slideDown() {
    bool changed = false;
    for (int c = 0; c < 4; c++) {
      var colTiles = tiles.where((t) => t.col == c && !t.isDeleted).toList()
        ..sort((a, b) => b.row.compareTo(a.row));
      int targetRow = 3;
      TileModel? lastTile;

      for (var tile in colTiles) {
        // Merge matching tiles once per down move
        if (lastTile != null &&
            lastTile.value == tile.value &&
            !lastTile.isMerged) {
          tile.row = lastTile.row;
          tile.isDeleted = true;
          lastTile.isMerged = true;
          _updateScore(lastTile.value * 2);
          changed = true;
          lastTile = null;
        } else {
          if (tile.row != targetRow) {
            tile.row = targetRow;
            changed = true;
          }
          lastTile = tile;
          targetRow--;
        }
      }
    }
    return changed;
  }

  void _updateScore(int points) {
    score += points;
    scoreDelta += points;
    if (score > bestScore) {
      bestScore = score;
      _saveBestScore();
    }
  }

  Future<void> _saveBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('bestScore', bestScore);
  }

  // The game continues if there are empty spaces or possible merges
  void _checkGameOver() {
    if (tiles.where((t) => !t.isDeleted).length < 16) return;

    for (int r = 0; r < 4; r++) {
      for (int c = 0; c < 4; c++) {
        TileModel? current = _getTile(r, c);
        TileModel? right = _getTile(r, c + 1);
        TileModel? down = _getTile(r + 1, c);

        if (current != null) {
          if (right != null && current.value == right.value) return;
          if (down != null && current.value == down.value) return;
        }
      }
    }
    isGameOver = true;
  }

  // Returns the active tile at the given position, if one exists
  TileModel? _getTile(int row, int col) {
    var matches = tiles.where(
      (t) => t.row == row && t.col == col && !t.isDeleted,
    );
    return matches.isNotEmpty ? matches.first : null;
  }
}
