import 'package:chatbot/data/model/audio_model.dart';
import 'package:chatbot/domain/entity/audio_entity.dart';
import 'package:chatbot/domain/mapper/audio_mapper.dart';

class AudioMapperImpl extends AudioMapper {
  AudioMapperImpl() : super();

  @override
  AudioEntity fromModel(AudioModel audioModel) {
    final audioEntity = AudioEntity(
        name: audioModel.names,
        location: audioModel.locations,
        dateCreated: audioModel.dateCreateds,
        fileSize: audioModel.fileSizes,
        duration: audioModel.durations);
    return audioEntity;
  }

  @override
  AudioModel toModel(AudioEntity audioEntity) {
    final audioModel = AudioModel(
        fileSizes: audioEntity.fileSize,
        locations: audioEntity.location,
        durations: audioEntity.duration,
        dateCreateds: audioEntity.dateCreated,
        names: audioEntity.name);
    audioModel.locations = audioEntity.location;
    return audioModel;
  }
}
