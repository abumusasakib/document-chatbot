import 'package:equatable/equatable.dart';

class AudioEntity extends Equatable {
  final String name;
  final String location;
  final int dateCreated;
  final int fileSize;
  final int duration;
  const AudioEntity({
    required this.name,
    required this.location,
    required this.dateCreated,
    required this.fileSize,
    required this.duration,
  });
  @override
  List<Object?> get props => [name, location];
}
