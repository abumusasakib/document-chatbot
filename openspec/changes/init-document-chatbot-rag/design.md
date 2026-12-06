# Technical Design: On-Device Document RAG Chatbot

## Context
See `proposal.md` for background and motivation. The application will run on mobile devices (Android/iOS) completely on-device, mimicking the UI and state management patterns established in `chatbot-mobile` (BLoC + GetIt + Clean Architecture). It introduces a local Retrieval-Augmented Generation (RAG) engine where text embeddings and vector indexing happen locally using `EmbeddingGemma` and `zvec`.

## Goals / Non-Goals

**Goals:**
- Provide zero-cloud, 100% private semantic search and chat over user documents.
- Support markdown chunking with header and token window overlaps.
- Use `zvec` for persistent local vector indexing, metadata filtering, and cosine similarity lookup.
- Execute Google's `EmbeddingGemma` locally via LiteRT / MediaPipe / TFLite delegate.
- Integrate with on-device LLM generation (using `llm_llamacpp` GGUF runner or LiteRT Gemma) for synthesis.
- Provide source attribution / citation references for retrieved document chunks.

**Non-Goals:**
- Cloud sync or external SaaS vector database connectivity (e.g. Pinecone/Milvus).
- Heavy OCR processing for scanned image-only PDFs in V1 (focus is on markdown/plain text and structured PDF text).

## Decisions

### 1. Vector Database: `zvec` (FFI In-Process)
- **Rationale**: `zvec` provides an in-process, zero-IPC C++ vector database wrapped with Dart FFI. It provides native persistence (WAL), metadata filtering, and hybrid FTS search.
- **Alternatives Considered**: 
  - `sqlite-vec`: Viable, but requires manual compilation/loading of C extensions across Android/iOS.
  - `ObjectBox`: Proprietary sync engine, less specialized for vector-only similarity indexing.

### 2. Embedding Model: Google `EmbeddingGemma`
- **Model Variant**: EmbeddingGemma (or EmbeddingGemma 2 with Matryoshka dimensions: 256, 512, or 768).
- **Runtime**: LiteRT / MediaPipe task runner or `flutter_gemma_embedder` (`.tflite` / `.task`).
- **Prompt Prefixing**: Apply asymmetric query and document prefixes (`search_document: <chunk>` vs. `search_query: <question>`) as recommended by the EmbeddingGemma specification to maximize cosine similarity accuracy.

### 3. Architecture & State Management
- **Pattern**: Layered Clean Architecture (Data -> Domain -> Presentation) with `flutter_bloc` and `get_it` dependency injection.
- **Isolate Offloading**: Chunking, tokenization, and vector serialization run on Flutter background isolates to prevent UI frame drops.

## Data Flow Pipeline

```mermaid
flowchart TD
    Doc[Markdown/Text Documents] --> Chunker[Semantic / Header Chunker]
    Chunker --> Embedder["EmbeddingGemma (On-Device LiteRT/MediaPipe)"]
    Embedder --> ZVec[("zvec Local Vector Store")]
    
    Query[User Chat Query] --> QueryEmbed["EmbeddingGemma (Prefix: 'search_query: ')"]
    QueryEmbed --> ZVecSearch["zvec KNN Search (Top-K)"]
    ZVec --> ZVecSearch
    ZVecSearch --> ContextAssembler[RAG Prompt Context Assembler]
    ContextAssembler --> LLMGen["On-Device LLM (llm_llamacpp / Gemma)"]
    LLMGen --> ChatUI[Chat UI with Citations & Source Pills]
```

## Risks / Trade-offs

- **[Model Memory Footprint]** → *Mitigation*: Use quantized versions (e.g., Q4_K_M or INT8/FP16) of EmbeddingGemma and small Gemma models (2B/270M) to keep total RAM consumption below 2.5 GB on mobile devices.
- **[Native Compilation / FFI on Android]** → *Mitigation*: Ensure `minSdkVersion 24+` and `ndk` toolchain configured properly for `zvec` FFI bindings.
- **[Long Document Ingestion Time]** → *Mitigation*: Run ingestion in a background isolate with a progress bar and save batch embeddings incrementally into `zvec`.
