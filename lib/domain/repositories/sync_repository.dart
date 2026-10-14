import '../../domain/entities/index.dart';

abstract class SyncRepository {
  Stream<PlaybackState> subscribeToPlayback(String roomId);
  Future<void> sendPlaybackCommand({
    required String roomId,
    required String action,
    required int position,
  });
  Future<void> sendHeartbeat({
    required String roomId,
    required int position,
    required String status,
  });
  Future<PlaybackState?> getPlaybackState(String roomId);
}