import 'package:injectable/injectable.dart';
import 'package:document_chatbot/features/rag/data/model/document_chunk_model.dart';
import 'package:document_chatbot/features/rag/domain/entity/document_chunk_entity.dart';

abstract class DocumentChunkMapper {
  DocumentChunkEntity mapToEntity(DocumentChunkModel model);
  DocumentChunkModel mapToModel(DocumentChunkEntity entity);
}

@LazySingleton(as: DocumentChunkMapper)
class DocumentChunkMapperImpl implements DocumentChunkMapper {
  @override
  DocumentChunkEntity mapToEntity(DocumentChunkModel model) => model.toEntity();

  @override
  DocumentChunkModel mapToModel(DocumentChunkEntity entity) => DocumentChunkModel.fromEntity(entity);
}
