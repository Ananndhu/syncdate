import '../repositories/auth_repository.dart';
import '../entities/index.dart';

class SignInUseCase {
  final AuthRepository _repository;

  SignInUseCase(this._repository);

  Future<User> call({required String email, required String password}) {
    return _repository.signIn(email: email, password: password);
  }
}

class SignUpUseCase {
  final AuthRepository _repository;

  SignUpUseCase(this._repository);

  Future<User> call({required String email, required String password, required String username}) {
    return _repository.signUp(email: email, password: password, username: username);
  }
}

class SignOutUseCase {
  final AuthRepository _repository;

  SignOutUseCase(this._repository);

  Future<void> call() {
    return _repository.signOut();
  }
}

class GetCurrentUserUseCase {
  final AuthRepository _repository;

  GetCurrentUserUseCase(this._repository);

  Future<User?> call() {
    return _repository.getCurrentUser();
  }
}

class UpdateProfileUseCase {
  final AuthRepository _repository;

  UpdateProfileUseCase(this._repository);

  Future<User> call({String? username, String? avatarUrl}) {
    return _repository.updateProfile(username: username, avatarUrl: avatarUrl);
  }
}

class SignInAnonymouslyUseCase {
  final AuthRepository _repository;

  SignInAnonymouslyUseCase(this._repository);

  Future<User> call() {
    return _repository.signInAnonymously();
  }
}