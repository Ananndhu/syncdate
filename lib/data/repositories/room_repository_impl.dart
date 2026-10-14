import '../datasources/remote/room_datasource.dart';
import '../../domain/repositories/room_repository.dart';
import '../../domain/entities/index.dart';

class RoomRepositoryImpl implements RoomRepository {
  final RoomDataSource _dataSource;

  RoomRepositoryImpl(this._dataSource);

  @override
  Future<Room> createRoom({
    required String movieHash,
    required String movieName,
    int? movieDuration,
    int? movieSize,
  }) {
    return _dataSource.createRoom(
      movieHash: movieHash,
      movieName: movieName,
      movieDuration: movieDuration,
      movieSize: movieSize,
    );
  }

  @override
  Future<Room> joinRoom(String roomCode) {
    return _dataSource.joinRoom(roomCode);
  }

  @override
  Future<Room?> getRoom(String roomId) {
    return _dataSource.getRoom(roomId);
  }

  @override
  Future<Room?> getRoomByCode(String roomCode) {
    return _dataSource.getRoomByCode(roomCode);
  }

  @override
  Future<void> leaveRoom(String roomId) {
    return _dataSource.leaveRoom(roomId);
  }

  @override
  Future<List<RoomMember>> getRoomMembers(String roomId) {
    return _dataSource.getRoomMembers(roomId);
  }

  @override
  Future<void> deleteRoom(String roomId) {
    return _dataSource.deleteRoom(roomId);
  }
}