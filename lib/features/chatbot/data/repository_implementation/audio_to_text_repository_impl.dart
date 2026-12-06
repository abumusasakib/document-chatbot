import 'dart:io';

import 'package:chatbot/domain/entity/audio_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:document_chatbot/core_2/data/repository/repository.dart';
import 'package:common/common.dart';
import 'package:path_provider/path_provider.dart';
import 'package:document_chatbot/features/chatbot/data/model/audio/audio_to_text_response_model.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/audio/audio_to_text_response_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/repository/audio_to_text_repository.dart';
import 'package:chatbot/domain/mapper/audio_mapper.dart';
import 'package:document_chatbot/features/chatbot/mapper/audio/audio_to_text_mapper.dart';
import 'package:document_chatbot/features/chatbot/data/datasource/local/local_speech_processor.dart';
import 'package:document_chatbot/features/chatbot/data/datasource/remote/model_download_remote_datasource.dart';
import 'package:document_chatbot/core/http_client/api_config.dart';
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/features/common/extensions/date_formate_extension.dart';

@LazySingleton(as: AudioToTextRepository)
class AudioToTextRepositoryImpl extends Repository
    implements AudioToTextRepository {
  final AudioMapper _audioMappper;
  final AudioToTextMapper _audioToTextMapper;
  final LocalSpeechProcessor localSpeechProcessor;
  final ModelDownloadRemoteDataSource modelDownloadRemoteDataSource;
  final APIConfig apiConfig;

  AudioToTextRepositoryImpl({
    required AudioMapper audioMappper,
    required AudioToTextMapper audioToTextMapper,
    required this.localSpeechProcessor,
    required this.modelDownloadRemoteDataSource,
    required this.apiConfig,
  }) : _audioMappper = audioMappper,
       _audioToTextMapper = audioToTextMapper;

  @override
  Future<Either<Failure, AudioToTextResponseEntity>> getAudioToText(
    AudioEntity audio,
  ) async {
    return _localSpeech(audio);
  }

  Future<Either<Failure, AudioToTextResponseEntity>> _localSpeech(
    AudioEntity audio,
  ) async {
    try {
      final audioModel = _audioMappper.toModel(audio);
      String text;

      if (audioModel.locations.startsWith('base64:')) {
        // Main preference: sherpa_onnx flow. We need to initialize it and transcribe the bytes in memory.
        if (!localSpeechProcessor.isInitialized) {
          final docDir = await getApplicationDocumentsDirectory();

          final encoderPath = 'speech/encoder.onnx';
          final decoderPath = 'speech/decoder.onnx';
          final joinerPath = 'speech/joiner.onnx';
          final tokensPath = 'speech/tokens.txt';

          final encoderFile = File('${docDir.path}/$encoderPath');
          final decoderFile = File('${docDir.path}/$decoderPath');
          final joinerFile = File('${docDir.path}/$joinerPath');
          final tokensFile = File('${docDir.path}/$tokensPath');

          if (!await encoderFile.exists() ||
              !await decoderFile.exists() ||
              !await joinerFile.exists() ||
              !await tokensFile.exists()) {
            final baseUrl = apiConfig.speechModelBaseUrl;
            final encoderName = 'encoder-epoch-99-avg-1-chunk-16-left-128.onnx';
            final decoderName = 'decoder-epoch-99-avg-1-chunk-16-left-128.onnx';
            final joinerName = 'joiner-epoch-99-avg-1-chunk-16-left-128.onnx';
            final tokensName = 'tokens.txt';

            try {
              if (!await encoderFile.exists()) {
                await modelDownloadRemoteDataSource.downloadFile(
                  '$baseUrl$encoderName',
                  encoderFile,
                  message: 'Downloading Speech Encoder...',
                );
              }
              if (!await decoderFile.exists()) {
                await modelDownloadRemoteDataSource.downloadFile(
                  '$baseUrl$decoderName',
                  decoderFile,
                  message: 'Downloading Speech Decoder...',
                );
              }
              if (!await joinerFile.exists()) {
                await modelDownloadRemoteDataSource.downloadFile(
                  '$baseUrl$joinerName',
                  joinerFile,
                  message: 'Downloading Speech Joiner...',
                );
              }
              if (!await tokensFile.exists()) {
                await modelDownloadRemoteDataSource.downloadFile(
                  '$baseUrl$tokensName',
                  tokensFile,
                  message: 'Downloading Speech Tokens...',
                );
              }
            } catch (e) {
              // Clean up partial downloads to prevent corrupted states
              if (await encoderFile.exists()) await encoderFile.delete();
              if (await decoderFile.exists()) await decoderFile.delete();
              if (await joinerFile.exists()) await joinerFile.delete();
              if (await tokensFile.exists()) await tokensFile.delete();
              rethrow;
            }
          }

          await localSpeechProcessor.initializeRecognizer(
            encoderPath: encoderFile.path,
            decoderPath: decoderFile.path,
            joinerPath: joinerFile.path,
            tokensPath: tokensFile.path,
          );
        }

        text = await localSpeechProcessor.transcribeAudioBytes(audioModel);
      } else {
        // Fallback: SpeechToText was used, the transcription is already in the locations field!
        text = audioModel.locations;
      }
      
      final localResponseModel = AudioToTextResponseModel(
        textResponse: text,
        processingTimes: 0.1,
        similarity: '1.0',
        timestamp: formatYMD(DateTime.now()),
      );
      return Right(_audioToTextMapper.fromModel(localResponseModel));
    } catch (e) {
      return const Left(Failure.unHandled());
    }
  }
}
