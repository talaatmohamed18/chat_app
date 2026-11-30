import '../../../auth/data/models/user_model.dart';
import '../datasource/search_remote_data_source.dart';

abstract class SearchRepository {
  Future<List<User>> searchUsers(String query);
}

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource _remoteDataSource;

  SearchRepositoryImpl({required SearchRemoteDataSource searchRemoteDataSource})
    : _remoteDataSource = searchRemoteDataSource;

  @override
  Future<List<User>> searchUsers(String query) {
    return _remoteDataSource.searchUsers(query);
  }
}
