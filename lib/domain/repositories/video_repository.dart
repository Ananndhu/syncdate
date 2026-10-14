import 'dart:io';
import '../../domain/entities/index.dart';

abstract class VideoRepository {
  Future<VideoMetadata> pickVideo();
  Future<VideoMetadata> extractMetadata(File file);
  Future<String> computeHash(File file);
  Future<bool> verifyHash(String localHash, String remoteHash);
}