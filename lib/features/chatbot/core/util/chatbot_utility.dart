import 'package:common/common.dart';
import 'package:chatbot/core/utils/utility.dart';

String getFirstLetter(String name) =>
    ' - ${allWordsFirstLetterCapitilize(name).split(" ")[0]}';
String getSuccessFirstLetter(String name) =>
    allWordsFirstLetterCapitilize(name).split(" ")[0];

String generateRecipientId() => dateCreated().toString();
