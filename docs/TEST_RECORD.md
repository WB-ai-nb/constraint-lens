# Test Record

Date: 2026-08-10

## Covered Paths

- Normal MoonBit acceptance text passes built-in profile.
- Missing required terms produce blocking error findings.
- Forbidden placeholder terms produce warning findings with evidence lines.
- Line-length budget accepts boundary values and rejects overflow.
- Paired term rule allows absent trigger and catches missing pair.
- Section-order rule passes ordered headings and fails reordered headings.
- Minimum occurrence rule counts case-folded matches.
- Markdown export includes report title.
- JSON-like export includes score and success fields.
- Empty rule set returns neutral 100 score.
- Text tokenization converts Markdown-like lines into structured tokens.
- Document-shape summary counts headings, bullets, paragraphs, blanks, and code
  fences.

## Commands

```bash
moon fmt --check
moon check
moon build
moon test
moon run cmd/main
moon package --list
moon publish --dry-run
```

## Result

- Toolchain: Moon `0.1.20260803`, Moonc `v0.10.6+80dc50f24`.
- `moon fmt --check`: passed.
- `moon check`: passed.
- `moon build`: passed.
- `moon test`: passed, 11 total tests, 11 passed, 0 failed.
- `moon run cmd/main`: passed and produced a 100/100 audit report.
- `moon package --list`: passed and produced
  `_build/publish/shx-ai-nb-constraint-lens-0.1.0.zip`.
- `git diff --check`: passed with no whitespace errors.
- `moon publish --dry-run`: blocked before dry-run validation because the local
  toolchain has no Mooncakes credentials file. The package owner should run
  `moon login`, then rerun `moon publish --dry-run` and `moon publish`.
