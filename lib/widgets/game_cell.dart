import 'package:flutter/material.dart';
import '../models/game_state.dart';

class GameCell extends StatefulWidget {
  final int index;
  final Player player;
  final bool isWinningCell;
  final VoidCallback onTap;

  const GameCell({
    super.key,
    required this.index,
    required this.player,
    required this.isWinningCell,
    required this.onTap,
  });

  @override
  State<GameCell> createState() => _GameCellState();
}

class _GameCellState extends State<GameCell>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
  }

  @override
  void didUpdateWidget(GameCell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.player != oldWidget.player && widget.player != Player.none) {
      _animationController.forward();
    }
    if (widget.isWinningCell && !oldWidget.isWinningCell) {
      _animationController.repeat(reverse: true);
    } else if (!widget.isWinningCell && oldWidget.isWinningCell) {
      _animationController.stop();
      _animationController.reset();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.player == Player.none ? widget.onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: _getCellColor(),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: widget.isWinningCell ? Colors.yellow : Colors.grey[300]!,
            width: widget.isWinningCell ? 3 : 1,
          ),
          boxShadow: widget.isWinningCell
              ? [
                  BoxShadow(
                    color: Colors.yellow.withValues(alpha: 0.5),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ]
              : null,
        ),
        child: Center(
          child: AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Opacity(
                  opacity: _opacityAnimation.value,
                  child: _buildCellContent(),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCellContent() {
    if (widget.player == Player.none) {
      return const SizedBox.shrink();
    }

    return Text(
      widget.player == Player.x ? 'X' : 'O',
      style: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: widget.player == Player.x ? Colors.blue : Colors.red,
      ),
    );
  }

  Color _getCellColor() {
    if (widget.isWinningCell) {
      return Colors.yellow.withValues(alpha: 0.2);
    }
    return Colors.white;
  }
}
