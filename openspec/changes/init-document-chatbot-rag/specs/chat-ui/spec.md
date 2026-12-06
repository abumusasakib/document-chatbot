# Spec Delta: chat-ui

## Purpose
Renders an intuitive, interactive mobile chat interface showing streaming LLM responses, source citations, and document management.

## ADDED Requirements

### Requirement: Interactive conversation display
The system SHALL present messages in chronological order with distinct sender styling and streaming output indicators.

#### Scenario: Display streaming assistant response
- **WHEN** the model generates tokens
- **THEN** the chat interface updates dynamically and smoothly scrolls to keep latest content visible.

### Requirement: Source document citation inspection
The system SHALL display interactive pills for retrieved context sources used in the answer.

#### Scenario: Tap citation pill
- **WHEN** a user taps a source pill on an assistant message
- **THEN** a bottom sheet opens displaying the original document name, chunk excerpt, and similarity confidence.
