import 'package:freezed_annotation/freezed_annotation.dart';

part 'audio_model.freezed.dart';
part 'audio_model.g.dart';

@freezed
abstract class AudioModel with _$AudioModel {
  const factory AudioModel({
    required String names,
    required String locations,
    required int dateCreateds,
    required int fileSizes,
    required int durations,
  }) = _AudioModel;

  factory AudioModel.fromJson(Map<String, dynamic> json) =>
      _$AudioModelFromJson(json);
}
