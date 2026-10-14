import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/index.dart';

abstract class ReactionDataSource {
  Stream<List<Reaction>> subscribeToReactions(String roomId);
  Future<void> sendReaction({
    required String roomId,
    required String emoji,
    required int movieTimestamp,
  });
  Future<List<Reaction>> getReactions(String roomId, {int limit = 100});
}

class ReactionDataSourceImpl implements ReactionDataSource {
  final SupabaseClient _client;

  ReactionDataSourceImpl(this._client);

  @override
  Stream<List<Reaction>> subscribeToReactions(String roomId) {
    return _client
        .from('reactions')
        .stream(primaryKey: ['id'])
        .eq('room_id', roomId)
        .order('created_at', ascending: true)
        .map((data) => data.map(_mapToReaction).toList());
  }

  @override
  Future<void> sendReaction({
    required String roomId,
    required String emoji,
    required int movieTimestamp,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('Not authenticated');

    await _client.from('reactions').insert({
      'room_id': roomId,
      'user_id': user.id,
      'emoji': emoji,
      'movie_timestamp': movieTimestamp,
    });
  }

  @override
  Future<List<Reaction>> getReactions(String roomId, {int limit = 100}) async {
    final results = await _client
        .from('reactions')
        .select('*, profiles(*)')
        .eq('room_id', roomId)
        .order('created_at', ascending: false)
        .limit(limit);

    return results.map((json) {
      final reaction = _mapToReaction(json);
      final profile = json['profiles'] as Map<String, dynamic>?;
      if (profile != null) {
        return reaction.copyWith(user: _mapToUser(profile));
      }
      return reaction;
    }).toList();
  }

  Reaction _mapToReaction(Map<String, dynamic> json) {
    return Reaction(
      id: json['id'],
      roomId: json['room_id'],
      userId: json['user_id'],
      emoji: json['emoji'],
      movieTimestamp: json['movie_timestamp'] is int
          ? json['movie_timestamp']
          : int.tryParse(json['movie_timestamp']?.toString() ?? '0') ?? 0,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  User _mapToUser(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'] ?? '',
      avatarUrl: json['avatar_url'],
      status: json['status'] ?? 'offline',
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}