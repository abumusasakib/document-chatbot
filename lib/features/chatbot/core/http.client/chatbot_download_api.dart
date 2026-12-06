import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/core/http_client/api_client.dart';

abstract class ChatBotDownloadApi {
  Future<http.StreamedResponse> download(String url, {Map<String, String>? headers});
}

@LazySingleton(as: ChatBotDownloadApi)
class ChatBotDownloadApiImpl implements ChatBotDownloadApi {
  final ApiClient _apiClient;

  ChatBotDownloadApiImpl(this._apiClient);

  @override
  Future<http.StreamedResponse> download(String url, {Map<String, String>? headers}) async {
    return _apiClient.sendStreamed(url, headers: headers);
  }
}
