part of 'chatbot_screen_cubit.dart';

class ChatbotScreenState extends Equatable {
  final List<Object> listOfEntity;
  const ChatbotScreenState({
    this.listOfEntity = const [
      ChatbotStringRes.kWelcome,
      ChatbotStringRes.kWelcomeChip,
    ],
  });

  @override
  List<Object?> get props => [listOfEntity];

  ChatbotScreenState copyWith({List<Object>? listOfEntity, bool? ignoring}) {
    return ChatbotScreenState(listOfEntity: listOfEntity ?? this.listOfEntity);
  }
}
