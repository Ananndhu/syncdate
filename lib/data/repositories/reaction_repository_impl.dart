import '../datasources/remote/reaction_datasource.dart';
import '../../domain/repositories/reaction_repository.dart';
import '../../domain/entities/index.dart';

class ReactionRepositoryImpl implements ReactionRepository {
  final ReactionDataSource _dataSource;

  ReactionRepositoryImpl(this._dataSource);

  @override
  Stream<List<Reaction>> subscribeToReactions(String roomId) {
    return _dataSource.subscribeToReactions(roomId);
  }

  @override
  Future<void> sendReaction({
    required String roomId,
    required String emoji,
    required int movieTimestamp,
  }) {
    return _dataSource.sendReaction(
      roomId: roomId,
      emoji: emoji,
      movieTimestamp: movieTimestamp,
    );
  }

  @override
  Future<List<Reaction>> getReactions(String roomId, {int limit = 100}) {
    return _dataSource.getReactions(roomId, limit: limit);
  }
}