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

- Confirm the public repository:
  `https://github.com/WB-ai-nb/constraint-lens`.
- Confirm CI is green in the GitHub `Actions` tab.
- Verify the package page and manifest on mooncakes.io:
  `https://mooncakes.io/docs/WB-ai-nb/constraint-lens`
  and `https://mooncakes.io/api/v0/manifest/WB-ai-nb/constraint-lens`.
