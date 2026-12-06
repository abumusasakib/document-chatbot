import 'package:chatbot/domain/entity/audio_entity.dart';

abstract class IUserInputListener {
  void onSetText(String text);
  void onSetVoice(String filePath);
  void getAudio(AudioEntity audioEntity);
  void onError(IlisternerError ilisternerError);
  void onLoading(bool isLoading);
}

class IlisternerError {
  final String message;
  final IlistenerErrorType listenerErrorType;
  IlisternerError({
    required this.message,
    required this.listenerErrorType,
  });

  IlisternerError copyWith({
    String? message,
    IlistenerErrorType? listenerErrorType,
  }) {
    return IlisternerError(
      message: message ?? this.message,
      listenerErrorType: listenerErrorType ?? this.listenerErrorType,
    );
  }
}

enum IlistenerErrorType {
  onSetText,
  onSetVoice,
}
