
# Chatbot speech to text

A library that take voice input and gives text by calling our api. 


## Installation

To install from our git repo go to your project pubspece.yaml

```bash
dev_dependencies:
    chatbot:
        git:
        url: https://gitlab.celloscope.net/celloscope/flutter-packages/chatbot.git
        ref: main
```
    
## Usage/Examples

```javascript
import 'package:chatbot/chat.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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

  @override
  void initState() {
    chatController = ChatController()..setUserInputListener(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Container(
            color: Colors.white30,
            child: Column(
              children: [
                TextButton(
                  child: const Text("Toggle Loading"),
                  onPressed: () {
                    _isLoading = !_isLoading;
                    chatController.setIfLoading(_isLoading);
                    setState(() {});
                  },
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(14.0, 15, 20, 14),
                  child: Text('hello work'),
                ),
                Expanded(
                  child: ChatView(
                    chatController: chatController,
                    // messageTextFieldHintText: 'fdk',
                    // recordBtnOverlayHintText: 'msg input field',
                    itemsBuilder: (chatController) => ListView(
                      children: [
                        _userInput.isNotEmpty
                            ? Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Text("User Typed: $_userInput"),
                              )
                            : const SizedBox(),
                      ],
                    ),
                    loadingWidget: Container(
                      color: Colors.red,
                      height: 50,
                      child: const CircularProgressIndicator(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  @override
  void onSetText(String text) {
    _userInput = text;
    setState(() {});
    print("$text main.dart onSetText()");
  }

  @override
  void onSetVoice(String filePath) {
    print("$filePath main.dart onSetVoice()");
  }

  @override
  void getAudioToText(String text) {
    print("$text main.dart getAudioToText()");
  }

  @override
  void onError(IlisternerError ilisternerError) {
    print(ilisternerError.message);
    print('$ilisternerError hello from main onError()');
  }

  @override
  void onLoading(bool isLoading) {
    print('loading state $isLoading');
  }
}

```

