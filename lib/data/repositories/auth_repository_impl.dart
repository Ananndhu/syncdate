import '../datasources/remote/auth_datasource.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/index.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource _dataSource;

  AuthRepositoryImpl(this._dataSource);

  @override
  Future<User> signIn({required String email, required String password}) {
    return _dataSource.signIn(email: email, password: password);
  }

  @override
  Future<User> signUp({required String email, required String password, required String username}) {
    return _dataSource.signUp(email: email, password: password, username: username);
  }

  @override
  Future<void> signOut() {
    return _dataSource.signOut();
  }

  @override
  Future<User?> getCurrentUser() {
    return _dataSource.getCurrentUser();
  }

  @override
  Future<User> updateProfile({String? username, String? avatarUrl}) {
    return _dataSource.updateProfile(username: username, avatarUrl: avatarUrl);
  }

  @override
  Future<User> signInAnonymously() {
    return _dataSource.signInAnonymously();
  }
}