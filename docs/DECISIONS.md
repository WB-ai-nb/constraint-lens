# Design Decisions

## ADR-001: Audit supplied text only

**Decision:** the library accepts text values and does not read files.

**Reason:** callers can use the same engine in wasm, native tooling, tests, and
CI wrappers without introducing platform-specific I/O. File adapters can evolve
as separate packages.

## ADR-002: Prefer explainable deterministic rules

**Decision:** rules use explicit terms, line budgets, pairs, and section order.

**Reason:** a reviewer can reproduce every finding from the input and returned
evidence. This is better suited to release gates than opaque language scoring.

## ADR-003: Keep reports dependency-free

**Decision:** the package exports Markdown and a compact JSON-like summary using
only MoonBit core APIs.

**Reason:** the library remains small, portable, and easy to embed. A future
adapter can turn the structured `Audit` result into strict JSON when needed.
