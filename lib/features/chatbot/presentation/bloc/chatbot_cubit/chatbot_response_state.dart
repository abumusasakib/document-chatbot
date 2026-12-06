part of 'chatbot_response_cubit.dart';

@immutable
abstract class ChatBotResponseState extends Equatable {
  const ChatBotResponseState();

  @override
  List<Object?> get props => [];
}

class ChatBotResponseInitial extends ChatBotResponseState {
  @override
  List<Object?> get props => [];
}

class ChatBotResponseLoading extends ChatBotResponseState {
  const ChatBotResponseLoading();

  @override
  List<Object?> get props => [];
}

class ChatBotCancelResponseLoading extends ChatBotResponseState {
  @override
  List<Object?> get props => [];
}

class ChatBotResponseLoaded extends ChatBotResponseState {
  final ChatBotResponseEntity chatBotResponseEntity;
  const ChatBotResponseLoaded(this.chatBotResponseEntity);

  @override
  List<Object?> get props => [chatBotResponseEntity];
}

class ChatBotResponseStreaming extends ChatBotResponseState {
  final ChatBotResponseEntity chatBotResponseEntity;
  final bool isDone;
  const ChatBotResponseStreaming(
    this.chatBotResponseEntity, {
    this.isDone = false,
  });

  @override
  List<Object?> get props => [chatBotResponseEntity, isDone];
}

class ChatBotResponseFailure extends ChatBotResponseState {
  final Failure failure;
  final StackTrace stackTrace;

  const ChatBotResponseFailure(this.failure, this.stackTrace);

  @override
  List<Object?> get props => [failure, stackTrace];
}

