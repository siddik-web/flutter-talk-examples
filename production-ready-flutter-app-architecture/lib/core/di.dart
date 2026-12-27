import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../data/datasources/user_remote_data_source.dart';
import '../data/repositories/user_repository_impl.dart';
import '../domain/repositories/user_repository.dart';
import '../domain/usecases/get_user.dart';
import '../presentation/blocs/user_bloc.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerLazySingleton<http.Client>(() => http.Client());
  getIt.registerLazySingleton<UserRemoteDataSource>(
      () => UserRemoteDataSource(getIt()));
  getIt.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(getIt()));
  getIt.registerFactory(() => GetUser(getIt()));
  getIt.registerFactory(() => UserBloc(getIt()));
}
