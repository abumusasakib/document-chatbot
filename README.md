# document_chatbot

A Flutter app combining document ingestion/retrieval (RAG, local vector
store + an on-device LLM via `llm_llamacpp`), a chat UI with speech-to-text
input, and PDF text extraction.

## Architecture

Clean-architecture-style layering, feature-folder organized under
`lib/features/`, with shared infrastructure in `lib/core/` (network/DI
glue) and `lib/core_2/` (`Failure`/`Mapper`/`Repository` base types).

### The standard feature shape

`rag` and `chatbot` are the two reference features — every new feature
should follow this shape unless it has a concrete reason not to (see
"Documented exceptions" below):

```
<feature>/
  core/di/<feature>_module.dart   # this feature's own injectable @module —
                                   # hand-wired bindings injectable can't
                                   # resolve from a bare constructor alone.
                                   # Picked up automatically by
                                   # injectable_generator wherever it sits
                                   # in the package; no central registration
                                   # needed.
  domain/
    entity/        # plain domain types
    repository/    # abstract repository interfaces
    services/       # an abstraction this feature needs beyond the usual
                      repository/usecase pair (e.g. rag/domain/services'
                      IEmbeddingService/ILlmGenerationService) — optional,
                      only where a feature genuinely has one
    usecase/        # one usecase per feature-level operation
  data/
    datasource/{local,remote}/
    model/          # wire/storage shapes (freezed + json_serializable)
    mapper/         # model <-> entity mappers — always live here, never
                       as a sibling top-level `mapper/` folder (fixed
                       2026-12-06: chatbot's and rag's mappers used to
                       live in `<feature>/mapper/`, split from
                       `chatbot`'s own `data/mapper/` — consolidated so
                       every feature's mappers live in exactly one place)
    repository_implementation/
    services/       # data-layer counterpart to domain/services, when
                       present
  presentation/
    bloc/           # Cubit/Bloc state (folder is named `bloc` even where
                       the actual class is a Cubit, e.g. chatbot's
                       `chatbot_response_cubit`)
    screens/
    widgets/
```

### Documented exceptions — intentional, not accidental

- **`pdf_extractor`** is `data/services` + `domain/services` only — no
  `presentation`, no `repository`/`usecase`. It's a single-responsibility
  utility (extract text from a PDF) consumed directly by `rag`, not a
  feature with its own screen or business workflow to coordinate. Giving
  it an empty `repository`/`usecase`/`presentation` scaffold purely for
  consistency would be structure for its own sake — if it ever grows a
  second concern or its own UI, promote it to the standard shape then.
- **`common`** adds `extensions/` and `resource/` on top of the standard
  layers. It's shared infrastructure every other feature depends on
  (locale persistence, shared widgets, dimension/typography resources),
  not a vertical feature slice — the extra folders hold code with no
  other natural home, not a repository/usecase of their own.

### DI

Every feature owns its own `core/di/<feature>_module.dart` — an
`@module` abstract class with `@lazySingleton` bindings for whatever that
feature needs hand-constructed (an interface bound to a concrete
implementation, a value needing non-default config). `injectable_generator`
scans the whole package for `@module`, so a feature module needs no
separate registration anywhere else — adding a feature's DI bindings is
adding one file, not editing a shared one.
