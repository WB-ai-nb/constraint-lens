# Constraint Lens

Constraint Lens is a MoonBit package for explainable audits of project text:
README files, release notes, issue briefs, acceptance checklists, and small
engineering records.

It is useful when a maintainer wants an offline, deterministic check before a
package is reviewed or published. Instead of returning only "pass" or "fail",
Constraint Lens reports the rule id, severity, score, line-level evidence, and a
repair hint for every finding.

## Overview

Project documentation often fails review for simple but costly reasons: missing
usage commands, unclear scope, no test path, no release steps, forgotten
placeholders, or hidden line-length problems. Constraint Lens gives these
materials a reusable rule engine written in MoonBit, with built-in profiles for:

- MoonBit package acceptance text
- Changelog and release notes
- Project application briefs

## Installation

After publishing, add the package from mooncakes.io:

```bash
moon add shx-ai-nb/constraint-lens
```

If your Mooncakes owner is different, replace `shx-ai-nb` in `moon.mod`,
`cmd/main/moon.pkg`, and the README URLs before the first release.

## Usage

Minimal library usage:

```mbt
import {
  "shx-ai-nb/constraint-lens" @lens
}

test {
  let audit = @lens.audit_text(
    "release note",
    @lens.example_text(),
    @lens.moonbit_acceptance_profile(),
  )
  inspect(audit.is_success(), content="true")
}
```

Runnable example:

```bash
moon run cmd/main
```

## Local Development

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

`moon publish --dry-run` requires network access and a valid Mooncakes account
session when the registry asks for authentication.

## Continuous Integration

The repository includes `.github/workflows/ci.yml`. On every push and pull
request it installs the MoonBit toolchain, checks formatting, type-checks,
builds, runs tests, executes the example, and inspects the publish package.

## API Surface

- `audit_text(title, text, rules)` runs a weighted rule set.
- `moonbit_acceptance_profile()` checks MoonBit package review material.
- `release_note_profile()` checks changelog and release-note text.
- `application_profile()` checks project application briefs.
- `tokenize_lines(text)` converts Markdown-like text into line tokens.
- `analyze_shape(text)` counts headings, bullets, paragraphs, blanks, and code
  fences.
- `Audit::to_markdown()` exports a reviewer-friendly report.
- `Audit::to_jsonish()` exports compact machine-readable report text.

## Supported Scope

- Plain text and Markdown-like documents
- Case-insensitive ASCII keyword matching
- Weighted scoring and severity gates
- Ordered-section checks
- Forbidden placeholder checks
- Line-length budget checks
- Evidence extraction with source line numbers

## Not Supported

- Full Markdown parsing
- File system traversal
- Network calls
- Policy decisions that require private project context
- Natural-language judgement beyond deterministic terms and sections

## Mooncakes

- Package name: `shx-ai-nb/constraint-lens`
- Module version: `0.1.0`
- Public repository: `https://github.com/shx-ai-nb/constraint-lens`
- Expected docs URL after publish:
  `https://mooncakes.io/docs/shx-ai-nb/constraint-lens`
- Expected manifest URL after publish:
  `https://mooncakes.io/api/v0/manifest/shx-ai-nb/constraint-lens`

## Testing

The test suite covers normal input, missing required text, forbidden terms,
boundary line length, section ordering, paired terms, occurrence counting,
document-shape conversion, report export, and empty rule sets.

Run:

```bash
moon test
```

## License

Constraint Lens is released under the MIT license. It contains original MoonBit
source code and uses no third-party code, images, fonts, audio, or datasets.
See `THIRD_PARTY.md`.
