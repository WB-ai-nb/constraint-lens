# Design Notes

Constraint Lens is intentionally small and deterministic.

## Goals

- Keep the core implementation in MoonBit.
- Avoid network and filesystem side effects in the library.
- Make every rule explainable through ids, messages, hints, and evidence.
- Support CI-friendly checks with stable output.
- Keep profiles as ordinary MoonBit values so users can extend them.

## Non-Goals

- Full Markdown parsing.
- Natural-language classification.
- Package publishing automation.
- Pulling private project metadata.

## Architecture

The package is split into four layers:

- `model.mbt`: public data structures and constructors.
- `text.mbt`: line splitting, tokenization, folding, and evidence helpers.
- `engine.mbt`: rule evaluation, scoring, and aggregate stats.
- `profiles.mbt`: reusable rule sets for common project review material.
- `report.mbt`: Markdown and JSON-like output.

## Functional Boundary

Constraint Lens audits supplied text. It does not read files or call external
services. This keeps the library deterministic, portable to wasm targets, and
easy to use inside other MoonBit packages.

## Maintenance Value

The rule model can grow without breaking existing users. Future releases can add
new `RuleKind` variants, file adapters in a separate package, or a stricter
Markdown parser while preserving the current constructors and reports.
