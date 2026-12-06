import 'dart:convert';

class AudioModel {
  final String names;
  String locations;
  final int dateCreateds;
  final int fileSizes;
  final int durations;
  AudioModel({
    required this.names,
    required this.locations,
    required this.dateCreateds,
    required this.fileSizes,
    required this.durations
  });

  Map<String, dynamic> toMap() {
    return {
      'name': names,
      'location': locations,
      'dateCreated': dateCreateds,
      'fileSize': fileSizes,
      'duration': durations,
    };
  }

  factory AudioModel.fromMap(Map<String, dynamic> map) {
    return AudioModel(
      names: map['name'],
      locations: map['location'],
      dateCreateds: map['dateCreated'],
      fileSizes: map['fileSize'],
      durations: map['duration'],
    );
  }

  String toJson() => json.encode(toMap());

  factory AudioModel.fromJson(String source) =>
      AudioModel.fromMap(json.decode(source));
}
