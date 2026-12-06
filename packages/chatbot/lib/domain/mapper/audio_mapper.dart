import 'package:chatbot/data/model/audio_model.dart';
import 'package:chatbot/domain/entity/audio_entity.dart';

abstract class AudioMapper {
  AudioEntity fromModel(AudioModel audioModel);
  AudioModel toModel(AudioEntity audioEntity);
}
