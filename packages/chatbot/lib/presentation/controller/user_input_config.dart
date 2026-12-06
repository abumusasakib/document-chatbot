import 'package:chatbot/presentation/controller/attachment_config.dart';
import 'package:chatbot/presentation/controller/keyboard_config.dart';
import 'package:chatbot/presentation/controller/voice_config.dart';

class UserInputConfig {
  final IKeyboardConfig iKeyboardConfig;
  final AttachmentConfig attachmentConfig;
  final VoiceConfig voiceConfig;

  const UserInputConfig({
    this.iKeyboardConfig = const AllKeyboardConfig(),
    this.attachmentConfig = const AttachmentConfig(),
    this.voiceConfig = const VoiceConfig(),
  });

  UserInputConfig copyWith({
    IKeyboardConfig? iKeyboardConfig,
    AttachmentConfig? attachmentConfig,
    VoiceConfig? voiceConfig,
  }) =>
      UserInputConfig(
        iKeyboardConfig: iKeyboardConfig ?? this.iKeyboardConfig,
        attachmentConfig: attachmentConfig ?? this.attachmentConfig,
        voiceConfig: voiceConfig ?? this.voiceConfig,
      );
}
