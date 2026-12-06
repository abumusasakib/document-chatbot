# Spec Delta: vector-storage

## Purpose
Provides persistent local vector storage, indexing, and K-nearest neighbor similarity retrieval using zvec.

## ADDED Requirements

### Requirement: Local vector collection management
The system SHALL create and persist local vector collections using the zvec engine on device storage.

#### Scenario: Insert and persist vector records
- **WHEN** chunks with embeddings and metadata (file path, chunk index, text snippet) are provided
- **THEN** zvec persists them to the local collection with write-ahead logging.

### Requirement: Vector similarity search
The system SHALL perform nearest-neighbor cosine similarity queries against the stored vectors.

#### Scenario: Query top-K similar chunks
- **WHEN** a query embedding vector and integer K are submitted
- **THEN** zvec returns the top-K matching records ordered by similarity score above a minimum threshold.
