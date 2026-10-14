import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/index.dart';

abstract class RoomDataSource {
  Future<Room> createRoom({
    required String movieHash,
    required String movieName,
    int? movieDuration,
    int? movieSize,
  });
  Future<Room> joinRoom(String roomCode);
  Future<Room?> getRoom(String roomId);
  Future<Room?> getRoomByCode(String roomCode);
  Future<void> leaveRoom(String roomId);
  Future<List<RoomMember>> getRoomMembers(String roomId);
  Future<void> deleteRoom(String roomId);
}

class RoomDataSourceImpl implements RoomDataSource {
  final SupabaseClient _client;

  RoomDataSourceImpl(this._client);

  @override
  Future<Room> createRoom({
    required String movieHash,
    required String movieName,
    int? movieDuration,
    int? movieSize,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('Not authenticated');

    final roomCode = _generateRoomCode();

    final result = await _client.from('rooms').insert({
      'room_code': roomCode,
      'creator_id': user.id,
      'movie_hash': movieHash,
      'movie_name': movieName,
      'movie_duration': movieDuration,
      'movie_size': movieSize,
    }).select().single();

    // Add creator as member
    await _client.from('room_members').insert({
      'room_id': result['id'],
      'user_id': user.id,
    });

    return _mapToRoom(result);
  }

  @override
  Future<Room> joinRoom(String roomCode) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('Not authenticated');

    // Find room by code
    final roomResult = await _client
        .from('rooms')
        .select()
        .eq('room_code', roomCode.toUpperCase())
        .maybeSingle();

    if (roomResult == null) {
      throw Exception('Room not found');
    }

    final room = _mapToRoom(roomResult);

    // Add user as member
    await _client.from('room_members').upsert({
      'room_id': room.id,
      'user_id': user.id,
    });

    return room;
  }

  @override
  Future<Room?> getRoom(String roomId) async {
    final result = await _client
        .from('rooms')
        .select()
        .eq('id', roomId)
        .maybeSingle();

    if (result == null) return null;
    return _mapToRoom(result);
  }

  @override
  Future<Room?> getRoomByCode(String roomCode) async {
    final result = await _client
        .from('rooms')
        .select()
        .eq('room_code', roomCode.toUpperCase())
        .maybeSingle();

    if (result == null) return null;
    return _mapToRoom(result);
  }

  @override
  Future<void> leaveRoom(String roomId) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client
        .from('room_members')
        .delete()
        .eq('room_id', roomId)
        .eq('user_id', user.id);
  }

  @override
  Future<List<RoomMember>> getRoomMembers(String roomId) async {
    final results = await _client
        .from('room_members')
        .select('*, profiles(*)')
        .eq('room_id', roomId);

    return results.map((json) {
      final member = _mapToRoomMember(json);
      final profile = json['profiles'] as Map<String, dynamic>?;
      if (profile != null) {
        return member.copyWith(user: _mapToUser(profile));
      }
      return member;
    }).toList();
  }

  @override
  Future<void> deleteRoom(String roomId) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('Not authenticated');

    // Verify ownership
    final room = await _client
        .from('rooms')
        .select('creator_id')
        .eq('id', roomId)
        .maybeSingle();

    if (room == null || room['creator_id'] != user.id) {
      throw Exception('Not authorized to delete room');
    }

    await _client.from('rooms').delete().eq('id', roomId);
  }

  String _generateRoomCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final random = DateTime.now().millisecondsSinceEpoch;
    final buffer = StringBuffer();
    for (int i = 0; i < 6; i++) {
      buffer.write(chars[(random + i * 31) % chars.length]);
    }
    return buffer.toString();
  }

  Room _mapToRoom(Map<String, dynamic> json) {
    return Room(
      id: json['id'],
      roomCode: json['room_code'],
      creatorId: json['creator_id'],
      movieHash: json['movie_hash'],
      movieName: json['movie_name'],
      movieDuration: json['movie_duration'],
      movieSize: json['movie_size'] is int ? json['movie_size'] : int.tryParse(json['movie_size']?.toString() ?? '0'),
      createdAt: DateTime.parse(json['created_at']),
      isActive: json['is_active'] ?? true,
    );
  }

  RoomMember _mapToRoomMember(Map<String, dynamic> json) {
    return RoomMember(
      id: json['id'],
      roomId: json['room_id'],
      userId: json['user_id'],
      joinedAt: DateTime.parse(json['joined_at']),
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