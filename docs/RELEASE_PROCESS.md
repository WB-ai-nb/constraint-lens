# Release Process

## First-Time Setup

1. Confirm the public GitHub repository is
   `https://github.com/shx-ai-nb/constraint-lens`.
2. If the real account owner differs, replace `shx-ai-nb` in `moon.mod`, README
   URLs, and `cmd/main/moon.pkg`.
3. Confirm `version = "0.1.0"` for the first release.
4. Run `moon login`.

## Verification

```bash
moon update
moon fmt --check
moon check
moon build
moon test
moon run cmd/main
moon package --list
moon publish --dry-run
```

The dry run should complete before publishing.

## Publish

```bash
moon publish
```

After publishing, verify:

```text
https://mooncakes.io/docs/<owner>/constraint-lens
https://mooncakes.io/api/v0/manifest/<owner>/constraint-lens
```

For later releases, update `version` in `moon.mod`, update `CHANGELOG.md`, tag
the commit, and publish again.
