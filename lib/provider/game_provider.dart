import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class GameProvider with ChangeNotifier {

  Color lightColor = Color(0xFF442DAB);
  Color darkColor = Color(0xFF1F114E);
  Color singlePlayerLightColor = Color(0xFFDA268A);
  Color singlePlayerDarkColor = Color(0xFFAA31E9);
  Color multiPlayerLightColor = Color(0xFFF85B87);
  Color multiPlayerDarkColor = Color(0xFFF59948);
  Color playerLogoColor = Color(0xFF251653);
  Color gameBackgroundColor = Color(0xFF6247C4);
  Color gameContainerColor = Color(0xFF332167);
  Color playerOutlineColor = Color(0xFF6958B6);
  Color easyModeColor = Color(0xFF332167);
  Color mediumModeColor = Color(0xFFED6637);
  Color hardModeColor = Color(0xFF198AB8);

  int playerOneScore = 0;
  int playerTwoScore = 0;

  List<String> board = List.filled(9, "");
  String currentPlayer = "Player 1";
  String winner = "";

  void handleTap(int index) {
    if (board[index] == "" && winner == "") {
      board[index] = currentPlayer;

      if (checkWinner(currentPlayer)) {
        winner = currentPlayer;
        if (winner == "Player 1"){
          playerOneScore++;
        }else if (winner == "Player 2"){
          playerTwoScore++;
        }
      } else if (!board.contains("")) {
        // 👈 no empty cells left = Draw
        winner = "Draw";
      } else {
        currentPlayer = currentPlayer == "Player 1" ? "Player 2" : "Player 1";
      }
      notifyListeners();
    }
  }

  bool checkWinner(String player) {
    List<List<int>> winningPositions = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];
    int full = 0;

    for (var pos in winningPositions) {
      if (board[pos[0]] == player &&
          board[pos[1]] == player &&
          board[pos[2]] == player) {
        return true;
      }
    }
    return false;
  }


  void resetGame() {
    board = List.filled(9, "");
    currentPlayer = "Player 1";
    winner = "";
    notifyListeners();
  }

  void resetScores(){
    playerTwoScore = 0;
    playerOneScore = 0;
    notifyListeners();
  }

  void botMove() {
    // Only make a move if the game isn't over
    if (winner != "" || board.every((cell) => cell != "")) return;

    // Find all empty cells
    List<int> emptyCells = [];
    for (int i = 0; i < board.length; i++) {
      if (board[i] == "") emptyCells.add(i);
    }

    if (emptyCells.isNotEmpty) {
      // Pick a random empty cell (EASY MODE)
      final randomIndex = emptyCells[Random().nextInt(emptyCells.length)];
      handleTap(randomIndex);
    }
  }


  void botMoveMedium() {
    if (winner != "" || board.every((cell) => cell != "")) return;

    final bot = "Player 2";
    final player = "Player 1";

    // 1️⃣ Try to WIN
    for (int i = 0; i < board.length; i++) {
      if (board[i] == "") {
        board[i] = bot;
        bool canWin = checkWinner(bot);
        board[i] = ""; // restore
        if (canWin) {
          handleTap(i);
          return;
        }
      }
    }

    // 2️⃣ Try to BLOCK
    for (int i = 0; i < board.length; i++) {
      if (board[i] == "") {
        board[i] = player;
        bool blockNeeded = checkWinner(player);
        board[i] = ""; // restore
        if (blockNeeded) {
          handleTap(i);
          return;
        }
      }
    }

    // 3️⃣ Smart priority
    List<int> smartMoves = [];

    if (board[4] == "") smartMoves.add(4);
    for (var i in [0, 2, 6, 8]) {
      if (board[i] == "") smartMoves.add(i);
    }
    for (var i in [1, 3, 5, 7]) {
      if (board[i] == "") smartMoves.add(i);
    }

    // 4️⃣ 20% chance of mistake
    int moveIndex;
    if (Random().nextDouble() < 0.2) {
      List<int> empty = [];
      for (int i = 0; i < board.length; i++) {
        if (board[i] == "") empty.add(i);
      }
      moveIndex = empty[Random().nextInt(empty.length)];
    } else {
      moveIndex = smartMoves.isNotEmpty
          ? smartMoves.first
          : board.indexWhere((cell) => cell == "");
    }

    handleTap(moveIndex);
  }


  /// Call this to let the hard bot play optimally
  void botMoveHard() {
    if (winner != "" || board.every((cell) => cell != "")) return;

    final bot = "Player 2";
    final player = "Player 1";

    // find best move with minimax
    int bestScore = -9999;
    int bestMove = -1;

    for (int i = 0; i < board.length; i++) {
      if (board[i] == "") {
        board[i] = bot; // simulate
        int score = _minimax(board, 0, false);
        board[i] = ""; // restore

        if (score > bestScore) {
          bestScore = score;
          bestMove = i;
        }
      }
    }

    // Fallback to any empty cell (shouldn't be needed)
    if (bestMove == -1) {
      bestMove = board.indexWhere((c) => c == "");
    }

    if (bestMove != -1) {
      handleTap(bestMove);
    }
  }

  /// Minimax recursive algorithm
  /// - boardArg: simulated board (List<String>) where "" is empty
  /// - depth: current recursion depth (used to prefer faster wins)
  /// - isMaximizing: true when bot's turn, false when player's turn
  int _minimax(List<String> boardArg, int depth, bool isMaximizing) {
    final bot = "Player 2";
    final player = "Player 1";

    // Terminal checks
    if (_checkWinnerOnBoard(boardArg, bot)) {
      return 10 - depth; // prefer faster wins
    }
    if (_checkWinnerOnBoard(boardArg, player)) {
      return depth - 10; // prefer slower losses
    }
    if (!boardArg.contains("")) {
      return 0; // draw
    }

    if (isMaximizing) {
      int best = -9999;
      for (int i = 0; i < boardArg.length; i++) {
        if (boardArg[i] == "") {
          boardArg[i] = bot;
          int val = _minimax(boardArg, depth + 1, false);
          boardArg[i] = "";
          best = max(best, val);
        }
      }
      return best;
    } else {
      int best = 9999;
      for (int i = 0; i < boardArg.length; i++) {
        if (boardArg[i] == "") {
          boardArg[i] = player;
          int val = _minimax(boardArg, depth + 1, true);
          boardArg[i] = "";
          best = min(best, val);
        }
      }
      return best;
    }
  }

  /// Helper: check winner on a *given* board (does not read provider.board)
  bool _checkWinnerOnBoard(List<String> b, String playerToCheck) {
    const winPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var p in winPatterns) {
      if (b[p[0]] == playerToCheck &&
          b[p[1]] == playerToCheck &&
          b[p[2]] == playerToCheck) {
        return true;
      }
    }
    return false;
  }


}