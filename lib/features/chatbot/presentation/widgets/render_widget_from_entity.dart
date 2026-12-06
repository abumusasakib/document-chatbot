import 'package:flutter/material.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/greetings_widgets/greetings_chips_widget.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/greetings_widgets/greetings_text_widget.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/export_chatbot_widget.dart';

import 'package:document_chatbot/features/chatbot/domain/entity/common/chatbot_request_entity.dart';

class RenderWidgetFromEntity<T> extends StatelessWidget {
  const RenderWidgetFromEntity({super.key, required this.entity});
  final T entity;

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      debugPrint(
        'Rendered widget of type ${entity.runtimeType} with height: ${context.size?.height}',
      );
    });

    final current = entity;
    if (current is String) {
      if (current == ChatbotStringRes.kWelcome) {
        return const GreetingsTextWidget();
      } else if (current == ChatbotStringRes.kWelcomeChip) {
        return const GreetingsChipsWidget(padding: greetingsChipsWidgetPadding);
      }
      return const SizedBox();
    } else if (current is LeftLoaderEntity) {
      return const LeftLoaderWidget();
    } else if (current is RightLoaderEntity) {
      return const RightLoaderWidget();
    } else if (current is ChatBotRequestEntity) {
      return EnquiryTextWidget(text: current.message);
    } else if (current is GenericInfoEntity) {
      return GenericInfoTextWidget(
        text: current.genericText,
        citations: current.citations,
        streamController: current.streamController,
      );
    }
    return const SizedBox();
  }
}
