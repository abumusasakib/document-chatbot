import 'package:chatbot/domain/entity/audio_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/features/chatbot/domain/entity/audio/audio_to_text_response_entity.dart';
import 'package:document_chatbot/features/chatbot/domain/usecase/get_audio_to_text.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/export_chatbot_widget.dart';

part 'speech_to_text_state.dart';

@injectable
class SpeechToTextCubit extends Cubit<SpeechToTextState> {
  SpeechToTextCubit(this._getTextUC) : super(SpeechToTextInitial());

  final GetAudioToTextUC _getTextUC;

  Future<void> getText(AudioEntity audio) async {
    emit(SpeechToTextLoading());
    final audioToText = await _getTextUC.getAudioToText(audio);
    return audioToText.fold((failure) {
      log(failure.toString(), name: "failure SpeechToText");
      emit(
        SpeechToTextException(
          message: ChatbotStringRes.couldNotConnectToServer,
        ),
      );
    }, (r) => emit(SpeechToTextSuccess(r)));
  }

  Future<void> reset() async {
    emit(SpeechToTextInitial());
  }
}
