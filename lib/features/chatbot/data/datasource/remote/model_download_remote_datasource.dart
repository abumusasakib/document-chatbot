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

    // Download into a `.part` sibling first, only renaming to the final
    // destination once the transfer is fully complete. This keeps
    // `file.exists()` meaningful to callers (never true for a partial/
    // interrupted download) and lets a retry resume via a Range request
    // instead of discarding already-downloaded bytes and starting over —
    // large model downloads on a slow/flaky connection can easily outlast
    // a single attempt (e.g. a time-limited signed CDN URL), so restarting
    // from zero every time can make the download effectively never finish.
    final partFile = File('${file.path}.part');
    var resumeOffset = await partFile.exists() ? await partFile.length() : 0;

    final displayMessage = message ?? 'Downloading model components...';
    progressCubit.show(message: displayMessage);

    try {
      final apiResult = ApiResult<http.StreamedResponse>();

      final response = await SafeRunner.runSafe(
        () => downloadApi
            .download(
              url,
              headers: resumeOffset > 0 ? {'Range': 'bytes=$resumeOffset-'} : null,
            )
            .catchError((Object e) {
              log('Error during API request for download: $e');
              apiResult.setError(e);
              throw e;
            }),
      );
      if (response != null) {
        apiResult.setData(response);
      }

      final responseData = apiResult.getData;

      if (responseData == null) {
        throw ApiException(statusCode: 500, body: 'Failed to download file: no response');
      }

      // The server may ignore our Range request (e.g. no range support) and
      // return a fresh 200 with the whole file — in that case we must not
      // append onto what we already have, or the file ends up corrupted.
      final isResuming = responseData.statusCode == 206;
      if (!isResuming) {
        resumeOffset = 0;
        if (await partFile.exists()) {
          await partFile.delete();
        }
      }

      if (responseData.statusCode != 200 && responseData.statusCode != 206) {
        final errorMsg = 'Failed to download file: status code ${responseData.statusCode}';
        log(errorMsg);
        throw ApiException(statusCode: responseData.statusCode, body: errorMsg);
      }

      final totalLength = (responseData.contentLength ?? 0) + resumeOffset;
      var bytesReceived = resumeOffset;
      log(
        'Response received. Status: ${responseData.statusCode}, '
        'Resuming from: $resumeOffset, Total length: $totalLength bytes',
      );

      final fileSink = partFile.openWrite(
        mode: isResuming ? FileMode.append : FileMode.write,
      );
      try {
        await for (final chunk in responseData.stream) {
          fileSink.add(chunk);
          bytesReceived += chunk.length;
          if (totalLength > 0) {
            final progress = bytesReceived / totalLength;
            progressCubit.updateProgress(progress, message: displayMessage);
          }
        }
      } finally {
        await fileSink.close();
      }

      // Only now is the file actually complete — move it into place so a
      // half-finished transfer never appears as a ready model to a caller
      // that only checks `file.exists()`.
      await partFile.rename(file.path);
      log('Model component download completed successfully. Total bytes: $bytesReceived');
    } catch (e) {
      log('Exception occurred during model download: $e');
      rethrow;
    } finally {
      progressCubit.hide();
    }
  }
}
