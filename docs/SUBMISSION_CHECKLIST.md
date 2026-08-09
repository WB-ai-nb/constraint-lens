# Submission Checklist

## Acceptance Requirements

- MoonBit is the primary implementation language.
- The package has a clear README with purpose, features, usage, tests, CI, and
  release instructions.
- A runnable example is available with `moon run cmd/main`.
- Tests are available with `moon test`.
- The package builds with `moon build`.
- CI is configured in `.github/workflows/ci.yml`.
- Source license is MIT and third-party status is documented.
- Design, test, changelog, project record, and release process docs are present.
- The local release record is documented in `docs/RELEASE_RECORD.md`.

## Owner-Only Final Steps

- Create or confirm the public repository:
  `https://github.com/shx-ai-nb/constraint-lens`.
- Push the Git history to the public repository.
- Run `moon login`.
- Run `moon publish --dry-run`.
- Run `moon publish`.
- Verify the package page and manifest on mooncakes.io.
