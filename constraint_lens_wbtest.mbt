///|
test "tokenize_lines classifies markdown structure" {
  let tokens = tokenize_lines(
    (
      #|# Title
      #|
      #|- first
      #|plain
      #|```mbt
      #|fn main {}
      #|```
    ),
  )
  @test.assert_eq(tokens.length(), 7)
  @test.assert_eq(tokens[0].kind, Heading)
  @test.assert_eq(tokens[1].kind, Blank)
  @test.assert_eq(tokens[2].kind, Bullet)
  @test.assert_eq(tokens[3].kind, Paragraph)
  @test.assert_eq(tokens[4].kind, CodeFence)
}

///|
test "analyze_shape counts document features" {
  let shape = analyze_shape(
    (
      #|# A
      #|## B
      #|- one
      #|
      #|body
    ),
  )
  @test.assert_eq(shape.lines, 5)
  @test.assert_eq(shape.headings, 2)
  @test.assert_eq(shape.bullets, 1)
  @test.assert_eq(shape.paragraphs, 1)
  @test.assert_eq(shape.blanks, 1)
}

///|
test "moonbit profile passes embedded example" {
  let audit = audit_text(
    "example",
    example_text(),
    moonbit_acceptance_profile(),
  )
  assert_true(audit.score >= 90)
  @test.assert_eq(audit.stats.error_count, 0)
  assert_true(audit.is_success())
}

///|
test "missing required terms creates blocking finding" {
  let rules = [
    Rule::must_contain_any(
      "readme",
      "README exists",
      "docs",
      Error,
      10,
      ["readme"],
      "Write one.",
    ),
  ]
  let audit = audit_text("tiny", "no docs here", rules)
  @test.assert_eq(audit.score, 0)
  @test.assert_eq(audit.stats.error_count, 1)
  assert_true(audit.failed()[0].is_blocking())
}

///|
test "forbidden term evidence points at line" {
  let rules = [
    Rule::must_not_contain_any(
      "placeholder",
      "No placeholders",
      "quality",
      Warning,
      5,
      ["todo"],
      "Remove stale notes.",
    ),
  ]
  let audit = audit_text(
    "draft",
    (
      #|# Draft
      #|TODO fill this later
    ),
    rules,
  )
  let finding = audit.findings[0]
  assert_false(finding.passed)
  @test.assert_eq(finding.evidence[0].line, 2)
  @test.assert_eq(finding.evidence[0].matched, "todo")
}

///|
test "line budget handles boundary and overflow" {
  let rules = [
    Rule::max_line_length(
      "budget",
      "Short lines",
      "style",
      Info,
      3,
      10,
      "Keep lines short.",
    ),
  ]
  let ok = audit_text("ok", "0123456789", rules)
  assert_true(ok.findings[0].passed)
  let bad = audit_text("bad", "01234567890", rules)
  assert_false(bad.findings[0].passed)
  @test.assert_eq(bad.findings[0].evidence[0].matched, "length=11")
}

///|
test "requires pair allows absence and catches missing pair" {
  let rules = [
    Rule::requires_pair(
      "publish-dry-run",
      "Dry run before publish",
      "release",
      Warning,
      4,
      "moon publish",
      "moon publish --dry-run",
      "Dry run first.",
    ),
  ]
  let absent = audit_text("absent", "nothing to publish", rules)
  assert_true(absent.findings[0].passed)
  let missing = audit_text("missing", "Run moon publish.", rules)
  assert_false(missing.findings[0].passed)
  let paired = audit_text(
    "paired", "Run moon publish --dry-run and then moon publish.", rules,
  )
  assert_true(paired.findings[0].passed)
}

///|
test "section order detects out of order text" {
  let rules = [
    Rule::section_order(
      "flow",
      "Expected order",
      "docs",
      Warning,
      4,
      ["overview", "usage", "license"],
      "Use a normal README flow.",
    ),
  ]
  let good = audit_text(
    "good",
    (
      #|## Overview
      #|## Usage
      #|## License
    ),
    rules,
  )
  assert_true(good.findings[0].passed)
  let bad = audit_text(
    "bad",
    (
      #|## Usage
      #|## Overview
      #|## License
    ),
    rules,
  )
  assert_false(bad.findings[0].passed)
}

///|
test "min occurrences counts folded matches" {
  let rules = [
    Rule::min_occurrences(
      "moonbit-count",
      "MoonBit appears twice",
      "identity",
      Error,
      8,
      "MoonBit",
      2,
      "Name the language more than once.",
    ),
  ]
  let audit = audit_text("count", "MoonBit package for moonbit users", rules)
  assert_true(audit.findings[0].passed)
}

///|
test "markdown and jsonish exports include core fields" {
  let audit = audit_text("export", example_text(), [
    Rule::must_contain_any(
      "language",
      "Language",
      "identity",
      Error,
      5,
      ["moonbit"],
      "Name it.",
    ),
  ])
  assert_true(audit.to_markdown().contains("Constraint Lens Report"))
  assert_true(audit.to_jsonish().contains("\"score\""))
  assert_true(audit.to_jsonish().contains("\"success\":true"))
}

///|
test "empty rule set returns perfect neutral score" {
  let rules : Array[Rule] = []
  let audit = audit_text("empty", "", rules)
  @test.assert_eq(audit.score, 100)
  @test.assert_eq(audit.max_score, 0)
  @test.assert_eq(audit.findings.length(), 0)
}
