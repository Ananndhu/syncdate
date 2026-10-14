import '../../domain/entities/index.dart';

abstract class RoomRepository {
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