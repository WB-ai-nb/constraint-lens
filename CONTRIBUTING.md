# Contributing

Constraint Lens accepts narrowly scoped, deterministic improvements to the text
audit engine, built-in profiles, tests, and docs.

## Development Loop

```bash
moon fmt
moon check
moon build
moon test
moon run cmd/main
```

Before committing, enable `.githooks` or run `moon fmt --check` and `moon test`
manually. Keep commits focused and describe the behavior change in the subject.

## Change Requirements

- Add a focused test for every new rule behavior or bug fix.
- Keep evidence deterministic and line-numbered where applicable.
- Do not add filesystem, network, or AI-model behavior to the core library.
- Document public API changes in `docs/API.md` and release-visible changes in
  `CHANGELOG.md`.
- Use only code and assets whose licenses are compatible with MIT; record any
  additions in `THIRD_PARTY.md`.

## Review Record

Use the GitHub issue templates to capture bugs and rule proposals. Submit changes
through pull requests so discussion, CI results, and merge decisions stay linked
to the resulting commit history.
