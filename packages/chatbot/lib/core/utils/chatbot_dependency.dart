import 'package:chatbot/core/source/file_manager.dart';
import 'package:chatbot/data/repository_implementation/audio_repository_impl.dart';
import 'package:chatbot/domain/repository/audio_repository.dart';

class ChatbotDependency {
  ChatbotDependency._internal();
  static final _singleton = ChatbotDependency._internal();
  factory ChatbotDependency() => _singleton;

  //data
  static FileManager get _fileManager => const FileManagerImpl();

  //repo
  static AudioRepository get audioRepository =>
      AudioRepositoryImpl(_fileManager);


}
