# Proposal: On-Device Document RAG Chatbot

## Why
Users need an offline, privacy-first mobile chatbot capable of answering questions grounded in their local documents (`SharedContext`, `CloudCampBD-MCP`, and other ingested Markdown/PDF knowledge bases). By executing embedding generation (`EmbeddingGemma`) and vector similarity search (`zvec`) fully on-device, queries and sensitive knowledge remain entirely on the local device without external cloud dependencies or latency.

## What Changes
- Scaffold a clean, modular Flutter mobile application inspired by the architecture in `chatbot-mobile`.
- Ingest and chunk local markdown/text knowledge documents (from `SharedContext` and `CloudCampBD-MCP`).
- Generate vector embeddings locally using Google's on-device `EmbeddingGemma` model.
- Store, index, and query chunk embeddings using the in-process `zvec` vector database with hybrid search capabilities.
- Integrate an on-device language model generation pipeline (using `llm_llamacpp` or LiteRT/Gemma) to answer user questions augmented with retrieved context.
- Provide a responsive chat UI with document management, source citation pills, and knowledge base sync status.

## Capabilities

### New Capabilities
- `document-ingestion`: Parsing, markdown header chunking, metadata extraction, and batching of local documents.
- `on-device-embedding`: Local embedding generation pipeline running Google's `EmbeddingGemma` model.
- `vector-storage`: Local in-process vector storage, indexing, and similarity retrieval powered by `zvec`.
- `rag-query-orchestration`: Prompt augmentation, context assembly, similarity threshold filtering, and LLM answer generation with source attribution.
- `chat-ui`: Conversational interface showing streaming responses, citations, document ingestion triggers, and retrieval confidence.

### Modified Capabilities
- None (greenfield application).

## Impact
- **New Flutter App**: Generated in `document-chatbot/`.
- **Dependencies**: `zvec`, `flutter_gemma_embedder` / `flutter_edge_ai_mediapipe` or LiteRT, `llm_llamacpp`, `flutter_bloc`, `path_provider`, `get_it`.
- **Hardware/Platform**: Android / iOS on-device NPU/GPU/CPU inference.
