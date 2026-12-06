import 'package:freezed_annotation/freezed_annotation.dart';
import 'document_chunk_entity.dart';

part 'rag_response_entity.freezed.dart';

@freezed
abstract class RagResponseEntity with _$RagResponseEntity {
  const factory RagResponseEntity({
    required String answer,
    required List<SearchResultEntity> citations,
  }) = _RagResponseEntity;
}

@freezed
abstract class SearchResultEntity with _$SearchResultEntity {
  const factory SearchResultEntity({
    required DocumentChunkEntity chunk,
    required double score,
  }) = _SearchResultEntity;
}
