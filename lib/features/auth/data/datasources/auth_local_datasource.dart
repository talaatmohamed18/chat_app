import '../../../../core/services/cache_service.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(User user);
  Future<User?> getCachedUser();
  Future<void> removeCachedUser();
}

const String userCacheKey = 'userCacheKey';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final CacheService _cacheService;

  AuthLocalDataSourceImpl(this._cacheService);
  @override
  Future<void> cacheUser(User user) {
    return _cacheService.setString(userCacheKey, user.toJson());
  }

  @override
  Future<User?> getCachedUser() async {
    final userJson = await _cacheService.getString(userCacheKey);

    if (userJson == null) {
      return null;
    }

    return User.fromJson(userJson);
  }

  @override
  Future<void> removeCachedUser() {
    return _cacheService.remove(userCacheKey);
  }
}
