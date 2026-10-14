import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/index.dart';

abstract class SyncDataSource {
  Stream<PlaybackState> subscribeToPlayback(String roomId);
  Future<void> sendPlaybackCommand({
    required String roomId,
    required String action, // 'play' | 'pause' | 'seek'
    required int position,
  });
  Future<void> sendHeartbeat({
    required String roomId,
    required int position,
    required String status,
  });
  Future<PlaybackState?> getPlaybackState(String roomId);
}

class SyncDataSourceImpl implements SyncDataSource {
  final SupabaseClient _client;

  SyncDataSourceImpl(this._client);

  @override
  Stream<PlaybackState> subscribeToPlayback(String roomId) {
    return _client
        .from('playback_state')
        .stream(primaryKey: ['room_id'])
        .eq('room_id', roomId)
        .map((data) {
      if (data.isEmpty) {
        return PlaybackState(
          roomId: roomId,
          currentPosition: 0,
          playingStatus: 'paused',
          lastUpdated: DateTime.now(),
          updatedBy: '',
        );
      }
      return _mapToPlaybackState(data.first);
    });
  }

  @override
  Future<void> sendPlaybackCommand({
    required String roomId,
    required String action,
    required int position,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('Not authenticated');

    final now = DateTime.now().toIso8601String();
    String status;
    switch (action) {
      case 'play':
        status = 'playing';
        break;
      case 'pause':
        status = 'paused';
        break;
      case 'seek':
        status = 'buffering';
        break;
      default:
        status = 'paused';
    }

    await _client.from('playback_state').upsert({
      'room_id': roomId,
      'current_position': position,
      'playing_status': status,
      'last_updated': now,
      'updated_by': user.id,
    });
  }

  @override
  Future<void> sendHeartbeat({
    required String roomId,
    required int position,
    required String status,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client.from('playback_state').upsert({
      'room_id': roomId,
      'current_position': position,
      'playing_status': status,
      'last_updated': DateTime.now().toIso8601String(),
      'updated_by': user.id,
    });
  }

  @override
  Future<PlaybackState?> getPlaybackState(String roomId) async {
    final result = await _client
        .from('playback_state')
        .select()
        .eq('room_id', roomId)
        .maybeSingle();

    if (result == null) return null;
    return _mapToPlaybackState(result);
  }

  PlaybackState _mapToPlaybackState(Map<String, dynamic> json) {
    return PlaybackState(
      roomId: json['room_id'],
      currentPosition: json['current_position'] is int
          ? json['current_position']
          : int.tryParse(json['current_position']?.toString() ?? '0') ?? 0,
      playingStatus: json['playing_status'] ?? 'paused',
      lastUpdated: DateTime.parse(json['last_updated']),
      updatedBy: json['updated_by'] ?? '',
    );
  }
}