import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/index.dart';

abstract class AuthDataSource {
  Future<User> signIn({required String email, required String password});
  Future<User> signUp({required String email, required String password, required String username});
  Future<void> signOut();
  Future<User?> getCurrentUser();
  Future<User> updateProfile({String? username, String? avatarUrl});
  Future<User> signInAnonymously();
}

class AuthDataSourceImpl implements AuthDataSource {
  final SupabaseClient _client;

  AuthDataSourceImpl(this._client);

  @override
  Future<User> signIn({required String email, required String password}) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user == null) {
      throw Exception('Sign in failed');
    }

    final profile = await _getProfile(response.user!.id);
    return _mapToUser(response.user!, profile);
  }

  @override
  Future<User> signUp({required String email, required String password, required String username}) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
      data: {'username': username},
    );

    if (response.user == null) {
      throw Exception('Sign up failed');
    }

    final profile = await _getProfile(response.user!.id);
    return _mapToUser(response.user!, profile);
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  @override
  Future<User?> getCurrentUser() async {
    final session = _client.auth.currentSession;
    if (session == null) return null;

    final profile = await _getProfile(session.user.id);
    return _mapToUser(session.user, profile);
  }

  @override
  Future<User> updateProfile({String? username, String? avatarUrl}) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('Not authenticated');

    final updates = <String, dynamic>{};
    if (username != null) updates['username'] = username;
    if (avatarUrl != null) updates['avatar_url'] = avatarUrl;

    await _client.from('profiles').update(updates).eq('id', user.id);

    final profile = await _getProfile(user.id);
    return _mapToUser(user, profile);
  }

  @override
  Future<User> signInAnonymously() async {
    final response = await _client.auth.signInAnonymously();

    if (response.user == null) {
      throw Exception('Anonymous sign in failed');
    }

    await _client.from('profiles').upsert({
      'id': response.user!.id,
      'username': 'Guest_${response.user!.id.substring(0, 8)}',
      'status': 'online',
    });

    final profile = await _getProfile(response.user!.id);
    return _mapToUser(response.user!, profile);
  }

  Future<Map<String, dynamic>?> _getProfile(String userId) async {
    final result = await _client
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();
    return result;
  }

  User _mapToUser(UserAttributes supabaseUser, Map<String, dynamic>? profile) {
    return User(
      id: supabaseUser.id,
      username: profile?['username'] ?? supabaseUser.email?.split('@').first ?? 'User',
      email: supabaseUser.email ?? '',
      avatarUrl: profile?['avatar_url'],
      status: profile?['status'] ?? 'offline',
      createdAt: DateTime.parse(profile?['created_at'] ?? supabaseUser.createdAt ?? DateTime.now().toIso8601String()),
    );
  }
}