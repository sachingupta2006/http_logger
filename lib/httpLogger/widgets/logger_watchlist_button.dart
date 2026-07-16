import 'package:flutter/material.dart';

class LoggerWatchlistButton extends StatelessWidget {
  const LoggerWatchlistButton({
    super.key,
    required this.isWatching,
    required this.onPressed,
  });

  final bool isWatching;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: isWatching
          ? "Remove from watchlist"
          : "Add to watchlist",
      icon: Icon(
        isWatching
            ? Icons.star
            : Icons.star_border,
        color: isWatching
            ? Colors.amber
            : null,
      ),
      onPressed: onPressed,
    );
  }
}