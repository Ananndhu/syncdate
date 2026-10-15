import '../../domain/entities/index.dart';

abstract class ChatRepository {
  Stream<List<Message>> subscribeToMessages(String roomId);
  Future<void> sendMessage({required String roomId, required String content});
  Future<List<Message>> getMessages(String roomId, {int limit = 50, int offset = 0});
}
