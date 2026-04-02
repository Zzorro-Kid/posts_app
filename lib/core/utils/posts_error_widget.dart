import 'package:flutter/material.dart';

class PostsErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  final double iconSize;

  const PostsErrorWidget({
    super.key,
    required this.message,
    required this.onRetry,
    this.iconSize = 48,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, size: iconSize, color: Colors.red),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
