import '../datasources/local/video_datasource.dart';
import '../../domain/repositories/video_repository.dart';
import '../../domain/entities/index.dart';

class VideoRepositoryImpl implements VideoRepository {
  final VideoDataSource _dataSource;

  VideoRepositoryImpl(this._dataSource);

  @override
  Future<VideoMetadata> pickVideo() {
    return _dataSource.pickVideo();
  }

  @override
  Future<VideoMetadata> extractMetadata(File file) {
    return _dataSource.extractMetadata(file);
  }

  @override
  Future<String> computeHash(File file) {
    return _dataSource.computeHash(file);
  }

  @override
  Future<bool> verifyHash(String localHash, String remoteHash) {
    return Future.value(localHash == remoteHash);
  }
}