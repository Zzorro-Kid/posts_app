import 'package:flutter/material.dart';

import '../../features/posts/presentation/page/posts_page.dart';
import '../../features/posts/presentation/page/post_detail_page.dart';
import '../../features/posts/domain/entities/post_model.dart';

class AppRouter {
  static const String posts = '/posts';
  static const String postDetail = '/post-detail';

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case posts:
        return MaterialPageRoute(builder: (_) => const PostsPage());
      case postDetail:
        final post = settings.arguments as PostModel;
        return MaterialPageRoute(builder: (_) => PostDetailPage(post: post));
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Nothing here'))),
        );
    }
  }
}
