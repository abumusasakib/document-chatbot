part of 'speech_to_text_cubit.dart';

abstract class SpeechToTextState extends Equatable {
  @override
  List<Object> get props => [];
}

class SpeechToTextInitial extends SpeechToTextState {}

class SpeechToTextLoading extends SpeechToTextState {}

class SpeechToTextSuccess extends SpeechToTextState {
  final AudioToTextResponseEntity audioToText;

  SpeechToTextSuccess(this.audioToText);
  @override
  List<Object> get props => [audioToText];
}

class SpeechToTextException extends SpeechToTextState {
  final String message;

  SpeechToTextException({this.message = ChatbotStringRes.somethingWentWrong});
  @override
  List<Object> get props => [message];
}
