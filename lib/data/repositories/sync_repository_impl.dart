import '../datasources/remote/sync_datasource.dart';
import '../../domain/repositories/sync_repository.dart';
import '../../domain/entities/index.dart';

class SyncRepositoryImpl implements SyncRepository {
  final SyncDataSource _dataSource;

  SyncRepositoryImpl(this._dataSource);

  @override
  Stream<PlaybackState> subscribeToPlayback(String roomId) {
    return _dataSource.subscribeToPlayback(roomId);
  }

  @override
  Future<void> sendPlaybackCommand({
    required String roomId,
    required String action,
    required int position,
  }) {
    return _dataSource.sendPlaybackCommand(roomId: roomId, action: action, position: position);
  }

  @override
  Future<void> sendHeartbeat({
    required String roomId,
    required int position,
    required String status,
  }) {
    return _dataSource.sendHeartbeat(roomId: roomId, position: position, status: status);
  }

  @override
  Future<PlaybackState?> getPlaybackState(String roomId) {
    return _dataSource.getPlaybackState(roomId);
  }
}