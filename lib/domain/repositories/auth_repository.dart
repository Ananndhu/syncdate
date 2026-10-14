import '../../domain/entities/index.dart';

abstract class AuthRepository {
  Future<User> signIn({required String email, required String password});
  Future<User> signUp({required String email, required String password, required String username});
  Future<void> signOut();
  Future<User?> getCurrentUser();
  Future<User> updateProfile({String? username, String? avatarUrl});
  Future<User> signInAnonymously();
}