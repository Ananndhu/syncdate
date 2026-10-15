import 'dart:io';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../../../core/theme/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/cinematic_button.dart';
import '../../../providers/app_providers.dart';
import '../widgets/chat_panel.dart';
import '../widgets/reaction_bar.dart';
import '../widgets/user_avatars.dart';
import '../widgets/playback_controls.dart';

class WatchRoomScreen extends ConsumerStatefulWidget {
  final Room room;

  const WatchRoomScreen({super.key, required this.room});

  @override
  ConsumerState<WatchRoomScreen> createState() => _WatchRoomScreenState();
}

class _WatchRoomScreenState extends ConsumerState<WatchRoomScreen>
    with TickerProviderStateMixin {
  late Player _player;
  late VideoController _videoController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  Timer? _heartbeatTimer;

  bool _showControls = true;
  bool _showChat = false;
  bool _isConnected = true;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  bool _isPlaying = false;

  // For sync handling
  int _lastSyncedPosition = 0;
  DateTime _lastServerUpdate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOut),
    );

    _initPlayer();
    _fadeController.forward();
    _startHeartbeat();
    _subscribeToPlayback();
  }

  Future<void> _initPlayer() async {
    _player = Player();
    _videoController = VideoController(_player);

    _player.stream.position.listen((position) {
      if (mounted) {
        setState(() {
          _position = position;
        });
      }
    });

    _player.stream.duration.listen((duration) {
      if (mounted) {
        setState(() {
          _duration = duration;
        });
      }
    });

    _player.stream.playing.listen((playing) {
      if (mounted) {
        setState(() {
          _isPlaying = playing;
        });
      }
    });

    // Load the video from the room's movie hash
    await _loadVideo();
  }

  Future<void> _loadVideo() async {
    // Try to get the video file from local storage based on movie hash
    // This would typically involve looking up a local file path
    // For now, we'll use a placeholder - in a real app you'd fetch from local storage
    // or a URL based on the movie hash
    // The video file should be stored locally on the device
    final videoPath = await _getLocalVideoPath(widget.room.movieHash);
    if (videoPath != null) {
      await _player.open(Media(videoPath));
    }
  }

  Future<String?> _getLocalVideoPath(String movieHash) async {
    // This should check local storage for the video file matching the hash
    // For now returning null - in production you'd implement proper lookup
    // Could use Hive or shared_preferences to store hash -> file path mapping
    return null;
  }

  void _startHeartbeat() {
    _heartbeatTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_isPlaying) {
        ref.read(heartbeatUseCaseProvider)(
          roomId: widget.room.id,
          position: _position.inMilliseconds,
          status: 'playing',
        );
      }
    });
  }

  void _subscribeToPlayback() {
    final playbackStream = ref.read(playbackStateProvider(widget.room.id));
    playbackStream.whenData((state) {
      if (!mounted) return;

      // Handle incoming playback state from other users
      // Only react if the update came from another user and is recent
      final currentUserId = ref.read(authStateProvider).value?.id ?? '';
      if (state.updatedBy != currentUserId &&
          DateTime.now().difference(state.lastUpdated).inSeconds < 10) {

        final targetPosition = Duration(milliseconds: state.currentPosition);
        final positionDiff = (_position - targetPosition).abs().inMilliseconds;

        // Only seek if difference is significant (>500ms)
        if (positionDiff > 500) {
          _player.seek(targetPosition);
        }

        // Handle play/pause state
        if (state.playingStatus == 'playing' && !_isPlaying) {
          _player.play();
        } else if (state.playingStatus == 'paused' && _isPlaying) {
          _player.pause();
        }
      }
    });
  }

  void _togglePlayPause() {
    if (_isPlaying) {
      _player.pause();
      ref.read(sendPlaybackCommandUseCaseProvider)(
        roomId: widget.room.id,
        action: 'pause',
        position: _position.inMilliseconds,
      );
    } else {
      _player.play();
      ref.read(sendPlaybackCommandUseCaseProvider)(
        roomId: widget.room.id,
        action: 'play',
        position: _position.inMilliseconds,
      );
    }
  }

  void _seekTo(Duration position) {
    _player.seek(position);
    ref.read(sendPlaybackCommandUseCaseProvider)(
      roomId: widget.room.id,
      action: 'seek',
      position: position.inMilliseconds,
    );
  }

  void _onDoubleTapSeek(bool isRightSide) {
    final offset = isRightSide ? const Duration(seconds: 10) : const Duration(seconds: -10);
    final newPosition = _position + offset;
    _seekTo(newPosition.clamp(Duration.zero, _duration));
  }

  void _toggleChat() {
    setState(() => _showChat = !_showChat);
  }

  void _toggleControls() {
    setState(() => _showControls = !_showControls);
    if (_showControls) {
      _fadeController.forward();
    } else {
      _fadeController.reverse();
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _heartbeatTimer?.cancel();
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: _buildVideoPlayer(),
          ),

          if (_showControls)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: _buildTopBar(),
                ),
              ),
            ),

          if (_showControls)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: PlaybackControls(
                  position: _position,
                  duration: _duration,
                  isPlaying: _isPlaying,
                  onPlayPause: _togglePlayPause,
                  onSeek: _seekTo,
                  onDoubleTapSeek: _onDoubleTapSeek,
                ),
              ),
            ),

          if (_showChat)
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: MediaQuery.of(context).size.width * 0.75,
              child: ChatPanel(
                roomId: widget.room.id,
                onClose: () => setState(() => _showChat = false),
              ),
            ),

          if (_showControls && !_showChat)
            Positioned(
              right: 16,
              bottom: 120,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ReactionBar(
                  roomId: widget.room.id,
                  movieTimestamp: _position.inMilliseconds,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildVideoPlayer() {
    return GestureDetector(
      onTap: _toggleControls,
      onDoubleTapDown: (details) {
        final isRightSide = details.globalPosition.dx > MediaQuery.of(context).size.width / 2;
        _onDoubleTapSeek(isRightSide);
      },
      child: Video(
        controller: _videoController,
        fit: BoxFit.contain,
        placeholder: Container(
          color: Colors.black,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  'Loading ${widget.room.movieName}...',
                  style: GoogleFonts.spaceGrotesk(
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    final theme = Theme.of(context);

    return GlassCard(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      borderRadius: 16,
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            onPressed: () => _showLeaveDialog(),
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.room.movieName,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _formatDuration(_duration),
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),

          UserAvatars(
            roomId: widget.room.id,
            currentUserId: ref.read(authStateProvider).value?.id ?? '',
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: _isConnected
                  ? Colors.green.withValues(alpha: 0.2)
                  : Colors.red.withValues(alpha: 0.2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isConnected ? Colors.green : Colors.red,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  _isConnected ? 'Connected' : 'Reconnecting...',
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _isConnected ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            icon: Icon(
              Icons.chat_bubble_outline_rounded,
              color: _showChat ? theme.colorScheme.primary : Colors.white,
            ),
            onPressed: _toggleChat,
          ),
        ],
      ),
    );
  }

  void _showLeaveDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.colorScheme.surface,
        title: Text('Leave Room?', style: GoogleFonts.spaceGrotesk()),
        content: Text(
          'Your partner will be notified that you left.',
          style: GoogleFonts.spaceGrotesk(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Stay'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(leaveRoomUseCaseProvider)(widget.room.id);
              Navigator.pop(context);
            },
            child: Text('Leave', style: TextStyle(color: theme.colorScheme.error)),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    }
    return '${duration.inMinutes}m';
  }
}