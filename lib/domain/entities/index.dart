import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String username;
  final String email;
  final String? avatarUrl;
  final String status;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.username,
    required this.email,
    this.avatarUrl,
    required this.status,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, username, email, avatarUrl, status, createdAt];

  User copyWith({
    String? id,
    String? username,
    String? email,
    String? avatarUrl,
    String? status,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class Room extends Equatable {
  final String id;
  final String roomCode;
  final String creatorId;
  final String movieHash;
  final String movieName;
  final int? movieDuration;
  final int? movieSize;
  final DateTime createdAt;
  final bool isActive;

  const Room({
    required this.id,
    required this.roomCode,
    required this.creatorId,
    required this.movieHash,
    required this.movieName,
    this.movieDuration,
    this.movieSize,
    required this.createdAt,
    required this.isActive,
  });

  @override
  List<Object?> get props => [id, roomCode, creatorId, movieHash, movieName, movieDuration, movieSize, createdAt, isActive];

  Room copyWith({
    String? id,
    String? roomCode,
    String? creatorId,
    String? movieHash,
    String? movieName,
    int? movieDuration,
    int? movieSize,
    DateTime? createdAt,
    bool? isActive,
  }) {
    return Room(
      id: id ?? this.id,
      roomCode: roomCode ?? this.roomCode,
      creatorId: creatorId ?? this.creatorId,
      movieHash: movieHash ?? this.movieHash,
      movieName: movieName ?? this.movieName,
      movieDuration: movieDuration ?? this.movieDuration,
      movieSize: movieSize ?? this.movieSize,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
    );
  }
}

class RoomMember extends Equatable {
  final String id;
  final String roomId;
  final String userId;
  final DateTime joinedAt;
  final User? user;

  const RoomMember({
    required this.id,
    required this.roomId,
    required this.userId,
    required this.joinedAt,
    this.user,
  });

  @override
  List<Object?> get props => [id, roomId, userId, joinedAt, user];

  RoomMember copyWith({
    String? id,
    String? roomId,
    String? userId,
    DateTime? joinedAt,
    User? user,
  }) {
    return RoomMember(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      joinedAt: joinedAt ?? this.joinedAt,
      user: user ?? this.user,
    );
  }
}

class Message extends Equatable {
  final String id;
  final String roomId;
  final String userId;
  final String content;
  final DateTime createdAt;
  final User? user;

  const Message({
    required this.id,
    required this.roomId,
    required this.userId,
    required this.content,
    required this.createdAt,
    this.user,
  });

  @override
  List<Object?> get props => [id, roomId, userId, content, createdAt, user];

  Message copyWith({
    String? id,
    String? roomId,
    String? userId,
    String? content,
    DateTime? createdAt,
    User? user,
  }) {
    return Message(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      user: user ?? this.user,
    );
  }
}

class Reaction extends Equatable {
  final String id;
  final String roomId;
  final String userId;
  final String emoji;
  final int movieTimestamp;
  final DateTime createdAt;
  final User? user;

  const Reaction({
    required this.id,
    required this.roomId,
    required this.userId,
    required this.emoji,
    required this.movieTimestamp,
    required this.createdAt,
    this.user,
  });

  @override
  List<Object?> get props => [id, roomId, userId, emoji, movieTimestamp, createdAt, user];

  Reaction copyWith({
    String? id,
    String? roomId,
    String? userId,
    String? emoji,
    int? movieTimestamp,
    DateTime? createdAt,
    User? user,
  }) {
    return Reaction(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      emoji: emoji ?? this.emoji,
      movieTimestamp: movieTimestamp ?? this.movieTimestamp,
      createdAt: createdAt ?? this.createdAt,
      user: user ?? this.user,
    );
  }
}

class PlaybackState extends Equatable {
  final String roomId;
  final int currentPosition;
  final String playingStatus; // 'playing' | 'paused' | 'buffering'
  final DateTime lastUpdated;
  final String updatedBy;

  const PlaybackState({
    required this.roomId,
    required this.currentPosition,
    required this.playingStatus,
    required this.lastUpdated,
    required this.updatedBy,
  });

  @override
  List<Object?> get props => [roomId, currentPosition, playingStatus, lastUpdated, updatedBy];

  PlaybackState copyWith({
    String? roomId,
    int? currentPosition,
    String? playingStatus,
    DateTime? lastUpdated,
    String? updatedBy,
  }) {
    return PlaybackState(
      roomId: roomId ?? this.roomId,
      currentPosition: currentPosition ?? this.currentPosition,
      playingStatus: playingStatus ?? this.playingStatus,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }
}

class VideoMetadata extends Equatable {
  final String name;
  final int size;
  final int duration; // milliseconds
  final String resolution;
  final String hash;

  const VideoMetadata({
    required this.name,
    required this.size,
    required this.duration,
    required this.resolution,
    required this.hash,
  });

  @override
  List<Object?> get props => [name, size, duration, resolution, hash];

  VideoMetadata copyWith({
    String? name,
    int? size,
    int? duration,
    String? resolution,
    String? hash,
  }) {
    return VideoMetadata(
      name: name ?? this.name,
      size: size ?? this.size,
      duration: duration ?? this.duration,
      resolution: resolution ?? this.resolution,
      hash: hash ?? this.hash,
    );
  }
}

class WatchHistory extends Equatable {
  final String id;
  final String roomId;
  final String userId;
  final String movieName;
  final String movieHash;
  final int watchedDuration;
  final bool completed;
  final DateTime createdAt;

  const WatchHistory({
    required this.id,
    required this.roomId,
    required this.userId,
    required this.movieName,
    required this.movieHash,
    required this.watchedDuration,
    required this.completed,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, roomId, userId, movieName, movieHash, watchedDuration, completed, createdAt];
}