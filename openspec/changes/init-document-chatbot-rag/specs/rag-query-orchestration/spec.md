# Spec Delta: rag-query-orchestration

## Purpose
Orchestrates prompt augmentation by combining retrieved document chunks with user questions and generates answers using an on-device LLM.

## ADDED Requirements

### Requirement: Augmented prompt construction
The system SHALL assemble a structured RAG prompt containing retrieved chunk snippets and strict grounding constraints.

#### Scenario: Grounded prompt creation
- **WHEN** top-K chunks are retrieved from the vector store
- **THEN** the system formats the context into numbered citations and prepends system instructions forbidding hallucinations.

### Requirement: Answer synthesis with citations
The system SHALL feed the augmented prompt to the local LLM and generate answers referencing the cited sources.

#### Scenario: Streaming response generation
- **WHEN** the generation prompt is executed
- **THEN** the response streams tokens progressively to the UI with corresponding source document IDs.
