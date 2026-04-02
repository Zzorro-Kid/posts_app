import 'package:bloc/bloc.dart';
import '../../../domain/repository/post_repository.dart';
import 'posts_state.dart';

class PostsCubit extends Cubit<PostsState> {
  PostsCubit({required this.repository}) : super(const PostsInitial());

  final PostRepository repository;

  Future<void> fetchPosts() async {
    emit(const PostsLoading());

    final result = await repository.getPosts();

    result.fold(
      (failure) => emit(PostsError(failure.message)),
      (posts) => emit(PostsLoaded(posts: posts)),
    );
  }
}
