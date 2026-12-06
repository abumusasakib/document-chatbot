import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document_chatbot/lang/localization_extension.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/export_chatbot_widget.dart';
import 'package:document_chatbot/features/chatbot/presentation/widgets/common_widgets/chatbot_general_chip_widget.dart';

class GreetingsChipsWidget extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  const GreetingsChipsWidget({super.key, required this.padding});

  @override
  Widget build(BuildContext context) {
    var whoAreYouPayload = context.tr.whoAreYou;
    var whatCanYouDoPayload = context.tr.whatCanYouDo;
    return Padding(
      padding: padding,
      child: Wrap(
        spacing: chipsSpacing,
        children: [
          ChatbotGeneralChipWidget(
            title: context.tr.whoAreYou,
            onTap: () => onTapEvent(whoAreYouPayload, context),
            shape: chipBorderStyle,
            side: chipSideStyle,
            textStyle: chipTextNewStyle,
            backgroundColor: ChatbotColor.backgroundColor,
            padding: chipWidgetPadding,
          ),
          ChatbotGeneralChipWidget(
            title: context.tr.whatCanYouDo,
            onTap: () => onTapEvent(whatCanYouDoPayload, context),
            shape: chipBorderStyle,
            side: chipSideStyle,
            textStyle: chipTextNewStyle,
            backgroundColor: ChatbotColor.backgroundColor,
            padding: chipWidgetPadding,
          ),
        ],
      ),
    );
  }

  void onTapEvent(String text, BuildContext context) async {
    context.read<ChatbotScreenCubit>().addTextAndGetResponse(text, context);
  }
}
