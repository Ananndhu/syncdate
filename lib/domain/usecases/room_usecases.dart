import '../repositories/room_repository.dart';
import '../entities/index.dart';

class CreateRoomUseCase {
  final RoomRepository _repository;

  CreateRoomUseCase(this._repository);

  Future<Room> call({
    required String movieHash,
    required String movieName,
    int? movieDuration,
    int? movieSize,
  }) {
    return _repository.createRoom(
      movieHash: movieHash,
      movieName: movieName,
      movieDuration: movieDuration,
      movieSize: movieSize,
    );
  }
}

class JoinRoomUseCase {
  final RoomRepository _repository;

  JoinRoomUseCase(this._repository);

  Future<Room> call(String roomCode) {
    return _repository.joinRoom(roomCode);
  }
}

class GetRoomUseCase {
  final RoomRepository _repository;

  GetRoomUseCase(this._repository);

  Future<Room?> call(String roomId) {
    return _repository.getRoom(roomId);
  }
}

class LeaveRoomUseCase {
  final RoomRepository _repository;

  LeaveRoomUseCase(this._repository);

  Future<void> call(String roomId) {
    return _repository.leaveRoom(roomId);
  }
}

class GetRoomMembersUseCase {
  final RoomRepository _repository;

  GetRoomMembersUseCase(this._repository);

  Future<List<RoomMember>> call(String roomId) {
    return _repository.getRoomMembers(roomId);
  }
}