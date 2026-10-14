import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/index.dart';

abstract class ChatDataSource {
  Stream<List<Message>> subscribeToMessages(String roomId);
  Future<void> sendMessage({required String roomId, required String content});
  Future<List<Message>> getMessages(String roomId, {int limit = 50, int offset = 0});
}

class ChatDataSourceImpl implements ChatDataSource {
  final SupabaseClient _client;

  ChatDataSourceImpl(this._client);

  @override
  Stream<List<Message>> subscribeToMessages(String roomId) {
    return _client
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('room_id', roomId)
        .order('created_at', ascending: true)
        .map((data) => data.map(_mapToMessage).toList());
  }

  @override
  Future<void> sendMessage({required String roomId, required String content}) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('Not authenticated');

    await _client.from('messages').insert({
      'room_id': roomId,
      'user_id': user.id,
      'content': content,
    });
  }

  @override
  Future<List<Message>> getMessages(String roomId, {int limit = 50, int offset = 0}) async {
    final results = await _client
        .from('messages')
        .select('*, profiles(*)')
        .eq('room_id', roomId)
        .order('created_at', ascending: false)
        .limit(limit)
        .range(offset, offset + limit - 1);

    return results.reversed.map((json) {
      final message = _mapToMessage(json);
      final profile = json['profiles'] as Map<String, dynamic>?;
      if (profile != null) {
        return message.copyWith(user: _mapToUser(profile));
      }
      return message;
    }).toList();
  }

  Message _mapToMessage(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      roomId: json['room_id'],
      userId: json['user_id'],
      content: json['content'],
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