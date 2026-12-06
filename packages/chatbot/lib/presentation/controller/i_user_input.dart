abstract class IUserInput {
  DateTime get inputCreatedAt;
}

class UserTextInput extends IUserInput {
  final String text;

  UserTextInput({
    required this.text,
  });

  @override
  DateTime get inputCreatedAt => DateTime.now();
}

class UserVoiceInput extends IUserInput {
  final String filePath;

  UserVoiceInput({
    required this.filePath,
  });

  @override
  DateTime get inputCreatedAt => DateTime.now();
}
