# Project Record

Date: 2026-08-10

## Work Items

- CL-001: Build a MoonBit-first deterministic text audit engine.
- CL-002: Add reviewer-friendly Markdown and JSON-like reports.
- CL-003: Add acceptance, release-note, and application profiles.
- CL-004: Add runnable example and focused MoonBit tests.
- CL-005: Add README, API notes, design notes, changelog, release process,
  third-party license notes, issue templates, and CI workflow.

## Traceability

- Source implementation: `model.mbt`, `text.mbt`, `engine.mbt`,
  `profiles.mbt`, and `report.mbt`.
- Runnable example: `cmd/main/main.mbt`.
- Test suite: `constraint_lens_wbtest.mbt`.
- CI workflow: `.github/workflows/ci.yml`.
- Release notes: `CHANGELOG.md`.
- Design rationale: `docs/DESIGN.md` and `docs/DECISIONS.md`.

## Suggested Public Issues

- CL-006: Add an optional file-input adapter package.
- CL-007: Add serializable custom rule profiles.
- CL-008: Add multilingual fixtures for README audits.

## Release Candidate

- Version: 0.1.1
- Package: `WB-ai-nb/constraint-lens`
- License: MIT
- Status: published to mooncakes.io after successful local verification.

## Verification Snapshot

- `moon fmt --check`: passed.
- `moon check`: passed.
- `moon build`: passed.
- `moon test`: 11 passed, 0 failed.
- `moon run cmd/main`: passed with a 100/100 example audit.
- `moon package --list`: passed and created the 0.1.1 publish zip.
- `moon publish --dry-run`: server accepted the dry run successfully.
- `moon publish`: server returned `200 OK`.
