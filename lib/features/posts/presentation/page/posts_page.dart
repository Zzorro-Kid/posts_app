import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/post_model.dart';
import '../cubit/posts/posts_cubit.dart';
import '../cubit/posts/posts_state.dart';
import '../widgets/post_card.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<PostsCubit>()..fetchPosts(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AppStrings.postsPageTitle),
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
        ),
        body: _buildBody(),
      ),
    );
  }

  BlocBuilder<PostsCubit, PostsState> _buildBody() {
    return BlocBuilder<PostsCubit, PostsState>(
        builder: (context, state) => switch (state) {
          PostsInitial() => const SizedBox.shrink(),
          PostsLoading() => UiUtils.buildLoadingIndicator(),
          PostsLoaded() => _buildList(context, state),
          PostsError() => UiUtils.buildErrorWidget(
            message: state.message,
            onRetry: () => context.read<PostsCubit>().fetchPosts(),
          ),
        },
      );
  }

  Widget _buildList(BuildContext context, PostsLoaded state) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingSmall),
      itemCount: state.posts.length,
      itemBuilder: (context, index) {
        final post = state.posts[index];
        return PostCard(
          post: post,
          onTap: () => _navigateToDetail(context, post),
        );
      },
    );
  }

  void _navigateToDetail(BuildContext context, PostModel post) {
    Navigator.pushNamed(context, AppRouter.postDetail, arguments: post);
  }
}
