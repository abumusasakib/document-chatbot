import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:document_chatbot/features/chatbot/core/http.client/chatbot_download_api.dart';
import 'package:document_chatbot/features/common/presentation/progress_indicator/progress_indicator_listener_widget.dart';
import 'package:document_chatbot/core/util/safe_runner.dart';
import 'package:document_chatbot/core_2/data/api_client/api_result.dart';

import 'package:injectable/injectable.dart';
import 'package:document_chatbot/core/exception/api_exception.dart';

abstract class ModelDownloadRemoteDataSource {
  Future<void> downloadFile(String url, File file, {String? message});
}

@LazySingleton(as: ModelDownloadRemoteDataSource)
class ModelDownloadRemoteDataSourceImpl implements ModelDownloadRemoteDataSource {
  final ChatBotDownloadApi downloadApi;
  final ProgressIndicatorListenerCubit progressCubit;

  ModelDownloadRemoteDataSourceImpl({
    required this.downloadApi,
    required this.progressCubit,
  });

  @override
  Future<void> downloadFile(String url, File file, {String? message}) async {
    log('Starting model component download. URL: $url, Destination: ${file.path}');
    await file.parent.create(recursive: true);
    
    final displayMessage = message ?? 'Downloading model components...';
    progressCubit.show(message: displayMessage);
    
    try {
      final apiResult = ApiResult<http.StreamedResponse>();
      
      final response = await SafeRunner.runSafe(
        () => downloadApi.download(url).catchError((Object e) {
          log('Error during API request for download: $e');
          apiResult.setError(e);
          throw e;
        }),
      );
      if (response != null) {
        apiResult.setData(response);
      }

      final responseData = apiResult.getData;

      if (responseData == null || responseData.statusCode != 200) {
        final errorMsg = 'Failed to download file: status code ${responseData?.statusCode}';
        log(errorMsg);
        throw ApiException(statusCode: responseData?.statusCode ?? 500, body: errorMsg);
      }
      
      final contentLength = responseData.contentLength ?? 0;
      var bytesReceived = 0;
      log('Response received. Status: ${responseData.statusCode}, Content length: $contentLength bytes');
      
      final fileSink = file.openWrite();
      try {
        await for (final chunk in responseData.stream) {
          fileSink.add(chunk);
          bytesReceived += chunk.length;
          if (contentLength > 0) {
            final progress = bytesReceived / contentLength;
            progressCubit.updateProgress(progress, message: displayMessage);
          }
        }
      } finally {
        await fileSink.close();
      }
      log('Model component download completed successfully. Total bytes: $bytesReceived');
    } catch (e) {
      log('Exception occurred during model download: $e');
      rethrow;
    } finally {
      progressCubit.hide();
    }
  }
}
