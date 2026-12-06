# Spec Delta: document-ingestion

## Purpose
Parses local markdown and text documents, splits content into semantic chunks, and extracts file metadata for vectorization.

## ADDED Requirements

### Requirement: Document parsing and chunking
The system SHALL ingest text and markdown files and break them into overlapping text chunks suitable for embedding models.

#### Scenario: Parse and chunk markdown document
- **WHEN** a markdown file with headings and paragraphs is provided
- **THEN** the system parses the document into text chunks of at most 512 tokens with 50-token overlaps, retaining heading metadata.

#### Scenario: Empty or unreadable file
- **WHEN** a zero-byte or corrupt file is selected
- **THEN** the system flags the file with an ingestion warning and skips processing without crashing.
