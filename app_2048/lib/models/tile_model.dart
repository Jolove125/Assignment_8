/* Latasha Glover
   COMP 6970-D02: Mobile Applications Development
   Assignment 8: Bonus Assignment
   Summer 2026

   2048 Game App
*/

class TileModel {
  final int id;
  int value;
  int row;
  int col;
  bool isDeleted;
  bool isMerged; // Marks tiles that have already merged during the current move.

  TileModel({
    required this.id,
    required this.value,
    required this.row,
    required this.col,
    this.isDeleted = false,
    this.isMerged = false,
  });
}
