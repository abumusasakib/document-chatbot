import 'package:flutter/foundation.dart';
import 'package:document_chatbot/core/constant/app_constants.dart';

/// Holds the model URL and notifies listeners on change.
class APIConfig extends ChangeNotifier {
  static final APIConfig _instance = APIConfig._internal();
  factory APIConfig() => _instance;
  APIConfig._internal();


  String _llmModelUrl = AppConstants.defaultLlmModelUrl;
  String _speechModelBaseUrl = AppConstants.defaultSpeechModelBaseUrl;

  String get llmModelUrl => _llmModelUrl;
  String get speechModelBaseUrl => _speechModelBaseUrl;

  void setLlmModelUrl(String url) {
    _llmModelUrl = url;
    notifyListeners();
  }

  void setSpeechModelBaseUrl(String url) {
    _speechModelBaseUrl = url;
    notifyListeners();
  }
}
