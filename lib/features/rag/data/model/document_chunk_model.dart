import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:document_chatbot/features/rag/domain/entity/document_chunk_entity.dart';

part 'document_chunk_model.freezed.dart';
part 'document_chunk_model.g.dart';

@freezed
abstract class DocumentChunkModel with _$DocumentChunkModel {
  const DocumentChunkModel._();

  const factory DocumentChunkModel({
    required String id,
    @Default('') String sourcePath,
    @Default('') String documentTitle,
    @Default('') String sectionHeader,
    @Default('') String content,
    @Default(0) int chunkIndex,
    @Default(0) int tokenEstimate,
    List<double>? embedding,
  }) = _DocumentChunkModel;

  factory DocumentChunkModel.fromJson(Map<String, dynamic> json) =>
      _$DocumentChunkModelFromJson(json);

  factory DocumentChunkModel.fromEntity(DocumentChunkEntity entity) {
    return DocumentChunkModel(
      id: entity.id,
      sourcePath: entity.sourcePath,
      documentTitle: entity.documentTitle,
      sectionHeader: entity.sectionHeader,
      content: entity.content,
      chunkIndex: entity.chunkIndex,
      tokenEstimate: entity.tokenEstimate,
      embedding: entity.embedding,
    );
  }

  DocumentChunkEntity toEntity() {
    return DocumentChunkEntity(
      id: id,
      sourcePath: sourcePath,
      documentTitle: documentTitle,
      sectionHeader: sectionHeader,
      content: content,
      chunkIndex: chunkIndex,
      tokenEstimate: tokenEstimate,
      embedding: embedding,
    );
  }
}
