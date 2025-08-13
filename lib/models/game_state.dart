enum Player { x, o, none }

enum GameStatus { playing, won, draw }

class GameState {
  static const int boardSize = 3;
  static const List<List<int>> winCombinations = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8], // Rows
    [0, 3, 6], [1, 4, 7], [2, 5, 8], // Columns
    [0, 4, 8], [2, 4, 6], // Diagonals
  ];

  List<Player> board;
  Player currentPlayer;
  GameStatus gameStatus;
  Player? winner;
  List<int>? winningLine;

  GameState({
    List<Player>? board,
    this.currentPlayer = Player.x,
    this.gameStatus = GameStatus.playing,
    this.winner,
    this.winningLine,
  }) : board = board ?? List.filled(boardSize * boardSize, Player.none);

  GameState copyWith({
    List<Player>? board,
    Player? currentPlayer,
    GameStatus? gameStatus,
    Player? winner,
    List<int>? winningLine,
  }) {
    return GameState(
      board: board ?? this.board,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      gameStatus: gameStatus ?? this.gameStatus,
      winner: winner ?? this.winner,
      winningLine: winningLine ?? this.winningLine,
    );
  }

  bool isCellEmpty(int index) => board[index] == Player.none;

  bool isBoardFull() => !board.contains(Player.none);

  String getCurrentPlayerSymbol() => currentPlayer == Player.x ? 'X' : 'O';

  String getPlayerSymbol(Player player) {
    switch (player) {
      case Player.x:
        return 'X';
      case Player.o:
        return 'O';
      case Player.none:
        return '';
    }
  }
}


