import 'package:chatbot/presentation/controller/i_user_input_listener.dart';
import 'package:chatbot/presentation/controller/user_input_config.dart';

class ChatValue {
  final bool isUserInputEnabled;
  final bool isLoading;
  final bool shouldShowLoadingWidget;
  final IUserInputListener? iUserInputListener;
  final UserInputConfig userInputConfig;

  const ChatValue({
    this.isUserInputEnabled = true,
    this.isLoading = false,
    this.shouldShowLoadingWidget = true,
    this.iUserInputListener,
    this.userInputConfig = const UserInputConfig(),
  });

  ChatValue copyWith({
    bool? isUserInputEnabled,
    bool? isLoading,
    bool? shouldShowLoadingWidget,
    IUserInputListener? iUserInputListener,
    UserInputConfig? userInputConfig,
  }) =>
      ChatValue(
        isUserInputEnabled: isUserInputEnabled ?? this.isUserInputEnabled,
        isLoading: isLoading ?? this.isLoading,
        shouldShowLoadingWidget:
            shouldShowLoadingWidget ?? this.shouldShowLoadingWidget,
        iUserInputListener: iUserInputListener ?? this.iUserInputListener,
        userInputConfig: userInputConfig ?? this.userInputConfig,
      );
}
