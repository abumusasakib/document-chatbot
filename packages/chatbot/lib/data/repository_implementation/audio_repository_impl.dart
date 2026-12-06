import 'package:chatbot/core/source/file_manager.dart';
import 'package:chatbot/domain/repository/audio_repository.dart';

class AudioRepositoryImpl implements AudioRepository {
  final FileManager _fileManager;

  AudioRepositoryImpl(this._fileManager);
  @override
  Future<String?> getNewAudioPath() => _fileManager.getTempFilePath();
}
