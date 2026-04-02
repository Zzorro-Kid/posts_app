import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/post_model.dart';
import '../../domain/repository/post_repository.dart';
import '../sources/post_remote_data_source.dart';

class PostRepositoryImpl extends PostRepository {
  final PostRemoteDataSource remoteDataSource;

  PostRepositoryImpl({
    required NetworkInfo networkInfo,
    required this.remoteDataSource,
  }) : super(networkInfo);

  @override
  Future<Either<Failure, List<PostModel>>> getPosts() async {
    return checkNetworkAndDoRequest<List<PostModel>>(
      remoteRequest: () => remoteDataSource.getPosts(),
    );
  }
}
