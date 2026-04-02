import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import 'core/network/network_info.dart';
import 'features/posts/data/repository/post_repository_impl.dart';
import 'features/posts/data/sources/post_remote_data_source.dart';
import 'features/posts/domain/repository/post_repository.dart';
import 'features/posts/presentation/cubit/posts/posts_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await _initExternal();
  _initCore();
  _initDataSources();
  _initRepositories();
  _initBloc();
}

Future<void> _initExternal() async {
  sl.registerLazySingleton(http.Client.new);
}

void _initCore() {
  sl.registerLazySingleton<NetworkInfo>(NetworkInfoImpl.new);
}

void _initDataSources() {
  sl.registerLazySingleton<PostRemoteDataSource>(
    () => PostRemoteDataSourceImpl(client: sl()),
  );
}

void _initRepositories() {
  sl.registerLazySingleton<PostRepository>(
    () => PostRepositoryImpl(networkInfo: sl(), remoteDataSource: sl()),
  );
}

void _initBloc() {
  sl.registerFactory(() => PostsCubit(repository: sl()));
}
