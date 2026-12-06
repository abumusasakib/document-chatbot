import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:llm_markdown_renderer/llm_markdown_renderer.dart';
import 'package:document_chatbot/features/rag/domain/entity/rag_response_entity.dart';

part 'generic_info_entity.freezed.dart';

@freezed
abstract class GenericInfoEntity with _$GenericInfoEntity {
  const factory GenericInfoEntity({
    required String recipientId,
    required String genericText,
    @Default(<SearchResultEntity>[]) List<SearchResultEntity> citations,
    MarkdownStreamController? streamController,
  }) = _GenericInfoEntity;
}
