import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/di/injection.dart';
import '../../domain/usecases/auth_usecases.dart';
import '../../domain/usecases/room_usecases.dart';
import '../../domain/usecases/video_usecases.dart';
import '../../domain/usecases/sync_usecases.dart';
import '../../domain/usecases/chat_usecases.dart';
import '../../domain/usecases/reaction_usecases.dart';
import '../../domain/entities/index.dart';

// Auth Providers
final authRepositoryProvider = Provider<AuthRepository>((ref) => getIt<AuthRepository>());

final signInUseCaseProvider = Provider<SignInUseCase>((ref) => getIt<SignInUseCase>());
final signUpUseCaseProvider = Provider<SignUpUseCase>((ref) => getIt<SignUpUseCase>());
final signOutUseCaseProvider = Provider<SignOutUseCase>((ref) => getIt<SignOutUseCase>());
final getCurrentUserUseCaseProvider = Provider<GetCurrentUserUseCase>((ref) => getIt<GetCurrentUserUseCase>());
final updateProfileUseCaseProvider = Provider<UpdateProfileUseCase>((ref) => getIt<UpdateProfileUseCase>());
final signInAnonymouslyUseCaseProvider = Provider<SignInAnonymouslyUseCase>((ref) => getIt<SignInAnonymouslyUseCase>());

final authStateProvider = StreamProvider<User?>((ref) {
  return Supabase.instance.client.auth.onAuthStateChange.asyncMap((data) async {
    if (data.session?.user != null) {
      final useCase = ref.read(getCurrentUserUseCaseProvider);
      return await useCase();
    }
    return null;
  });
});

// Room Providers
final roomRepositoryProvider = Provider<RoomRepository>((ref) => getIt<RoomRepository>());

final createRoomUseCaseProvider = Provider<CreateRoomUseCase>((ref) => getIt<CreateRoomUseCase>());
final joinRoomUseCaseProvider = Provider<JoinRoomUseCase>((ref) => getIt<JoinRoomUseCase>());
final getRoomUseCaseProvider = Provider<GetRoomUseCase>((ref) => getIt<GetRoomUseCase>());
final leaveRoomUseCaseProvider = Provider<LeaveRoomUseCase>((ref) => getIt<LeaveRoomUseCase>());
final getRoomMembersUseCaseProvider = Provider<GetRoomMembersUseCase>((ref) => getIt<GetRoomMembersUseCase>());

final currentRoomProvider = StateProvider<Room?>((ref) => null);

// Room members stream - watches for real-time updates
final roomMembersProvider = StreamProvider.family<List<RoomMember>, String>((ref, roomId) {
  final repository = ref.watch(roomRepositoryProvider);
  // We need to create a stream that combines initial fetch + realtime updates
  // For now, return a stream from the repository
  return Stream.periodic(const Duration(seconds: 5), (_) => null)
      .asyncMap((_) async => await repository.getRoomMembers(roomId))
      .startWith([]);
});

// Video Providers
final videoRepositoryProvider = Provider<VideoRepository>((ref) => getIt<VideoRepository>());

final pickVideoUseCaseProvider = Provider<PickVideoUseCase>((ref) => getIt<PickVideoUseCase>());
final verifyVideoHashUseCaseProvider = Provider<VerifyVideoHashUseCase>((ref) => getIt<VerifyVideoHashUseCase>());
final extractVideoMetadataUseCaseProvider = Provider<ExtractVideoMetadataUseCase>((ref) => getIt<ExtractVideoMetadataUseCase>());
final computeVideoHashUseCaseProvider = Provider<ComputeVideoHashUseCase>((ref) => getIt<ComputeVideoHashUseCase>());

final selectedVideoProvider = StateProvider<VideoMetadata?>((ref) => null);

// Sync Providers
final syncRepositoryProvider = Provider<SyncRepository>((ref) => getIt<SyncRepository>());

final sendPlaybackCommandUseCaseProvider = Provider<SendPlaybackCommandUseCase>((ref) => getIt<SendPlaybackCommandUseCase>());
final subscribeToPlaybackUseCaseProvider = Provider<SubscribeToPlaybackUseCase>((ref) => getIt<SubscribeToPlaybackUseCase>());
final heartbeatUseCaseProvider = Provider<HeartbeatUseCase>((ref) => getIt<HeartbeatUseCase>());
final getPlaybackStateUseCaseProvider = Provider<GetPlaybackStateUseCase>((ref) => getIt<GetPlaybackStateUseCase>());

final playbackStateProvider = StreamProvider.family<PlaybackState, String>((ref, roomId) {
  final useCase = ref.read(subscribeToPlaybackUseCaseProvider);
  return useCase(roomId);
});

// Chat Providers
final chatRepositoryProvider = Provider<ChatRepository>((ref) => getIt<ChatRepository>());

final sendMessageUseCaseProvider = Provider<SendMessageUseCase>((ref) => getIt<SendMessageUseCase>());
final subscribeToMessagesUseCaseProvider = Provider<SubscribeToMessagesUseCase>((ref) => getIt<SubscribeToMessagesUseCase>());
final getMessagesUseCaseProvider = Provider<GetMessagesUseCase>((ref) => getIt<GetMessagesUseCase>());

final messagesProvider = StreamProvider.family<List<Message>, String>((ref, roomId) {
  final useCase = ref.read(subscribeToMessagesUseCaseProvider);
  return useCase(roomId);
});

// Reaction Providers
final reactionRepositoryProvider = Provider<ReactionRepository>((ref) => getIt<ReactionRepository>());

final sendReactionUseCaseProvider = Provider<SendReactionUseCase>((ref) => getIt<SendReactionUseCase>());
final subscribeToReactionsUseCaseProvider = Provider<SubscribeToReactionsUseCase>((ref) => getIt<SubscribeToReactionsUseCase>());
final getReactionsUseCaseProvider = Provider<GetReactionsUseCase>((ref) => getIt<GetReactionsUseCase>());

final reactionsProvider = StreamProvider.family<List<Reaction>, String>((ref, roomId) {
  final useCase = ref.read(subscribeToReactionsUseCaseProvider);
  return useCase(roomId);
});