import 'package:flutter/foundation.dart';
import '../models/game_state.dart';

class GameProvider extends ChangeNotifier {
  GameState _gameState = GameState();
  int _xWins = 0;
  int _oWins = 0;

  GameState get gameState => _gameState;
  int get xWins => _xWins;
  int get oWins => _oWins;

  void makeMove(int index) {
    if (_gameState.gameStatus != GameStatus.playing ||
        !_gameState.isCellEmpty(index)) {
      return;
    }

    // Create new board with the move
    List<Player> newBoard = List.from(_gameState.board);
    newBoard[index] = _gameState.currentPlayer;

    // Check for win
    List<int>? winningLine = _checkWin(newBoard, _gameState.currentPlayer);
    GameStatus newStatus = GameStatus.playing;
    Player? winner;

    if (winningLine != null) {
      newStatus = GameStatus.won;
      winner = _gameState.currentPlayer;
      // Update win count
      if (_gameState.currentPlayer == Player.x) {
        _xWins++;
      } else {
        _oWins++;
      }
    } else if (_isBoardFull(newBoard)) {
      newStatus = GameStatus.draw;
    }

    // Update game state
    _gameState = _gameState.copyWith(
      board: newBoard,
      currentPlayer: _gameState.currentPlayer == Player.x ? Player.o : Player.x,
      gameStatus: newStatus,
      winner: winner,
      winningLine: winningLine,
    );

    notifyListeners();
  }

  void restartGame() {
    // Winner of the previous game starts the next game. Default to X on draw/no winner.
    final Player nextStartingPlayer = _gameState.winner ?? Player.x;
    _gameState = GameState(currentPlayer: nextStartingPlayer);
    notifyListeners();
  }

  List<int>? _checkWin(List<Player> board, Player player) {
    for (List<int> combination in GameState.winCombinations) {
      if (combination.every((index) => board[index] == player)) {
        return combination;
      }
    }
    return null;
  }

  bool _isBoardFull(List<Player> board) {
    return !board.contains(Player.none);
  }

  bool isWinningCell(int index) {
    return _gameState.winningLine?.contains(index) ?? false;
  }

  bool isGameOver() {
    return _gameState.gameStatus != GameStatus.playing;
  }

  String getGameStatusMessage() {
    switch (_gameState.gameStatus) {
      case GameStatus.playing:
        return "Player ${_gameState.getCurrentPlayerSymbol()}'s turn";
      case GameStatus.won:
        return "Player ${_gameState.getPlayerSymbol(_gameState.winner!)} wins!";
      case GameStatus.draw:
        return "It's a draw!";
    }
  }
}
