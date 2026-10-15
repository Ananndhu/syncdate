import 'dart:io';
import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:media_kit/media_kit.dart';
import 'package:crypto/crypto.dart';
import 'package:convert/convert.dart';

import '../../../domain/entities/index.dart';

abstract class VideoDataSource {
  Future<VideoMetadata> pickVideo();
  Future<VideoMetadata> extractMetadata(File file);
  Future<String> computeHash(File file);
}

class VideoDataSourceImpl implements VideoDataSource {
  @override
  Future<VideoMetadata> pickVideo() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.video,
      allowMultiple: false,
      allowedExtensions: ['mp4', 'mkv', 'avi', 'mov', 'webm', 'flv'],
    );

    if (result == null || result.files.isEmpty) {
      throw Exception('No video file selected');
    }

    final file = File(result.files.single.path!);
    return extractMetadata(file);
  }

  @override
  Future<VideoMetadata> extractMetadata(File file) async {
    // 1. Basic info
    final stat = await file.stat();
    final name = file.path.split('/').last;
    final size = stat.size;

    // 2. Duration & resolution via media_kit
    final player = Player();
    await player.open(Media(file.path));

    // Wait for duration to be available
    int duration = 0;
    for (int i = 0; i < 50; i++) {
      await Future.delayed(const Duration(milliseconds: 100));
      if (player.state.duration.inMilliseconds > 0) {
        duration = player.state.duration.inMilliseconds;
        break;
      }
    }

    final resolution = _getResolution(player);
    await player.dispose();

    // 3. SHA-256 (streaming for memory efficiency)
    final hash = await computeHash(file);

    return VideoMetadata(
      name: name,
      size: size,
      duration: duration,
      resolution: resolution,
      hash: hash,
    );
  }

  @override
  Future<String> computeHash(File file) async {
    final digest = sha256;
    final sink = digest.startChunkedConversion();
    await for (final chunk in file.openRead()) {
      sink.add(chunk);
    }
    sink.close();
    return base64.encode(sink.digest().bytes);
  }

  String _getResolution(Player player) {
    final width = player.state.width;
    final height = player.state.height;
    if (width != null && height != null && width > 0 && height > 0) {
      return '${width}x${height}';
    }
    return 'Unknown';
  }
}