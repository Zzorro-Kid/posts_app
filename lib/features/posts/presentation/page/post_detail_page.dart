import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/post_model.dart';

class PostDetailPage extends StatelessWidget {
  final PostModel post;

  const PostDetailPage({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${AppStrings.postDetailPageTitlePrefix}${post.id}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUserId(context),
            const SizedBox(height: 12),
            _buildTitle(context),
            const SizedBox(height: AppDimensions.paddingLarge),
            const Divider(),
            const SizedBox(height: AppDimensions.paddingLarge),
            _buildBody(context),
          ],
        ),
      ),
    );
  }

  Widget _buildUserId(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '${AppStrings.userIdPrefix}${post.userId}',
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      post.title,
      style: Theme.of(
        context,
      ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Text(
      post.body,
      style: Theme.of(
        context,
      ).textTheme.bodyLarge?.copyWith(height: 1.6, color: Colors.grey[700]),
    );
  }
}
