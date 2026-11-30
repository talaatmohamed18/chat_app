import '../../../../core/services/remote_database_service.dart';
import '../../../auth/data/models/user_model.dart';

abstract class SearchRemoteDataSource {
  Future<List<User>> searchUsers(String query);
}

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final RemoteDatabaseService _remoteDatabase;

  SearchRemoteDataSourceImpl({required RemoteDatabaseService remoteDatabase})
    : _remoteDatabase = remoteDatabase;

  @override
  Future<List<User>> searchUsers(String queryString) {
    return _remoteDatabase.getCollectionPaginated(
      'users',
      User.fromMap,
      queryBuilder: (query) => query.where('fullname', isEqualTo: queryString),
    );
  }
}
