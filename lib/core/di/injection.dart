import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../data/datasources/remote/supabase_client.dart';
import '../../data/datasources/local/video_datasource.dart';
import '../../data/datasources/remote/auth_datasource.dart';
import '../../data/datasources/remote/room_datasource.dart';
import '../../data/datasources/remote/sync_datasource.dart';
import '../../data/datasources/remote/chat_datasource.dart';
import '../../data/datasources/remote/reaction_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/room_repository_impl.dart';
import '../../data/repositories/video_repository_impl.dart';
import '../../data/repositories/sync_repository_impl.dart';
import '../../data/repositories/chat_repository_impl.dart';
import '../../data/repositories/reaction_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/room_repository.dart';
import '../../domain/repositories/video_repository.dart';
import '../../domain/repositories/sync_repository.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../domain/repositories/reaction_repository.dart';
import '../../domain/usecases/auth_usecases.dart';
import '../../domain/usecases/room_usecases.dart';
import '../../domain/usecases/video_usecases.dart';
import '../../domain/usecases/sync_usecases.dart';
import '../../domain/usecases/chat_usecases.dart';
import '../../domain/usecases/reaction_usecases.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Core
  getIt.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);

  // Local Data Sources
  getIt.registerLazySingleton<VideoDataSource>(() => VideoDataSourceImpl());

  // Remote Data Sources
  getIt.registerLazySingleton<AuthDataSource>(() => AuthDataSourceImpl(getIt<SupabaseClient>()));
  getIt.registerLazySingleton<RoomDataSource>(() => RoomDataSourceImpl(getIt<SupabaseClient>()));
  getIt.registerLazySingleton<SyncDataSource>(() => SyncDataSourceImpl(getIt<SupabaseClient>()));
  getIt.registerLazySingleton<ChatDataSource>(() => ChatDataSourceImpl(getIt<SupabaseClient>()));
  getIt.registerLazySingleton<ReactionDataSource>(() => ReactionDataSourceImpl(getIt<SupabaseClient>()));

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(getIt<AuthDataSource>()));
  getIt.registerLazySingleton<RoomRepository>(() => RoomRepositoryImpl(getIt<RoomDataSource>()));
  getIt.registerLazySingleton<VideoRepository>(() => VideoRepositoryImpl(getIt<VideoDataSource>()));
  getIt.registerLazySingleton<SyncRepository>(() => SyncRepositoryImpl(getIt<SyncDataSource>()));
  getIt.registerLazySingleton<ChatRepository>(() => ChatRepositoryImpl(getIt<ChatDataSource>()));
  getIt.registerLazySingleton<ReactionRepository>(() => ReactionRepositoryImpl(getIt<ReactionDataSource>()));

  // Use Cases
  getIt.registerLazySingleton(() => SignInUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => SignUpUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => SignOutUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => GetCurrentUserUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => UpdateProfileUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => SignInAnonymouslyUseCase(getIt<AuthRepository>()));

  getIt.registerLazySingleton(() => CreateRoomUseCase(getIt<RoomRepository>()));
  getIt.registerLazySingleton(() => JoinRoomUseCase(getIt<RoomRepository>()));
  getIt.registerLazySingleton(() => GetRoomUseCase(getIt<RoomRepository>()));
  getIt.registerLazySingleton(() => LeaveRoomUseCase(getIt<RoomRepository>()));
  getIt.registerLazySingleton(() => GetRoomMembersUseCase(getIt<RoomRepository>()));

  getIt.registerLazySingleton(() => PickVideoUseCase(getIt<VideoRepository>()));
  getIt.registerLazySingleton(() => VerifyVideoHashUseCase(getIt<VideoRepository>()));
  getIt.registerLazySingleton(() => ExtractVideoMetadataUseCase(getIt<VideoRepository>()));
  getIt.registerLazySingleton(() => ComputeVideoHashUseCase(getIt<VideoRepository>()));

  getIt.registerLazySingleton(() => SendPlaybackCommandUseCase(getIt<SyncRepository>()));
  getIt.registerLazySingleton(() => SubscribeToPlaybackUseCase(getIt<SyncRepository>()));
  getIt.registerLazySingleton(() => HeartbeatUseCase(getIt<SyncRepository>()));
  getIt.registerLazySingleton(() => GetPlaybackStateUseCase(getIt<SyncRepository>()));

  getIt.registerLazySingleton(() => SendMessageUseCase(getIt<ChatRepository>()));
  getIt.registerLazySingleton(() => SubscribeToMessagesUseCase(getIt<ChatRepository>()));

  getIt.registerLazySingleton(() => SendReactionUseCase(getIt<ReactionRepository>()));
  getIt.registerLazySingleton(() => SubscribeToReactionsUseCase(getIt<ReactionRepository>()));
}