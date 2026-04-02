import '../../../../core/constants/api_constants.dart';
import '../../../../core/data/sources/base_remote_data_source.dart';
import '../models/post_data_model.dart';

abstract class PostRemoteDataSource {
  Future<List<PostDataModel>> getPosts();
}

class PostRemoteDataSourceImpl extends BaseRemoteDataSource
    implements PostRemoteDataSource {
  const PostRemoteDataSourceImpl({required super.client});

  @override
  Future<List<PostDataModel>> getPosts() async {
    final response = await get(
      Uri.parse('${ApiConstants.baseUrl}${ApiConstants.postsEndpoint}'),
    );

    final jsonList = handleListResponse(response);
    return jsonList
        .map((e) => PostDataModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
