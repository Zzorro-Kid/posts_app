import 'package:flutter/material.dart';
import 'posts_loading_indicator.dart';
import 'posts_error_widget.dart';

class UiUtils {
  static Widget buildLoadingIndicator() {
    return const PostsLoadingIndicator();
  }

  static Widget buildErrorWidget({
    required String message,
    required VoidCallback onRetry,
    double iconSize = 48,
  }) {
    return PostsErrorWidget(
      message: message,
      onRetry: onRetry,
      iconSize: iconSize,
    );
  }
}
