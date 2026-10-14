import '../../domain/entities/index.dart';

abstract class ReactionRepository {
  Stream<List<Reaction>> subscribeToReactions(String roomId);
  Future<void> sendReaction({
    required String roomId,
    required String emoji,
    required int movieTimestamp,
  });
  Future<List<Reaction>> getReactions(String roomId, {int limit = 100});
}