// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_chunk_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DocumentChunkModel _$DocumentChunkModelFromJson(Map<String, dynamic> json) =>
    _DocumentChunkModel(
      id: json['id'] as String,
      sourcePath: json['sourcePath'] as String? ?? '',
      documentTitle: json['documentTitle'] as String? ?? '',
      sectionHeader: json['sectionHeader'] as String? ?? '',
      content: json['content'] as String? ?? '',
      chunkIndex: (json['chunkIndex'] as num?)?.toInt() ?? 0,
      tokenEstimate: (json['tokenEstimate'] as num?)?.toInt() ?? 0,
      embedding: (json['embedding'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
    );

Map<String, dynamic> _$DocumentChunkModelToJson(_DocumentChunkModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sourcePath': instance.sourcePath,
      'documentTitle': instance.documentTitle,
      'sectionHeader': instance.sectionHeader,
      'content': instance.content,
      'chunkIndex': instance.chunkIndex,
      'tokenEstimate': instance.tokenEstimate,
      'embedding': instance.embedding,
    };
