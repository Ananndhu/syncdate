import '../repositories/sync_repository.dart';
import '../entities/index.dart';

class SendPlaybackCommandUseCase {
  final SyncRepository _repository;

  SendPlaybackCommandUseCase(this._repository);

  Future<void> call({
    required String roomId,
    required String action,
    required int position,
  }) {
    return _repository.sendPlaybackCommand(
      roomId: roomId,
      action: action,
      position: position,
    );
  }
}

class SubscribeToPlaybackUseCase {
  final SyncRepository _repository;

  SubscribeToPlaybackUseCase(this._repository);

  Stream<PlaybackState> call(String roomId) {
    return _repository.subscribeToPlayback(roomId);
  }
}

class HeartbeatUseCase {
  final SyncRepository _repository;

  HeartbeatUseCase(this._repository);

  Future<void> call({
    required String roomId,
    required int position,
    required String status,
  }) {
    return _repository.sendHeartbeat(
      roomId: roomId,
      position: position,
      status: status,
    );
  }
}

class GetPlaybackStateUseCase {
  final SyncRepository _repository;

  GetPlaybackStateUseCase(this._repository);

  Future<PlaybackState?> call(String roomId) {
    return _repository.getPlaybackState(roomId);
  }
}