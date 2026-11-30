import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_database.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repo/auth_repo_impl.dart';
import '../../features/auth/presentation/blocs/auth_cubit.dart';
import '../../features/auth/presentation/repo/auth_repo.dart';
import '../../features/chat/data/datasource/chat_remote_datasource.dart';
import '../../features/home/data/datasource/search_remote_data_source.dart';
import '../../features/chat/data/repositories/chat_repo_impl.dart';
import '../../features/chat/data/repositories/chat_repository.dart';
import '../../features/home/data/repo/search_repository.dart';
import '../../features/home/presentation/controllers/bloc/search_users_bloc.dart';
import '../../features/chat/presentation/cubit/chat_cubit.dart';
import '../../features/chat/presentation/cubit/chat_room_cubit.dart';
import '../services/cache_service.dart';
import '../services/remote_auth_service.dart';
import '../services/remote_database_service.dart';

final sl = GetIt.instance;

void initServiceLocator() {
  // Cubits
  sl.registerFactory(() => AuthCubit(sl()));
  sl.registerFactory(() => ChatCubit(sl()));

  sl.registerFactory<ChatRoomCubit>(() => ChatRoomCubit(chatRepository: sl()));
  sl.registerFactory(() => SearchUsersBloc(searchRepository: sl()));

  // Repositories
  sl.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(
      authLocalDataSource: sl(),
      authRemoteDataSource: sl(),
      authRemoteDatabase: sl(),
    ),
  );
  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(chatRemoteDatasource: sl()),
  );

  sl.registerLazySingleton<SearchRepository>(
    () => SearchRepositoryImpl(searchRemoteDataSource: sl()),
  );

  // DataSources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AuthRemoteDatabase>(
    () => AuthRemoteDatabaseImpl(sl()),
  );
  sl.registerLazySingleton<ChatRemoteDatasource>(
    () => ChatRemoteDatasourceImpl(remoteDatabaseService: sl()),
  );
  sl.registerLazySingleton<SearchRemoteDataSource>(
    () => SearchRemoteDataSourceImpl(remoteDatabase: sl()),
  );

  // Services
  sl.registerLazySingleton<RemoteAuthService>(
    () => RemoteAuthServiceImpl(FirebaseAuth.instance),
  );
  sl.registerLazySingleton<RemoteDatabaseService>(
    () => RemoteDatabaseServiceImpl(FirebaseFirestore.instance),
  );
  sl.registerLazySingleton<CacheService>(() => CacheServiceImpl());
}
