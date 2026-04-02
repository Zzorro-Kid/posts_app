import 'package:dartz/dartz.dart';
import '../../../../core/data/repository/base_repository.dart';
import '../../../../core/errors/failures.dart';
import '../entities/post_model.dart';

abstract class PostRepository extends BaseRepository {
  PostRepository(super.networkInfo);

  Future<Either<Failure, List<PostModel>>> getPosts();
}
