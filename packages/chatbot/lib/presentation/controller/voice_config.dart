class VoiceConfig {
  final Duration maxTime;
  final Duration minTime;
  const VoiceConfig({
    this.maxTime = const Duration(seconds: 30),
    this.minTime = const Duration(seconds: 2),
  });

  VoiceConfig copyWith({
    Duration? maxTime,
    Duration? minTime,
  }) =>
      VoiceConfig(
        maxTime: maxTime ?? this.maxTime,
        minTime: minTime ?? this.minTime,
      );
}
