# Phase 0 Research: Competency Model

No items in the plan's Technical Context were marked `NEEDS CLARIFICATION` — ADR-0001, ADR-0004,
ADR-0006, and ADR-0007 already fix the language, tooling, testing, and package-layout choices for
every V1 feature. This file resolves the remaining feature-specific design questions raised by the
spec's edge cases.

## Decision: Prerequisites are a directed graph, validated for cycles at authoring time

**Rationale**: FR-005/FR-007 and the spec's edge cases require prerequisites to support multiple
parallel paths (not a tree) while rejecting circular references. A directed graph of competency
IDs, with an explicit `detectCycles()` validation function run over the full competency set, keeps
the runtime type dead simple (just `prerequisiteIds: string[]` on each competency) while pushing
cycle rejection to a pure, testable function rather than a data-structure constraint.

**Alternatives considered**:
- *Tree-only structure (single parent)* — rejected: contradicts FR-007 ("System MUST support
  competencies forming a tree/graph... a child MAY work on multiple competencies in parallel") and
  the spec's own edge case about zero-or-more prerequisites.
- *Runtime cycle prevention (reject on insert)* — rejected for V1: competencies are static
  curriculum content authored once, not created at runtime by end users; a validation pass run
  over the whole loaded competency set (at build/test time) is simpler and sufficient, and matches
  the edge case's own framing ("detected and rejected at content-authoring time").

## Decision: Grade count is a plain positive integer owned per-competency, not a shared constant

**Rationale**: FR-006 requires the model not to assume every competency has the same grade count
(the spec explicitly calls out 1-grade vs. 5-grade competencies as both valid). Storing `gradeCount:
number` (validated `>= 1`) directly on each `Competency` — rather than a single global constant —
satisfies this without any extra indirection.

**Alternatives considered**:
- *Global `MAX_GRADES = 5` constant, all competencies implicitly using 1..MAX_GRADES* — rejected:
  breaks the moment a second competency needs a different grade count, and the spec explicitly
  requires the model not assume a fixed count now, not just "when it comes up."

## Decision: Name/description are translation-key strings, resolved outside this package

**Rationale**: FR-002 and Constitution Principle VII require translatable content, never a literal
hardcoded string in the model. This package stores `nameKey`/`descriptionKey: string` (i18next key
paths) and does zero translation-resolution itself — react-i18next (`apps/web`, ADR-0007) resolves
them at render time. Keeping resolution out of this package is also what makes it usable from a
future non-React context (e.g. a Node worksheet generator, spec 007) without dragging in a UI
i18n runtime.

**Alternatives considered**:
- *Store resolved English strings inline, translate later* — rejected: directly contradicts FR-002
  ("never as a hardcoded string") and would require a breaking schema change to retrofit i18n,
  which is exactly what Principle VII is designed to prevent.

## Decision: Subject is a first-class referenced entity, not a hardcoded union/enum

**Rationale**: FR-003/FR-008 and User Story 2 require adding a second subject with no schema
change. A `Subject { id: string; nameKey: string }` entity that competencies reference by
`subjectId: string` (not a TypeScript union type like `"mathematics" | "science"`) means a new
subject is just new *data*, never a type/schema edit.

**Alternatives considered**:
- *`subject: "mathematics"` as a TS string-literal union* — rejected: adding "science" later would
  require editing the type definition itself, which SC-001/SC-002 explicitly require to not be
  necessary.

## Output

All Technical Context items resolved; no open `NEEDS CLARIFICATION` markers remain.
