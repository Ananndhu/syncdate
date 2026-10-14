import '../repositories/video_repository.dart';
import '../entities/index.dart';
import 'dart:io';

class PickVideoUseCase {
  final VideoRepository _repository;

  PickVideoUseCase(this._repository);

  Future<VideoMetadata> call() {
    return _repository.pickVideo();
  }
}

class VerifyVideoHashUseCase {
  final VideoRepository _repository;

  VerifyVideoHashUseCase(this._repository);

  Future<bool> call(String localHash, String remoteHash) {
    return _repository.verifyHash(localHash, remoteHash);
  }
}

class ExtractVideoMetadataUseCase {
  final VideoRepository _repository;

  ExtractVideoMetadataUseCase(this._repository);

  Future<VideoMetadata> call(File file) {
    return _repository.extractMetadata(file);
  }
}

class ComputeVideoHashUseCase {
  final VideoRepository _repository;

  ComputeVideoHashUseCase(this._repository);

  Future<String> call(File file) {
    return _repository.computeHash(file);
  }
}