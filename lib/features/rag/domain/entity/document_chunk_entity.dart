import 'package:freezed_annotation/freezed_annotation.dart';

part 'document_chunk_entity.freezed.dart';

@freezed
abstract class DocumentChunkEntity with _$DocumentChunkEntity {
  const factory DocumentChunkEntity({
    required String id,
    required String sourcePath,
    required String documentTitle,
    required String sectionHeader,
    required String content,
    required int chunkIndex,
    required int tokenEstimate,
    List<double>? embedding,
  }) = _DocumentChunkEntity;
}
