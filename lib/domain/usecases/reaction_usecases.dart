import '../repositories/reaction_repository.dart';
import '../entities/index.dart';

class SendReactionUseCase {
  final ReactionRepository _repository;

  SendReactionUseCase(this._repository);

  Future<void> call({
    required String roomId,
    required String emoji,
    required int movieTimestamp,
  }) {
    return _repository.sendReaction(
      roomId: roomId,
      emoji: emoji,
      movieTimestamp: movieTimestamp,
    );
  }
}

class SubscribeToReactionsUseCase {
  final ReactionRepository _repository;

  SubscribeToReactionsUseCase(this._repository);

  Stream<List<Reaction>> call(String roomId) {
    return _repository.subscribeToReactions(roomId);
  }
}

class GetReactionsUseCase {
  final ReactionRepository _repository;

  GetReactionsUseCase(this._repository);

  Future<List<Reaction>> call(String roomId, {int limit = 100}) {
    return _repository.getReactions(roomId, limit: limit);
  }
}