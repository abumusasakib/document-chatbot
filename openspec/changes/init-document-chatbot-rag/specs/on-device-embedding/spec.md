# Spec Delta: on-device-embedding

## Purpose
Generates high-dimensional semantic vector embeddings directly on-device using Google's EmbeddingGemma model.

## ADDED Requirements

### Requirement: On-device text embedding generation
The system SHALL accept text chunks or search queries and produce fixed-dimension vector embeddings entirely on-device without internet access.

#### Scenario: Generate document chunk embedding
- **WHEN** a text chunk is processed for storage
- **THEN** the model generates a normalized vector using the document prefix format.

#### Scenario: Generate user query embedding
- **WHEN** a user enters a search or question query
- **THEN** the model generates a normalized vector using the retrieval query prefix format.
