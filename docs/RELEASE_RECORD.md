# Release Record

## 0.1.1 - 2026-08-17

Status: published.

Package: `WB-ai-nb/constraint-lens`

Repository: `https://github.com/WB-ai-nb/constraint-lens`

Verification:

- `moon fmt --check`
- `moon check`
- `moon build`
- `moon test`
- `moon run cmd/main`
- `moon package --list`
- `moon publish --dry-run`
- `moon publish`

Result:

- Local checks passed.
- Test suite result: 11 passed, 0 failed.
- Example audit result: 100/100.
- Publish archive generated at
  `_build/publish/WB-ai-nb-constraint-lens-0.1.1.zip`.
- Dry-run completed successfully on the Mooncakes server.
- Official publish returned `Server status: 200 OK`.

## 0.1.0 - 2026-08-10

Status: local release candidate.

Package: `WB-ai-nb/constraint-lens`

Repository: `https://github.com/WB-ai-nb/constraint-lens`

Verification:

- `moon fmt --check`
- `moon check`
- `moon build`
- `moon test`
- `moon run cmd/main`
- `moon package --list`

Result:

- All local checks passed.
- Test suite result: 11 passed, 0 failed.
- Publish archive generated at
  `_build/publish/WB-ai-nb-constraint-lens-0.1.0.zip`.
- Superseded by 0.1.1 final acceptance release.
