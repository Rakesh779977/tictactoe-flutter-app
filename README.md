# Tic-Tac-Toe Flutter App

A beautiful and interactive Tic-Tac-Toe game built with Flutter using Provider for state management.

## Features

- **Two-player game** on the same device
- **3×3 grid UI** with modern design
- **Real-time status display** showing current player ("X" or "O")
- **Win detection** with visual highlighting of winning combinations
- **Draw detection** when the board is full
- **Restart button** to reset the game
- **Score tracking** that persists across games
- **Smooth animations** and visual feedback
- **Responsive design** that works on both iOS and Android

## Creative Features

- **Animated cell placement** with elastic bounce effect
- **Winning line highlighting** with pulsing animation and glow effect
- **Score board** that tracks wins for each player
- **Modern UI design** with gradients, shadows, and rounded corners
- **Color-coded players** (Blue for X, Red for O)
- **Status messages** with color-coded backgrounds

## Project Structure

```
lib/
├── main.dart              # App entry point with Provider setup
├── models/
│   └── game_state.dart    # Game state model and enums
├── state/
│   └── game_provider.dart # Provider for state management
├── pages/
│   └── game_page.dart     # Main game page UI
└── widgets/
    ├── game_board.dart    # Game board widget
    ├── game_cell.dart     # Individual cell widget with animations
    └── score_tracker.dart # Score tracking widget
```

## State Management

The app uses **Provider** for state management with the following structure:

- `GameState`: Contains board state, current player, game status, and win information
- `GameProvider`: Manages game logic, handles moves, checks for wins, and tracks scores

## Getting Started

1. Ensure you have Flutter installed on your system
2. Clone this repository
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to start the app

## Dependencies

- `flutter`: The Flutter framework (v3.32.8)
- `provider: ^6.1.5`: State management solution
- `cupertino_icons: ^1.0.8`: iOS-style icons

## How to Play

1. The game starts with Player X (Blue)
2. Players take turns tapping empty cells to place their symbol
3. The first player to get three symbols in a row (horizontally, vertically, or diagonally) wins
4. If all cells are filled without a winner, the game is a draw
5. Use the "Restart Game" button to start a new game
6. The score board keeps track of wins for each player

## Technical Details

- **Animations**: Uses `AnimationController` for smooth cell placement and winning line highlighting
- **Responsive Design**: Adapts to different screen sizes with proper constraints
- **Material Design**: Follows Material Design principles with modern UI components
- **Performance**: Efficient state updates using Provider's `notifyListeners()`

## Screenshots

The app features a clean, modern interface with:

- Gradient background
- Card-based layout with shadows
- Animated game cells
- Color-coded status messages
- Persistent score tracking

Enjoy playing Tic-Tac-Toe! 🎮
