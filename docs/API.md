# API Notes

## Data Types

- `Severity`: `Info`, `Warning`, or `Error`.
- `RuleKind`: strategy used by a rule.
- `Rule`: weighted rule metadata plus strategy.
- `Evidence`: line number, snippet, and matched term.
- `Finding`: result for one rule.
- `Audit`: aggregate score, grade, stats, and findings.
- `LineToken`: Markdown-like line classification.
- `DocumentShape`: counts for headings, bullets, code fences, paragraphs, and
  blanks.

## Rule Constructors

```mbt
Rule::must_contain_any(...)
Rule::must_not_contain_any(...)
Rule::min_occurrences(...)
Rule::max_line_length(...)
Rule::requires_pair(...)
Rule::section_order(...)
```

## Profiles

```mbt
moonbit_acceptance_profile()
release_note_profile()
application_profile()
```

## Running an Audit

```mbt
let audit = audit_text("readme", text, moonbit_acceptance_profile())
let report = audit.to_markdown()
let summary = audit.to_jsonish()
```

## Scoring

Each rule contributes `weight` points when it passes. The final score is:

```text
earned_score * 100 / max_score
```

`Audit::is_success()` returns true when there are no failed `Error` rules.
