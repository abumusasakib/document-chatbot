import 'package:chatbot/chat.dart';
import 'package:chatbot/domain/entity/audio_entity.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chatbot Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Chatbot Home'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> implements IUserInputListener {
  late ChatController chatController;
  String _userInput = '';
  bool _isLoading = false;
  AudioEntity userInputAudio = const AudioEntity(
    name: '',
    location: '',
    dateCreated: 1,
    fileSize: 1,
    duration: 0,
  );

  @override
  void initState() {
    chatController = ChatController()..setUserInputListener(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ChatView(
                chatController: chatController,
                messageTextFieldHintText: 'Type a message...',
                recordBtnOverlayHintText: 'Hold to record...',
                swipeText: 'Slide to cancel',
                swipeTextStyle: const TextStyle(
                  color: Colors.redAccent,
                  fontSize: 14,
                ),
                messageTextFieldHintTextStyle: const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
                itemsBuilder: (chatController) => ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    if (_userInput.isNotEmpty)
                      Card(
                        color: Colors.blue.shade50,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            "User Typed: $_userInput",
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                  ],
                ),
                loadingWidget: const LoadingCircleAnimationWidget(height: 16),
                snackBarHintTextStyle: const TextStyle(
                  color: Colors.black87,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: FilledButton.icon(
                onPressed: () {
                  setState(() {
                    _isLoading = !_isLoading;
                  });
                  chatController.setIfLoading(_isLoading);
                },
                icon: Icon(_isLoading
                    ? Icons.stop_circle_outlined
                    : Icons.play_circle_fill),
                label: Text(_isLoading ? 'Stop Loading' : 'Start Loading'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onSetText(String text) {
    _userInput = text;
    setState(() {});
    debugPrint("onSetText(): $text");
  }

  @override
  void onSetVoice(String filePath) {
    debugPrint("onSetVoice(): $filePath");
  }

  @override
  void onError(IlisternerError ilisternerError) {
    _userInput = ilisternerError.message;
    setState(() {});
    debugPrint("onError(): ${ilisternerError.message}");
  }

  @override
  void onLoading(bool isLoading) {
    debugPrint('onLoading(): $isLoading');
  }

  @override
  void getAudio(AudioEntity audioEntity) {
    userInputAudio = audioEntity;
    setState(() {});
    debugPrint("getAudio(): $audioEntity");
  }
}
