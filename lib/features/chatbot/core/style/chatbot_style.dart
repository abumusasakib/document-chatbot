import 'package:flutter/material.dart';
import 'package:document_chatbot/features/chatbot/core/style/chatbot_color.dart';

const accountListItemBorderStyle = Border(
  bottom: BorderSide(width: 0.5, color: ChatbotColor.listSeparatorColor),
);

const accountListContainerDecoration = BoxDecoration(
  color: ChatbotColor.cardColor,
);
const cardShapeBorder = BorderRadius.only(
  bottomRight: Radius.circular(5),
  topRight: Radius.circular(5),
);

const genericCardShapeBorder = BorderRadius.only(
  topRight: Radius.circular(10),
  topLeft: Radius.circular(10),
  bottomRight: Radius.circular(10),
);

const hintsCardShapeBorder = BorderRadius.only(
  topRight: Radius.circular(10),
  bottomRight: Radius.circular(10),
);

const enquiryCardShapeBorder = BorderRadius.only(
  topLeft: Radius.circular(10),
  bottomLeft: Radius.circular(10),
  bottomRight: Radius.circular(10),
);

const chatbotCardShapeBorder = BorderRadius.only(
  topRight: Radius.circular(10),
  topLeft: Radius.circular(0),
  bottomLeft: Radius.circular(10),
  bottomRight: Radius.circular(10),
);

const successCardShapeBorder = BorderRadius.only(
  topRight: Radius.circular(10),
  topLeft: Radius.circular(10),
  bottomLeft: Radius.circular(10),
  bottomRight: Radius.circular(10),
);
const chatCardShapeBorder = BorderRadius.all(Radius.circular(10));

const listContainerTitleStyle = BoxDecoration(
  color: ChatbotColor.kOrange,
  borderRadius: BorderRadius.only(topRight: Radius.circular(5)),
);
const successContainerTitleStyle = BoxDecoration(
  color: ChatbotColor.kSuccessTitleColor,
  borderRadius: BorderRadius.only(topRight: Radius.circular(5)),
);

final textFieldBorder = OutlineInputBorder(
  borderSide: BorderSide.none,
  borderRadius: BorderRadius.circular(70),
);

final textFieldBoxStyle = BoxDecoration(
  borderRadius: BorderRadius.circular(25.75),
  gradient: ChatbotColor.gradientCircularBoxColor,
);
const chipBorderStyle = RoundedRectangleBorder(
  borderRadius: BorderRadius.only(
    topRight: Radius.circular(5),
    bottomRight: Radius.circular(5),
    bottomLeft: Radius.circular(5),
    topLeft: Radius.circular(5),
  ),
);

final listItemBorderStyle = BoxDecoration(
  borderRadius: BorderRadius.circular(5),
  border: Border.all(
    color: ChatbotColor.chipSideColor,
    width: 2,
    style: BorderStyle.solid,
  ),
);

const chipSideStyle = BorderSide(
  color: ChatbotColor.chipSideColor,
  width: 2.0,
  style: BorderStyle.solid,
);

const disableChipSideStyle = BorderSide(
  color: ChatbotColor.disableChipSideColor,
  width: 2.0,
  style: BorderStyle.solid,
);

const cancelChipSideStyle = BorderSide(
  color: ChatbotColor.cancelChipSideColor,
  width: 2.0,
  style: BorderStyle.solid,
);
