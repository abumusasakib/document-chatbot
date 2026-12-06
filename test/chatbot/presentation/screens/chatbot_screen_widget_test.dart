import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_request_entity.dart';
import 'package:document_chatbot/features/chatbot/presentation/screens/chatbot_screen.dart';
import 'package:document_chatbot/features/chatbot/presentation/bloc/chatbot_cubit/chatbot_response_cubit.dart';
import 'package:document_chatbot/features/chatbot/presentation/bloc/speech_to_text_cubit/speech_to_text_cubit.dart';
import 'package:document_chatbot/features/chatbot/presentation/bloc/chatbot_screen_cubit/chatbot_screen_cubit.dart';
import 'package:document_chatbot/features/common/presentation/progress_indicator/progress_indicator_listener_widget.dart';

// Mock classes
class MockChatBotResponseCubit extends MockCubit<ChatBotResponseState>
    implements ChatBotResponseCubit {}

class MockSpeechToTextCubit extends MockCubit<SpeechToTextState>
    implements SpeechToTextCubit {}

class MockChatbotScreenCubit extends MockCubit<ChatbotScreenState>
    implements ChatbotScreenCubit {
  @override
  ScrollController get controller => ScrollController();
}

class MockProgressIndicatorListenerCubit
    extends MockCubit<ProgressIndicatorListenerState>
    implements ProgressIndicatorListenerCubit {}

class FakeChatBotResponseState extends Fake implements ChatBotResponseState {}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class FakeBuildContext extends Fake implements BuildContext {}

class FakeRoute extends Fake implements Route<dynamic> {}

void main() {
  late MockChatBotResponseCubit mockChatBotResponseCubit;
  late MockSpeechToTextCubit mockSpeechToTextCubit;
  late MockChatbotScreenCubit mockChatbotScreenCubit;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockProgressIndicatorListenerCubit mockProgressIndicatorListenerCubit;

  setUpAll(() {
    registerFallbackValue(FakeChatBotResponseState());
    registerFallbackValue(FakeBuildContext());
    registerFallbackValue(FakeRoute());
  });

  setUp(() {
    mockChatBotResponseCubit = MockChatBotResponseCubit();
    mockSpeechToTextCubit = MockSpeechToTextCubit();
    mockChatbotScreenCubit = MockChatbotScreenCubit();
    mockNavigatorObserver = MockNavigatorObserver();
    mockProgressIndicatorListenerCubit = MockProgressIndicatorListenerCubit();

    // Mock initial states
    when(() => mockSpeechToTextCubit.state).thenReturn(SpeechToTextInitial());
    when(() => mockSpeechToTextCubit.stream)
        .thenAnswer((_) => const Stream<SpeechToTextState>.empty());

    when(() => mockProgressIndicatorListenerCubit.state)
        .thenReturn(const ProgressIndicatorListenerState.initial());
    when(() => mockProgressIndicatorListenerCubit.stream)
        .thenAnswer((_) => const Stream<ProgressIndicatorListenerState>.empty());

    when(() => mockChatbotScreenCubit.state).thenReturn(
      const ChatbotScreenState(
        listOfEntity: [
          ChatBotRequestEntity(message: 'Test Message'),
        ],
      ),
    );
    when(() => mockChatbotScreenCubit.stream).thenAnswer(
      (_) => Stream.value(const ChatbotScreenState(listOfEntity: [])),
    );

    // Stub methods for MockChatbotScreenCubit
    when(() => mockChatbotScreenCubit.addEntity(any())).thenAnswer((_) async {});
    when(() => mockChatbotScreenCubit.addTextAndGetResponse(any(), any()))
        .thenAnswer((_) async {});
    when(() => mockChatbotScreenCubit.cancelChatBotRequest(any()))
        .thenAnswer((_) async {});

    // Stub initial states for MockChatBotResponseCubit
    when(() => mockChatBotResponseCubit.state)
        .thenReturn(ChatBotResponseInitial());
    when(() => mockChatBotResponseCubit.stream)
        .thenAnswer((_) => const Stream<ChatBotResponseState>.empty());

    // Stub navigator observer methods
    when(() => mockNavigatorObserver.navigator).thenReturn(null);
    when(() => mockNavigatorObserver.didPush(any(), any())).thenReturn(null);
    when(() => mockNavigatorObserver.didPop(any(), any())).thenReturn(null);
    when(() => mockNavigatorObserver.didChangeTop(any(), any()))
        .thenReturn(null);

    // Stub close methods
    when(() => mockChatBotResponseCubit.close()).thenAnswer((_) async {});
    when(() => mockChatbotScreenCubit.close()).thenAnswer((_) async {});
    when(() => mockSpeechToTextCubit.close()).thenAnswer((_) async {});
    when(() => mockProgressIndicatorListenerCubit.close())
        .thenAnswer((_) async {});
  });

  tearDown(() {
    mockChatbotScreenCubit.close();
    mockChatBotResponseCubit.close();
    mockSpeechToTextCubit.close();
    mockProgressIndicatorListenerCubit.close();
  });

  group('ChatBotScreen PopScope Functionality Tests', () {
    testWidgets(
      'ChatBotScreen validates PopScope functionality: prevents navigation when PopScope blocks it',
      (WidgetTester tester) async {
        TestWidgetsFlutterBinding.ensureInitialized();

        await tester.pumpWidget(
          MultiBlocProvider(
            providers: [
              BlocProvider<ChatBotResponseCubit>.value(
                value: mockChatBotResponseCubit,
              ),
              BlocProvider<SpeechToTextCubit>.value(
                value: mockSpeechToTextCubit,
              ),
              BlocProvider<ChatbotScreenCubit>.value(
                value: mockChatbotScreenCubit,
              ),
              BlocProvider<ProgressIndicatorListenerCubit>.value(
                value: mockProgressIndicatorListenerCubit,
              ),
            ],
            child: MaterialApp(
              home: const ChatBotScreen(),
              navigatorObservers: [mockNavigatorObserver],
            ),
          ),
        );

        await tester.pumpAndSettle();

        // Simulate back button press
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();

        // Verify PopScope prevents navigation by checking ChatBotScreen is still present
        expect(find.byType(ChatBotScreen), findsOneWidget);

        // Assert MockChatbotScreenCubit behavior
        verify(() => mockChatbotScreenCubit.state).called(greaterThan(0));

        expect(
          (mockChatbotScreenCubit.state.listOfEntity.first as ChatBotRequestEntity)
              .message,
          'Test Message',
        );
      },
    );
  });
}
