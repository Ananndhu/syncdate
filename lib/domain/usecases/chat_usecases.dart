import '../repositories/chat_repository.dart';
import '../entities/index.dart';

class SendMessageUseCase {
  final ChatRepository _repository;

  SendMessageUseCase(this._repository);

  Future<void> call({required String roomId, required String content}) {
    return _repository.sendMessage(roomId: roomId, content: content);
  }
}

class SubscribeToMessagesUseCase {
  final ChatRepository _repository;

  SubscribeToMessagesUseCase(this._repository);

  Stream<List<Message>> call(String roomId) {
    return _repository.subscribeToMessages(roomId);
  }
}

class GetMessagesUseCase {
  final ChatRepository _repository;

  GetMessagesUseCase(this._repository);

  Future<List<Message>> call(String roomId, {int limit = 50, int offset = 0}) {
    return _repository.getMessages(roomId, limit: limit, offset: offset);
  }
}