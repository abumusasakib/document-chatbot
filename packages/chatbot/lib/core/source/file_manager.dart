import 'dart:io';

import 'package:path_provider/path_provider.dart';

abstract class FileManager {
  const FileManager();
  Future<String?> getTempFilePath();
}

class FileManagerImpl implements FileManager {
  const FileManagerImpl();

  final recorded = 'recorded';

  @override
  Future<String?> getTempFilePath() async {
    final path = await _getTempPathAtFolder(recorded);
    if (path == null) return null;
    final filename =
        '$path/recording_${DateTime.now().millisecondsSinceEpoch}.wav';

    final file = await File(filename).create(recursive: true);
    return file.path;
  }

  Future<String?> _getTempAppAudioFolderPath() async {
    final appDataPath = (await getTemporaryDirectory()).path;
    final audioFolder = Directory('$appDataPath/audio');
    if (!(await audioFolder.exists())) {
      await audioFolder.create();
    }
    return audioFolder.path;
  }

  Future<String?> _getTempPathAtFolder(String folderName) async {
    final path = await _getTempAppAudioFolderPath();
    if (path == null) return null;
    final filename = '$path/$folderName';
    final dir = Directory(filename);
    if (!await dir.exists()) {
      await dir.create();
    }
    return dir.path;
  }
}
