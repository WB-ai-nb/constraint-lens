# Constraint Lens Acceptance Brief

## Purpose

Constraint Lens is an original MoonBit library that makes project-text review
repeatable. It converts a checklist into weighted rules and returns a score,
line-numbered evidence, and repair hints instead of a vague pass or fail.

## Scope

The library audits supplied Markdown-like text for explicit requirements such as
usage commands, test paths, licensing, release steps, forbidden placeholders,
and heading order. It does not parse all Markdown, inspect a filesystem, call a
network service, or make subjective language-quality judgments.

## Usage

Run the embedded executable example:

```bash
moon run cmd/main
```

Embed it in MoonBit code with `audit_text`, then print `Audit::to_markdown()` or
consume the public `Audit` data structure.

## Verification

```bash
moon fmt --check
moon check
moon build
moon test
moon run cmd/main
```

## CI and Release

GitHub Actions repeats the format, type-check, build, test, example, and package
inspection path for each push and pull request. The release owner runs
`moon publish --dry-run`, then `moon publish` after the public repository URL and
Mooncakes owner are configured.

## Maintenance

The next releases add a separate file adapter and configurable profile loading
without weakening the small, deterministic core.

## License

All source code and documentation in this repository are original and released
under MIT. No third-party code or assets are bundled.
