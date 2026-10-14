import '../datasources/remote/chat_datasource.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../domain/entities/index.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatDataSource _dataSource;

  ChatRepositoryImpl(this._dataSource);

  @override
  Stream<List<Message>> subscribeToMessages(String roomId) {
    return _dataSource.subscribeToMessages(roomId);
  }

  @override
  Future<void> sendMessage({required String roomId, required String content}) {
    return _dataSource.sendMessage(roomId: roomId, content: content);
  }

  @override
  Future<List<Message>> getMessages(String roomId, {int limit = 50, int offset = 0}) {
    return _dataSource.getMessages(roomId, limit: limit, offset: offset);
  }
}