# Roadmap

## 0.2 - Usability

- Add a separate filesystem adapter package rather than adding I/O to the core.
- Add a small command-line wrapper that accepts one text file and prints reports.
- Add configurable severity gates for CI callers.

## 0.3 - Rule Authoring

- Add a stable serializable rule schema.
- Add test fixtures for multilingual documentation while retaining explicit,
  deterministic matching behavior.
- Add profile composition helpers for organization-specific checklists.

## Design Guardrails

- The core stays MoonBit-first and portable across MoonBit targets.
- The core stays deterministic, offline, and free of hidden policy calls.
- New rules must return concise messages, repair hints, and inspectable evidence.
