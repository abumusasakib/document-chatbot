import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:sherpa_onnx/sherpa_onnx.dart' as sherpa;
import 'package:chatbot/data/model/audio_model.dart';
import 'package:document_chatbot/core/exception/exceptions.dart';

abstract class LocalSpeechProcessor {
  bool get isInitialized;

  Future<void> initializeRecognizer({
    required String encoderPath,
    required String decoderPath,
    required String joinerPath,
    required String tokensPath,
  });

  Future<String> transcribeAudioBytes(AudioModel audio);
}

@LazySingleton(as: LocalSpeechProcessor)
class LocalSpeechProcessorImpl implements LocalSpeechProcessor {
  sherpa.OnlineRecognizer? _recognizer;
  bool _isInitialized = false;

  @override
  bool get isInitialized => _isInitialized;

  @override
  Future<void> initializeRecognizer({
    required String encoderPath,
    required String decoderPath,
    required String joinerPath,
    required String tokensPath,
  }) async {
    if (_isInitialized) return;

    try {
      final encoderFile = File(encoderPath);
      final decoderFile = File(decoderPath);
      final joinerFile = File(joinerPath);
      final tokensFile = File(tokensPath);

      if (!await encoderFile.exists() ||
          !await decoderFile.exists() ||
          !await joinerFile.exists() ||
          !await tokensFile.exists()) {
        throw LocalModelNotInitializedException("Speech model components not found locally.");
      }

      String provider = 'cpu';
      if (!kIsWeb) {
        if (defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.macOS) {
          provider = 'coreml';
        } else {
          final env = Platform.environment;
          if (env.containsKey('CUDA_PATH') || env.containsKey('CUDA_VISIBLE_DEVICES')) {
            provider = 'cuda';
          }
        }
      }

      final modelConfig = sherpa.OnlineRecognizerConfig(
        model: sherpa.OnlineModelConfig(
          transducer: sherpa.OnlineTransducerModelConfig(
            encoder: encoderFile.path,
            decoder: decoderFile.path,
            joiner: joinerFile.path,
          ),
          tokens: tokensFile.path,
          numThreads: 4,
          provider: provider,
        ),
      );

      sherpa.initBindings();
      _recognizer = sherpa.OnlineRecognizer(modelConfig);
      _isInitialized = true;
      log("Offline Speech Recognizer initialized successfully with provider: $provider");
    } catch (e) {
      log("Error initializing sherpa_onnx offline recognizer: $e");
      _isInitialized = false;
      rethrow;
    }
  }

  @override
  Future<String> transcribeAudioBytes(AudioModel audio) async {
    if (!_isInitialized || _recognizer == null) {
      throw LocalModelNotInitializedException("Speech Recognizer is not initialized");
    }

    Uint8List bytes;
    bool isRawPcm = false;

    try {
      if (audio.locations.startsWith('base64:')) {
        bytes = base64Decode(audio.locations.substring(7));
        isRawPcm = true;
        log("Decoded base64 PCM size: ${bytes.length} bytes");
      } else {
        final file = File(audio.locations);
        if (!await file.exists()) {
          throw FileSystemException("Audio file not found", audio.locations);
        }
        bytes = await file.readAsBytes();
        log("WAV file size: ${bytes.length} bytes, path: ${audio.locations}");
      }
    } catch (e) {
      log("Error reading audio data source: $e");
      throw LocalModelExecutionException("Failed to read audio source: $e");
    }

    if (bytes.length < 12 && !isRawPcm) {
      log("Error: File too small to be a valid WAV.");
      return "";
    }

    Int16List wavData;
    if (isRawPcm) {
      wavData = Int16List.view(bytes.buffer, bytes.offsetInBytes, bytes.lengthInBytes ~/ 2);
    } else {
      // Walk WAV chunks properly to find 'data' chunk.
      // WAV format: 'RIFF' (4) + file_size (4) + 'WAVE' (4), then chunks.
      // Each chunk: chunk_id (4) + chunk_size (4) + chunk_data (chunk_size bytes).
      int dataOffset = -1;
      int offset = 12; // skip RIFF header
      while (offset + 8 <= bytes.length) {
        final id = String.fromCharCodes(bytes.sublist(offset, offset + 4));
        final size = ByteData.sublistView(bytes, offset + 4, offset + 8)
            .getUint32(0, Endian.little);
        if (id == 'data') {
          dataOffset = offset + 8;
          break;
        }
        offset += 8 + size;
        if (size.isOdd) offset++; // word-align
      }

      if (dataOffset == -1 || dataOffset >= bytes.length) {
        log("Error: Invalid WAV format — 'data' chunk not found. (scanned to offset $offset)");
        return "";
      }

      log("WAV 'data' chunk found at offset $dataOffset");
      final pcmData = bytes.sublist(dataOffset);
      wavData = Int16List.view(pcmData.buffer, pcmData.offsetInBytes, pcmData.lengthInBytes ~/ 2);
    }

    final samples = Float32List(wavData.length);
    for (int i = 0; i < wavData.length; i++) {
      samples[i] = wavData[i] / 32768.0;
    }

    log("Audio samples: ${samples.length} (~${(samples.length / 16000).toStringAsFixed(2)}s at 16kHz)");

    if (samples.length < 800) {
      log("Warning: Audio samples count (${samples.length}) is too short.");
      return "";
    }

    final stream = _recognizer!.createStream();
    try {
      stream.acceptWaveform(samples: samples, sampleRate: 16000);

      // Signal end-of-audio so the streaming model flushes its internal buffers.
      // Without this call, the OnlineRecognizer never emits tokens for
      // pre-recorded audio and getResult() always returns an empty string.
      stream.inputFinished();

      // Decode all pending frames (the recognizer processes in chunks).
      while (_recognizer!.isReady(stream)) {
        _recognizer!.decode(stream);
      }

      final result = _recognizer!.getResult(stream);
      log("Transcription result: '${result.text}'");
      return result.text;
    } catch (e) {
      log("Error during audio transcription: $e");
      throw LocalModelExecutionException("Speech processor transcription failed: $e");
    } finally {
      stream.free();
    }
  }
}
