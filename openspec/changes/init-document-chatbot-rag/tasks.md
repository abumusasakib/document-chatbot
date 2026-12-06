# Tasks: On-Device Document RAG Chatbot

## 1. Project Initialization & Architecture Setup

- [x] 1.1 Create Flutter project structure using standard multi-tier Clean Architecture (`lib/core`, `lib/features/chat`, `lib/features/documents`, `lib/features/rag`). Verify structure with `flutter analyze`.
- [x] 1.2 Configure `pubspec.yaml` with required dependencies: `zvec`, `flutter_bloc`, `get_it`, `path_provider`, and UI styling packages. Verify dependencies resolve via `flutter pub get`.
- [x] 1.3 Setup dependency injection container and service locator with `get_it`. Verify locator registers without runtime exceptions.

## 2. Document Ingestion & Chunking Pipeline

- [x] 2.1 Implement `MarkdownDocumentParser` that reads `.md` and `.txt` files from local asset or storage paths, extracting headings and content blocks. Verify via unit test.
- [x] 2.2 Implement `TextChunker` with sliding token windows (target ~512 tokens with 50-token overlap) preserving document metadata. Verify chunk boundaries and metadata preservation via unit tests.
- [x] 2.3 Create ingestion service that reads the knowledge base files from `SharedContext` and `CloudCampBD-MCP`. Verify that sample files parse into valid chunk lists.

## 3. On-Device Embedding with EmbeddingGemma

- [x] 3.1 Setup on-device embedding runtime (`EmbeddingGemma` LiteRT / MediaPipe `.task` or `.tflite` model runner) under `lib/features/rag/data/embeddings/`. Verify model loads into memory without errors.
- [x] 3.2 Implement embedding generation service supporting document and query prefix formatting (`search_document:` vs `search_query:`). Verify vector output dimensions match model specification.
- [x] 3.3 Add background isolate execution for batch embedding to prevent UI blocking during large document processing. Verify progress notifications.

## 4. Local Vector Database Integration with zvec

- [x] 4.1 Initialize `zvec` collection instance in the app documents directory with vector dimension matching EmbeddingGemma. Verify database file creation.
- [x] 4.2 Implement vector insertion and indexing of document chunks with metadata (source path, header, chunk content). Verify write operations and index persistence.
- [x] 4.3 Implement KNN vector similarity search with cosine distance metric and threshold filtering. Verify top-K retrieval accuracy against known query terms.

## 5. RAG Prompt Assembly & On-Device Generation

- [x] 5.1 Implement `RagPromptBuilder` that formats retrieved chunks into a grounded context prompt with source identifiers. Verify prompt structure and system prompt constraints.
- [x] 5.2 Integrate the on-device LLM generation service to accept augmented prompts and stream response tokens. Verify token streaming callback.
- [x] 5.3 Implement RAG orchestration coordinator coordinating: Query -> Embed -> Search in zvec -> Augment -> Stream generation. Verify full end-to-end inference flow.

## 6. Chat UI & Citations

- [x] 6.1 Create Chat BLoC (`ChatBloc`, `ChatEvent`, `ChatState`) managing messages, loading/streaming state, and active citations. Verify state transitions with bloc tests.
- [x] 6.2 Build Flutter chat screen with message bubble list, user input bar, and streaming token animation styled similarly to `chatbot-mobile`.
- [x] 6.3 Implement interactive citation source pills on assistant messages that open a bottom sheet displaying the source document excerpt and similarity score.
- [x] 6.4 Add a Document Knowledge Base drawer/screen displaying indexed files, chunk counts, and an "Index New Documents" trigger.

## 7. Verification & End-to-End Testing

- [x] 7.1 Verify end-to-end question answering against sample questions from `SharedContext` and `CloudCampBD-MCP` markdown files.
- [x] 7.2 Run static code analysis (`flutter analyze`) and ensure all tests pass.
