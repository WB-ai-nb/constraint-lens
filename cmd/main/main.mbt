///|
/// Entry point for the runnable example.
fn main {
  let audit = @lens.audit_text(
    "embedded moonbit release note",
    @lens.example_text(),
    @lens.moonbit_acceptance_profile(),
  )
  println(audit.to_markdown())
}
